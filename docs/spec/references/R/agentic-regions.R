# A deliberately narrow boundary reader, not a Markdown renderer. Base R supplies
# byte offsets and hashes; a rendering AST would discard the protected raw bytes.
# Recognize standalone comments outside fences/HTML/front matter; refuse ambiguous
# marker contexts rather than silently expanding the editable span.
agentic_raw_slice <- function(bytes, first, last) {
  if (last < first) raw() else bytes[seq.int(first, last)]
}

agentic_region_parse <- function(bytes) {
  if (is.null(bytes)) stop("Region file is missing.", call. = FALSE)
  agentic_text(bytes)
  if (any(bytes == as.raw(13L) & c(bytes[-1L], as.raw(0L)) != as.raw(10L)))
    stop("Unsupported bare CR in region file.", call. = FALSE)
  nl <- which(bytes == as.raw(10L))
  crlf <- nl > 1L & bytes[pmax(1L, nl - 1L)] == as.raw(13L)
  if (any(crlf) && !all(crlf)) stop("Mixed line endings in region file.", call. = FALSE)
  eol <- if (any(crlf)) "\r\n" else "\n"
  starts <- c(1L, nl + 1L); starts <- starts[starts <= length(bytes)]
  ends <- c(starts[-1L] - 1L, length(bytes))
  regions <- list(); active <- NULL; fence <- NULL; html <- NULL; front <- FALSE
  fail <- function(message, line) stop(message, " at line ", line, ".", call. = FALSE)
  id_pattern <- "[a-z][a-z0-9]*(?:[.-][a-z0-9]+)*"
  start_pattern <- paste0('^<!-- reproducibleai:region:start id="(', id_pattern,
    ')" kind="(framework|project)" -->$')
  end_pattern <- paste0('^<!-- reproducibleai:region:end id="(', id_pattern, ')" -->$')
  for (i in seq_along(starts)) {
    line <- rawToChar(agentic_raw_slice(bytes, starts[i], ends[i]))
    Encoding(line) <- "UTF-8"
    line <- sub("\r?\n$", "", line)
    if (i == 1L) line <- sub("^\ufeff", "", line)
    if (!is.null(fence)) {
      if (grepl(paste0("^ {0,3}", fence$char, "{", fence$n, ",}[ \\t]*$"), line)) fence <- NULL
      next
    }
    if (grepl("^ {0,3}(`{3,}|~{3,})", line, perl = TRUE)) {
      token <- regmatches(line, regexpr("`{3,}|~{3,}", line, perl = TRUE))
      fence <- list(char = substr(token, 1L, 1L), n = nchar(token)); next
    }
    reserved <- grepl("reproducibleai:region:", line, fixed = TRUE)
    if (i == 1L && identical(line, "---")) { front <- TRUE; next }
    if (front) {
      if (reserved) fail("Unsupported region marker in front matter", i)
      if (line %in% c("---", "...")) front <- FALSE
      next
    }
    if (!is.null(html)) {
      if (reserved) fail("Unsupported region marker in HTML block", i)
      if (grepl(html, line, ignore.case = TRUE)) html <- NULL
      next
    }
    if (reserved) {
      opening <- regmatches(line, regexec(start_pattern, line, perl = TRUE))[[1L]]
      closing <- regmatches(line, regexec(end_pattern, line, perl = TRUE))[[1L]]
      if (length(opening)) {
        if (!is.null(active)) fail("Nested region boundaries", i)
        id <- opening[2L]
        if (id %in% names(regions)) fail("Duplicate region ID", i)
        if (opening[3L] == "project" && !startsWith(id, "project."))
          fail("Project region ID must use project. prefix", i)
        if (ends[i] == length(bytes) && !length(nl[nl == ends[i]])) fail("Opening marker needs a newline", i)
        active <- list(id = id, kind = opening[3L], body_start = ends[i] + 1L)
      } else if (length(closing)) {
        if (is.null(active) || !identical(active$id, closing[2L])) fail("Mismatched region end", i)
        active$body_end <- starts[i] - 1L
        active$body <- agentic_raw_slice(bytes, active$body_start, active$body_end)
        regions[[active$id]] <- active; active <- NULL
      } else fail("Malformed or unsupported region marker", i)
      next
    }
    if (grepl("<!--", line, fixed = TRUE) && !grepl("-->", line, fixed = TRUE)) html <- "-->"
    tag <- regmatches(line, regexec("^ {0,3}<([A-Za-z][A-Za-z0-9-]*)(?:[ >])", line, perl = TRUE))[[1L]]
    if (length(tag) && !tolower(tag[2L]) %in% c("br", "hr", "img", "input", "meta", "link", "source", "wbr") &&
        !grepl("/>[ \\t]*$", line) && !grepl(paste0("</", tag[2L], "[ >]"), line, ignore.case = TRUE))
      html <- paste0("</", tag[2L], "[ >]")
  }
  if (!is.null(fence)) stop("Unclosed fenced code block in region file.", call. = FALSE)
  if (!is.null(active)) stop("Missing closing region marker: ", active$id, call. = FALSE)
  list(regions = regions, eol = eol)
}

agentic_region_protected <- function(bytes, parsed) {
  cursor <- 1L; spans <- list()
  for (r in parsed$regions) if (r$kind == "framework") {
    spans[[length(spans) + 1L]] <- agentic_raw_slice(bytes, cursor, r$body_start - 1L)
    cursor <- r$body_end + 1L
  }
  c(spans, list(agentic_raw_slice(bytes, cursor, length(bytes))))
}

agentic_region_splice <- function(bytes, parsed, replacements) {
  out <- raw(); cursor <- 1L
  for (r in parsed$regions) if (r$id %in% names(replacements)) {
    stopifnot(r$kind == "framework")
    out <- c(out, agentic_raw_slice(bytes, cursor, r$body_start - 1L), replacements[[r$id]])
    cursor <- r$body_end + 1L
  }
  out <- c(out, agentic_raw_slice(bytes, cursor, length(bytes)))
  after <- agentic_region_parse(out)
  if (!identical(agentic_region_protected(bytes, parsed), agentic_region_protected(out, after)))
    stop("Region replacement changed protected bytes.", call. = FALSE)
  out
}

agentic_region_catalog_validate <- function(payload) {
  if (identical(payload$schema_version, 1L)) return(invisible(NULL))
  if (!identical(payload$schema_version, 2L) || !identical(payload$region_contract_version, 1L) ||
      !is.list(payload$regions) || is.null(names(payload$regions)) ||
      anyDuplicated(names(payload$regions)) || any(!names(payload$regions) %in% names(payload$files)))
    stop("Unsupported or invalid region catalog.", call. = FALSE)
  ids <- character()
  for (p in names(payload$files)) {
    parsed <- agentic_region_parse(charToRaw(enc2utf8(payload$files[[p]])))$regions
    declared <- payload$regions[[p]]
    kinds <- lapply(parsed, `[[`, "kind")
    if (length(parsed) && !identical(kinds, declared) || !length(parsed) && length(declared))
      stop("Region catalog declarations do not match template boundaries: ", p, call. = FALSE)
    ids <- c(ids, names(parsed))
  }
  if (anyDuplicated(ids)) stop("Duplicate region ID across catalog files.", call. = FALSE)
}

agentic_region_manifest_validate <- function(x) {
  ids <- character()
  scalar <- function(z) is.character(z) && length(z) == 1L && !is.na(z) && nzchar(z)
  for (p in names(x$file_states)) {
    state <- x$file_states[[p]]
    if (is.null(state$regions)) next
    if (!identical(state$region_contract_version, 1L) || !is.list(state$regions) || !length(state$regions) ||
        is.null(names(state$regions)) || anyDuplicated(names(state$regions))) stop("Invalid region registration.")
    for (id in names(state$regions)) {
      r <- state$regions[[id]]
      if (!grepl("^[a-z][a-z0-9]*([.-][a-z0-9]+)*$", id) || !is.list(r) ||
          !scalar(r$kind) || !r$kind %in% c("framework", "project") || !identical(r$path, p))
        stop("Invalid region identity or path: ", id)
      if (r$kind == "project") {
        if (!startsWith(id, "project.") || !is.null(r$baseline_generation)) stop("Invalid project region provenance.")
      } else {
        if (!scalar(r$disposition) || !r$disposition %in% c("adopted", "local_variation", "deferred", "unassessed") ||
            !scalar(r$reason) || !scalar(r$considered_generation) ||
            !grepl("^sha256-[a-f0-9]{64}$", r$considered_generation)) stop("Invalid region disposition.")
        if (r$disposition %in% c("adopted", "local_variation") &&
            (!scalar(r$baseline_generation) || !grepl("^sha256-[a-f0-9]{64}$", r$baseline_generation) ||
             !scalar(r$baseline_text_sha256) || !grepl("^[a-f0-9]{64}$", r$baseline_text_sha256) ||
             !scalar(r$baseline_repository) || !is.character(unlist(r$baseline_profiles, use.names = FALSE)) ||
             !identical(unlist(r$baseline_profiles, use.names = FALSE), unlist(x$profiles, use.names = FALSE))))
          stop("Region baseline requires verified generation and rendering provenance.")
        if (r$disposition %in% c("deferred", "unassessed") &&
            (!state$disposition %in% c("deferred", "unassessed") || identical(x$update_status, "current")))
          stop("Manifest falsely declares current region alignment.")
      }
    }
    ids <- c(ids, names(state$regions))
  }
  if (anyDuplicated(ids)) stop("Duplicate region ID across enrolled files.")
  invisible(NULL)
}

agentic_region_validate_files <- function(root, states) {
  findings <- new_validation_findings(); ids <- character()
  for (p in names(states)) if (!is.null(states[[p]]$regions)) {
    parsed <- tryCatch(agentic_region_parse(agentic_read_bytes(agentic_update_path(root, p))), error = identity)
    expected <- states[[p]]$regions
    if (!inherits(parsed, "error") && (!identical(names(parsed$regions), names(expected)) ||
        !identical(lapply(parsed$regions, `[[`, "kind"), lapply(expected, `[[`, "kind"))))
      parsed <- simpleError("Missing, moved, unregistered, or relabeled region boundaries.")
    if (inherits(parsed, "error")) {
      findings <- add_validation_finding(findings, "error", "invalid_region_boundaries", p, conditionMessage(parsed))
    } else ids <- c(ids, names(parsed$regions))
  }
  if (anyDuplicated(ids)) findings <- add_validation_finding(findings, "error", "duplicate_region_id",
    "dev/agentic-context.yml", "Region IDs must be unique across enrolled files.")
  findings
}

agentic_region_baseline <- function(path, id, state, local) {
  if (is.null(state$baseline_text_sha256)) return(NULL)
  matches <- function(bytes) !is.null(bytes) && identical(agentic_sha256(charToRaw(agentic_text(bytes))), state$baseline_text_sha256)
  if (matches(local)) return(local)
  old <- tryCatch({
    generation <- agentic_generation_load(state$baseline_generation)
    file <- agentic_generation_files(generation, unlist(state$baseline_profiles, use.names = FALSE), state$baseline_repository)[[path]]
    r <- agentic_region_parse(file)$regions[[id]]
    if (!identical(r$kind, "framework")) NULL else r$body
  }, error = function(e) NULL)
  if (matches(old)) old else NULL
}

agentic_region_state <- function(path, id, body, generation, repository, profiles, disposition, reason, evidence) {
  list(kind = "framework", path = path, baseline_generation = generation$id,
    baseline_repository = repository, baseline_profiles = as.list(profiles),
    baseline_text_sha256 = agentic_sha256(charToRaw(agentic_text(body))),
    disposition = disposition, reason = reason, considered_generation = generation$id,
    comparison_evidence = evidence)
}

agentic_region_update <- function(path, local, target, state, generation, repository, profiles, resolution, resolutions) {
  if (is.null(resolutions)) resolutions <- list()
  enrolled <- !is.null(state$regions)
  adopt <- !is.null(resolution$adopt_regions) && validate_flag(resolution$adopt_regions, "adopt_regions")
  target_parse <- if (identical(generation$payload$schema_version, 2L) && !is.null(target)) agentic_region_parse(target) else NULL
  local_markers <- FALSE
  if (!is.null(local) && grepl("reproducibleai:region:", rawToChar(local), fixed = TRUE)) {
    scan <- tryCatch(agentic_region_parse(local), error = identity)
    local_markers <- inherits(scan, "error") || length(scan$regions) > 0L
  }
  relevant <- enrolled || adopt || length(target_parse$regions) || length(resolutions) || local_markers
  if (!relevant) return(NULL)
  fail <- function(message) list(classification = "region_review", action = "manual_review",
    disposition = "unassessed", reason = message, candidate = NULL, state = state,
    details = list(problems = message, comparisons = list(), protected_sha256 = character()))
  if (length(resolutions) && !is.null(resolution)) stop("Whole-file and region resolutions overlap: ", path)
  if (!enrolled && !adopt) return(fail("Region enrollment requires an exact reviewed candidate and adopt_regions = TRUE."))
  if (!is.null(resolution) && !adopt) return(fail("Enrolled files require region resolutions or explicit reviewed re-enrollment; no whole-file fallback."))
  if (is.null(target_parse) || !length(target_parse$regions)) return(fail("Target removes or does not support these region boundaries; structural review required."))
  if (adopt && (!identical(resolution$action, "replace") || !is.character(resolution$reason) ||
      length(resolution$reason) != 1L || !nzchar(trimws(resolution$reason)))) stop("Region enrollment needs replace, content, and a substantive reason.")
  bytes <- if (adopt) agentic_bytes(resolution$content, crlf = !is.null(local) && grepl("\r\n", rawToChar(local), fixed = TRUE)) else local
  parsed <- tryCatch(agentic_region_parse(bytes), error = identity)
  if (inherits(parsed, "error")) return(fail(conditionMessage(parsed)))
  n <- target_parse$regions; l <- parsed$regions
  if (!adopt && (!identical(names(l), names(state$regions)) ||
      !identical(lapply(l, `[[`, "kind"), lapply(state$regions, `[[`, "kind"))))
    return(fail("Missing, moved, unregistered, or relabeled local boundaries; reviewed repair required."))
  framework <- names(l)[vapply(l, function(r) r$kind == "framework", logical(1))]
  target_framework <- names(n)[vapply(n, function(r) r$kind == "framework", logical(1))]
  if (!length(framework) || !identical(framework, target_framework))
    return(fail("Target adds, removes, renames, or reorders framework regions; structural review required."))
  if (!is.list(resolutions) || length(resolutions) &&
      (is.null(names(resolutions)) || anyDuplicated(names(resolutions)) || any(!names(resolutions) %in% framework)))
    stop("Region resolutions must name existing framework IDs: ", path)
  comparisons <- list(); next_regions <- list(); replacements <- list(); unresolved <- character()
  same <- function(a,b) !is.null(a) && !is.null(b) && identical(agentic_text(a), agentic_text(b))
  for (id in names(l)) {
    if (l[[id]]$kind == "project") { next_regions[[id]] <- list(kind = "project", path = path); next }
    L <- l[[id]]$body; N <- n[[id]]$body; old <- state$regions[[id]]
    B <- if (!adopt) agentic_region_baseline(path, id, old, L) else NULL
    action <- "manual_review"; disposition <- "unassessed"; classification <- "unknown_baseline"
    reason <- "Region baseline unavailable; explicit reconciliation required."; candidate <- NULL
    if (same(L,N)) { action <- "preserve"; disposition <- "adopted"; classification <- "already_target"; reason <- "Local body matches target." }
    else if (same(L,B)) { action <- "replace"; disposition <- "adopted"; classification <- "unchanged_seed"; reason <- "Verified upstream body is unchanged locally."; candidate <- N }
    else if (same(N,B)) { action <- "preserve"; disposition <- "local_variation"; classification <- "local_only"; reason <- "Preserve local variation; upstream body unchanged." }
    else if (!is.null(B)) { classification <- "both_changed"; reason <- "Local and upstream bodies changed; reconciliation required." }
    decision <- resolutions[[id]]
    if (identical(old$disposition, "deferred") && is.null(decision)) {
      action <- if (identical(old$considered_generation, generation$id)) "defer" else "manual_review"
      disposition <- if (action == "defer") "deferred" else "unassessed"; candidate <- NULL
      classification <- "prior_deferral"; reason <- old$reason
    }
    if (adopt) {
      action <- "preserve"; disposition <- if (same(L,N)) "adopted" else "local_variation"
      classification <- "reviewed_enrollment"; reason <- resolution$reason
    } else if (!is.null(decision)) {
      if (!is.list(decision) || !is.character(decision$action) || length(decision$action) != 1L ||
          !decision$action %in% c("retain", "defer", "replace") || !is.character(decision$reason) ||
          length(decision$reason) != 1L || is.na(decision$reason) || !nzchar(trimws(decision$reason)))
        stop("Each region resolution needs retain/defer/replace and a substantive reason: ", id)
      reason <- decision$reason; candidate <- NULL
      action <- switch(decision$action, retain = "preserve", defer = "defer", replace = "replace")
      if (action == "replace") candidate <- agentic_bytes(decision$content)
      disposition <- if (action == "defer") "deferred" else if (same(if (is.null(candidate)) L else candidate,N)) "adopted" else "local_variation"
    }
    if (!is.null(candidate)) {
      candidate <- charToRaw(gsub("\n", parsed$eol, agentic_text(candidate), fixed = TRUE))
      # A nonempty body must end before the closing marker's own line.
      if (length(candidate) && !endsWith(rawToChar(candidate), "\n")) stop("Region body needs a final newline.")
      replacements[[id]] <- candidate
    }
    if (action == "manual_review") unresolved <- c(unresolved,id)
    next_regions[[id]] <- if (disposition %in% c("adopted", "local_variation"))
      agentic_region_state(path,id,N,generation,repository,profiles,disposition,reason,
        if (adopt) "reviewed_enrollment_no_historical_region_comparison" else if (is.null(B)) "unassessed_old_body" else "verified_old_body") else {
      r <- if (is.null(old)) list(kind = "framework", path = path) else old
      r$disposition <- disposition; r$reason <- reason; r$considered_generation <- generation$id; r
    }
    if (!adopt && action == "preserve" && identical(old$baseline_generation, generation$id) &&
        identical(old$disposition, disposition)) next_regions[[id]] <- old
    comparisons[[id]] <- list(path = path, id = id, classification = classification,
      baseline = if (is.null(B)) "unassessed" else "verified", action = action, disposition = disposition,
      reason = reason, old_seed = if (!is.null(B)) agentic_text(B), local = agentic_raw_text(L), target = agentic_text(N),
      candidate = if (!is.null(candidate)) agentic_raw_text(candidate),
      diff = if (!is.null(candidate)) agentic_update_diff(L,candidate,paste0(path,"#",id)) else "")
  }
  assembled <- if (adopt) bytes else agentic_region_splice(bytes,parsed,replacements)
  partial <- any(vapply(next_regions,function(r) isTRUE(r$disposition %in% c("deferred","unassessed")),logical(1)))
  disposition <- if (partial) "deferred" else if (same(assembled,target)) "adopted" else "local_variation"
  reason <- if (adopt) resolution$reason else "Region comparison preserves protected text; review full-file routing and cross-boundary assumptions."
  next_state <- agentic_seed_state(target,generation$id,repository,disposition,reason)
  if (partial && !is.null(state)) { next_state <- state; next_state$disposition <- disposition; next_state$considered_generation <- generation$id }
  next_state$regions <- next_regions; next_state$region_contract_version <- 1L
  if (!adopt && identical(state$baseline_generation,generation$id) && identical(state$disposition,disposition)) next_state$reason <- state$reason
  list(classification = if (adopt) "region_enrollment" else "region_comparison",
    action = if (length(unresolved)) "manual_review" else if (identical(assembled,local)) "preserve" else "replace",
    disposition = disposition, reason = if (length(unresolved)) paste("Unresolved regions:",paste(unresolved,collapse=", ")) else reason,
    candidate = if (!identical(assembled,local)) assembled else NULL, state = next_state,
    details = list(comparisons = comparisons, protected_sha256 = vapply(agentic_region_protected(bytes,parsed),agentic_sha256,character(1)),
      review = "Review the full file and affected routes: body hashes do not assess cross-boundary meaning."))
}
