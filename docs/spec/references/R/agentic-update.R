#' Plan a version-aware scaffold update without changing the repository
#'
#' Compares verified old seeds, current owners, and an installed target generation.
#' No AI service, agent runtime, network call, or automatic merge is used.
#' @param path Repository root.
#' @param target Installed generation identifier; NULL freezes the current one.
#' @param resolutions Named list by scaffold path. Each entry has action
#'   (retain, defer, or replace), reason, and content for replace (UTF-8 lines).
#' @param baselines Named list of historical rendered UTF-8 text, checked against
#'   recorded legacy hashes. Historical content is never guessed or downloaded.
#' @param region_resolutions Optional named lists by enrolled path then framework
#'   region ID, each using retain/defer/replace, reason, and content for replace.
#'   Whole-file enrollment uses adopt_regions = TRUE in that path's resolution.
#' @return An agentic_context_update_plan with inventory, operations, full
#'   comparisons/diffs, candidate contents, preconditions, problems, and plan_id.
#' @details Review exact candidates and their meaning before applying. Re-plan
#'   with resolutions rather than editing a frozen plan. Unrelated project files
#'   are outside the write set. Unknown baselines remain explicit review items.
#' @export
plan_agentic_context_update <- function(path = ".", target = NULL,
                                       resolutions = list(), baselines = list(), region_resolutions = list()) {
  root <- agentic_context_root(path)
  generation <- agentic_generation_load(target)
  plan <- list(schema_version = 1L, path = root, target_generation = generation$id,
    inventory = list(), operations = data.frame(), comparisons = list(),
    preconditions = list(), git = list(), manifest_candidate = NULL,
    problems = character())
  manifest_path <- agentic_update_path(root, "dev/agentic-context.yml")
  manifest <- tryCatch(agentic_manifest_read(manifest_path), error = identity)
  if (inherits(manifest, "error")) {
    plan$problems <- conditionMessage(manifest)
    plan$inventory$manifest <- "unassessed"
    return(agentic_update_finish_plan(plan))
  }
  profiles <- normalize_agentic_profiles(unlist(manifest$profiles, use.names = FALSE))
  plan$inventory <- list(schema_version = manifest$schema_version,
    standard_version = manifest$standard_version, package_version = manifest$package_version,
    generation_id = manifest$generation_id, profiles = profiles)
  if (!identical(manifest$standard_version, agentic_standard_version()) ||
      !identical(manifest$standard_version, generation$payload$standard_version)) {
    plan$problems <- "Unsupported structural standard; a reviewed structural migration is required."
    return(agentic_update_finish_plan(plan))
  }
  upstream <- agentic_generation_files(generation, profiles, basename(root))
  paths <- sort(union(names(manifest$seeded_files), names(upstream)))
  agentic_update_named(resolutions, paths, "resolutions")
  agentic_update_named(baselines, paths, "baselines")
  agentic_update_named(region_resolutions, paths, "region_resolutions")
  for (p in paths) agentic_update_path(root, p)
  plan$git <- agentic_update_git(root, c(paths, "dev/agentic-context.yml"))
  if (!plan$git$available) plan$problems <- "Application requires a Git repository with a committed baseline. Inventory remains available."
  next_manifest <- manifest
  next_manifest$schema_version <- if (identical(manifest$schema_version, 3L)) 3L else 2L
  next_manifest$target_generation <- generation$id
  next_manifest$file_states <- list()
  for (p in paths) {
    absolute <- agentic_update_path(root, p)
    local <- if (file.exists(absolute)) agentic_read_bytes(absolute) else NULL
    if (!is.null(local)) agentic_text(local)
    plan$preconditions[[p]] <- agentic_update_fingerprint(local)
    n <- upstream[[p]]
    old_state <- manifest$file_states[[p]]
    b <- agentic_update_baseline(p, local, manifest, profiles, baselines[[p]])
    regional <- agentic_region_update(p, local, n, old_state, generation, basename(root), profiles,
      resolutions[[p]], region_resolutions[[p]])
    same <- function(x, y) !is.null(x) && !is.null(y) && identical(agentic_text(x), agentic_text(y))
    if (!is.null(regional)) {
      plan$schema_version <- 2L
      plan$regions[[p]] <- regional$details
      action <- regional$action; disposition <- regional$disposition
      classification <- regional$classification; reason <- regional$reason; candidate <- regional$candidate
      if (!is.null(regional$state$regions)) next_manifest$schema_version <- 3L
    } else {
      action <- "manual_review"; disposition <- "unassessed"; classification <- "unknown_baseline"
      reason <- "The old seed cannot be verified; preserve the owner pending reconciliation."
      candidate <- NULL
      if (same(local, n)) {
        action <- "preserve"; disposition <- "adopted"; classification <- "already_target"
        reason <- "The local owner already matches the target seed."
      } else if (is.null(local) && !p %in% names(manifest$seeded_files) && !is.null(n)) {
        action <- "create"; disposition <- "adopted"; classification <- "new_seed"
        reason <- "A newly introduced seed path is absent locally."; candidate <- n
      } else if (is.null(local)) {
        classification <- "missing_owner"; reason <- "A previously seeded owner is missing; it may have been intentionally deleted."
      } else if (is.null(n)) {
        classification <- "retired_upstream"; reason <- "The target removes this path; automatic deletion or rename is not supported."
      } else if (same(local, b)) {
        action <- "replace"; disposition <- "adopted"; classification <- "unchanged_seed"
        reason <- "The owner matches its verified seed; the target supplies changed guidance."; candidate <- n
      } else if (same(n, b)) {
        action <- "preserve"; disposition <- "local_variation"; classification <- "local_only"
        reason <- if (!is.null(old_state$reason) && identical(old_state$disposition, "local_variation")) old_state$reason else "Local variation is preserved; upstream is unchanged."
      } else if (!is.null(b)) {
        classification <- "both_changed"; reason <- "Both upstream and local text changed; reviewed reconciliation is required."
      } else if (!p %in% names(manifest$seeded_files)) {
        classification <- "new_path_collision"; reason <- "A new seed path collides with an existing local owner."
      }
      if (identical(old_state$disposition, "deferred") && identical(old_state$considered_generation, generation$id)) {
        action <- "defer"; disposition <- "deferred"; reason <- old_state$reason; candidate <- NULL
      } else if (identical(old_state$disposition, "deferred")) {
        action <- "manual_review"; disposition <- "unassessed"; classification <- "prior_deferral"
        reason <- paste("A prior deferral needs review for this generation:", old_state$reason); candidate <- NULL
      }
      resolution <- resolutions[[p]]
      if (!is.null(resolution)) {
        if (!is.list(resolution) || !is.character(resolution$action) || length(resolution$action) != 1L ||
            !resolution$action %in% c("retain", "defer", "replace") ||
            !is.character(resolution$reason) || length(resolution$reason) != 1L || !nzchar(trimws(resolution$reason)))
          stop("Each resolution needs action and a substantive reason: ", p, call. = FALSE)
        reason <- resolution$reason
        if (resolution$action == "defer") {
          action <- "defer"; disposition <- "deferred"; candidate <- NULL
        } else if (resolution$action == "retain") {
          if (is.null(local) || is.null(n)) stop("Retain requires an existing owner and target seed; defer missing/retired paths: ", p)
          action <- "preserve"; disposition <- if (same(local, n)) "adopted" else "local_variation"; candidate <- NULL
        } else {
          if (is.null(n)) stop("Cannot replace a retired path in this increment: ", p)
          candidate <- agentic_bytes(resolution$content)
          action <- if (is.null(local)) "create" else "replace"
          disposition <- if (same(candidate, n)) "adopted" else "local_variation"
        }
      }
      if (!is.null(candidate) && !is.null(local) && grepl("\r\n", agentic_raw_text(local), fixed = TRUE))
        candidate <- agentic_bytes(agentic_text(candidate), crlf = TRUE)
    }
    if (!is.null(candidate) && identical(candidate, local)) { action <- "preserve"; candidate <- NULL }
    status <- if (action == "manual_review") "manual_review" else "ready"
    if (action %in% c("create", "replace") && !is.null(local) &&
        (!p %in% plan$git$tracked || p %in% plan$git$dirty)) {
      status <- "manual_review"
      reason <- paste(reason, "Existing write target must be tracked and free of uncommitted changes.")
    }
    origin <- if (p %in% names(manifest$seeded_files)) "recorded_seed" else if (is.null(local)) "proposed_seed" else "unrecorded_local"
    plan$operations <- rbind(plan$operations, data.frame(path = p, origin = origin,
      classification = classification, baseline = if (is.null(b)) "unassessed" else "verified",
      action = action, disposition = disposition, status = status, reason = reason))
    diff <- if (!is.null(candidate)) agentic_update_diff(local, candidate, p) else ""
    target_diff <- if (!is.null(n) && !same(local, n)) {
      if (!is.null(candidate) && same(candidate, n)) diff else agentic_update_diff(local, n, p)
    } else ""
    plan$comparisons[[p]] <- list(old_seed = if (!is.null(b)) agentic_text(b),
      local = if (!is.null(local)) agentic_raw_text(local), target = if (!is.null(n)) agentic_text(n),
      candidate = if (!is.null(candidate)) agentic_raw_text(candidate),
      diff = diff, target_diff = target_diff)
    if (!is.null(regional) && !is.null(regional$state)) {
      state <- regional$state
      if (!is.null(n) && !identical(old_state$baseline_generation, state$baseline_generation))
        next_manifest$seeded_files[[p]] <- agentic_md5(n)
    } else if (disposition %in% c("adopted", "local_variation") && !is.null(n)) {
      state <- agentic_seed_state(n, generation$id, basename(root), disposition, reason)
      if (action == "preserve" && identical(old_state$baseline_generation, generation$id) &&
          identical(old_state$disposition, disposition)) state$reason <- old_state$reason
      if (action == "preserve") state$origin <- if (!is.null(old_state$origin)) old_state$origin else origin
      if (origin == "unrecorded_local" && action == "preserve") state$origin <- "local_with_framework_baseline"
      if (!identical(old_state$baseline_generation, generation$id)) next_manifest$seeded_files[[p]] <- agentic_md5(n)
    } else {
      state <- if (is.list(old_state)) old_state else list(origin = origin,
        baseline_generation = NULL, baseline_repository = NULL, baseline_text_sha256 = NULL)
      state$disposition <- if (disposition == "unassessed") "unassessed" else "deferred"
      state$reason <- reason
    }
    state$considered_generation <- generation$id
    if (action == "manual_review") state$disposition <- "unassessed"
    next_manifest$file_states[[p]] <- state
  }
  incomplete <- any(vapply(next_manifest$file_states, function(s) s$disposition %in% c("unassessed", "deferred"), logical(1)))
  next_manifest$update_status <- if (incomplete) "partial" else "current"
  if (!incomplete) next_manifest$generation_id <- generation$id
  if (identical(next_manifest$schema_version, 3L)) {
    registration <- tryCatch(agentic_region_manifest_validate(next_manifest), error = identity)
    if (inherits(registration, "error")) plan$problems <- c(plan$problems, conditionMessage(registration))
  }
  next_manifest$profiles <- as.list(profiles)
  plan$preconditions[["dev/agentic-context.yml"]] <- agentic_update_fingerprint(agentic_read_bytes(manifest_path))
  if (identical(agentic_manifest_encode(next_manifest), agentic_manifest_encode(manifest))) {
    plan$manifest_candidate <- agentic_raw_text(agentic_read_bytes(manifest_path))
  } else {
    next_manifest$last_updated_by <- list(package = "reproducibleai", package_version = spec_book_version())
    plan$manifest_candidate <- agentic_raw_text(agentic_bytes(agentic_manifest_encode(next_manifest)))
  }
  if (!identical(charToRaw(enc2utf8(plan$manifest_candidate)), agentic_read_bytes(manifest_path)) &&
      (!"dev/agentic-context.yml" %in% plan$git$tracked || "dev/agentic-context.yml" %in% plan$git$dirty))
    plan$problems <- c(plan$problems, "The manifest must be tracked and free of uncommitted changes before application.")
  agentic_update_finish_plan(plan)
}

#' Apply a reviewed version-aware scaffold update
#'
#' Applies exact planned candidates, preserves unrelated dirty files, and writes
#' provenance last. Requires a concrete reviewed plan and explicit approval.
#' @param plan A plan from plan_agentic_context_update().
#' @param approved Must be TRUE after reviewing the exact candidates.
#' @param quiet Suppress progress messages.
#' @return A list of written paths, update status, and structural validation.
#' @details Rechecks scoped file/index state and plan integrity before writes.
#'   Failures attempt to restore only this operation's still-matching writes.
#'   Concurrent edits are preserved and partial recovery is reported. Multi-file
#'   atomicity, semantic correctness, and expert acceptance are not certified.
#' @export
apply_agentic_context_update <- function(plan, approved = FALSE, quiet = FALSE) {
  if (!inherits(plan, "agentic_context_update_plan") || !identical(plan$plan_id, agentic_update_plan_id(plan)))
    stop("Invalid or altered update plan; re-plan rather than editing it.", call. = FALSE)
  if (!validate_flag(approved, "approved")) stop("Application requires reviewed candidates and approved = TRUE.", call. = FALSE)
  quiet <- validate_flag(quiet, "quiet")
  if (length(plan$problems) || any(plan$operations$status != "ready"))
    stop("Update has unresolved review/preflight findings: ", paste(c(plan$problems,
      plan$operations$path[plan$operations$status != "ready"]), collapse = "; "), call. = FALSE)
  if (!agentic_supported_version(plan$schema_version, c(1L, 2L))) stop("Unsupported update plan schema.", call. = FALSE)
  root <- agentic_context_root(plan$path)
  paths <- names(plan$preconditions)
  for (p in paths) {
    absolute <- agentic_update_path(root, p)
    value <- if (file.exists(absolute)) agentic_read_bytes(absolute) else NULL
    if (!identical(agentic_update_fingerprint(value), plan$preconditions[[p]]))
      stop("Scaffold input changed after planning: ", p, call. = FALSE)
  }
  git <- agentic_update_git(root, paths)
  if (!git$available || !identical(git$branch, plan$git$branch) ||
      !identical(git$root, plan$git$root) || !identical(git$index, plan$git$index) ||
      !identical(git$dirty, plan$git$dirty)) stop("Scoped Git state changed after planning; re-plan.", call. = FALSE)
  writes <- list()
  for (i in which(plan$operations$action %in% c("create", "replace"))) {
    p <- plan$operations$path[i]
    writes[[p]] <- charToRaw(enc2utf8(plan$comparisons[[p]]$candidate))
  }
  manifest_path <- "dev/agentic-context.yml"
  manifest_bytes <- charToRaw(enc2utf8(plan$manifest_candidate))
  if (!identical(agentic_update_fingerprint(manifest_bytes), plan$preconditions[[manifest_path]]))
    writes[[manifest_path]] <- manifest_bytes
  # Validate the complete candidate scaffold before the first owner write.
  stage <- tempfile("scaffold-update-stage-"); dir.create(stage)
  for (p in paths) {
    bytes <- writes[[p]]
    if (is.null(bytes) && file.exists(file.path(root, p))) bytes <- agentic_read_bytes(file.path(root, p))
    if (!is.null(bytes)) {
      dest <- agentic_update_path(stage, p); dir.create(dirname(dest), recursive = TRUE, showWarnings = FALSE)
      writeBin(bytes, dest)
    }
  }
  agentic_update_validate(stage)
  originals <- lapply(names(writes), function(p) if (file.exists(file.path(root, p))) agentic_read_bytes(file.path(root, p)) else NULL)
  names(originals) <- names(writes)
  attempted <- character()
  result <- tryCatch({
    for (p in names(writes)) {
      # Repeat the file precondition immediately before installation. This is
      # still not a lock against another editor between check and replacement.
      absolute <- agentic_update_path(root, p)
      current <- if (file.exists(absolute)) agentic_read_bytes(absolute) else NULL
      if (!identical(agentic_update_fingerprint(current), plan$preconditions[[p]])) stop("Input changed during application: ", p)
      attempted <- c(attempted, p)
      agentic_update_write(absolute, writes[[p]])
    }
    for (p in paths) {
      expected <- if (p %in% names(writes)) agentic_update_fingerprint(writes[[p]]) else plan$preconditions[[p]]
      absolute <- agentic_update_path(root, p)
      current <- if (file.exists(absolute)) agentic_read_bytes(absolute) else NULL
      if (!identical(agentic_update_fingerprint(current), expected)) stop("Scaffold changed during application: ", p)
    }
    agentic_update_validate(root)
  }, error = identity)
  if (inherits(result, "error")) {
    partial <- character()
    for (p in rev(attempted)) {
      ok <- tryCatch({
        absolute <- agentic_update_path(root, p)
        current <- if (file.exists(absolute)) agentic_read_bytes(absolute) else NULL
        if (identical(agentic_update_fingerprint(current), agentic_update_fingerprint(writes[[p]]))) {
          if (is.null(originals[[p]])) unlink(absolute) else agentic_update_atomic(absolute, originals[[p]])
        } else if (!identical(agentic_update_fingerprint(current), agentic_update_fingerprint(originals[[p]]))) stop("Later edit retained")
        TRUE
      }, error = function(e) FALSE)
      if (!ok) partial <- c(partial, p)
    }
    stop(conditionMessage(result), "\n", if (length(partial)) paste0(
      "Partial recovery; later/unknown edits retained at: ", paste(partial, collapse = ", "),
      ". Inspect the diff; clean tracked preimages remain in Git at ", plan$git$head, ".") else
      "This operation's file writes were restored; unrelated work was preserved.", call. = FALSE)
  }
  if (!quiet) message("Scaffold update: ", plan$inventory$standard_version, "; ", length(writes), " files written; ",
    agentic_manifest_read(file.path(root, manifest_path))$update_status, ".")
  list(path = root, plan_id = plan$plan_id, files_written = names(writes),
    status = agentic_manifest_read(file.path(root, manifest_path))$update_status, validation = result)
}

agentic_update_named <- function(x, paths, arg) {
  if (!is.list(x) || length(x) && (is.null(names(x)) || anyDuplicated(names(x)) || any(!names(x) %in% paths)))
    stop(arg, " must be a named list of scoped scaffold paths.", call. = FALSE)
}
agentic_update_fingerprint <- function(bytes) if (is.null(bytes)) "absent" else agentic_sha256(bytes)
agentic_md5 <- function(bytes) {
  path <- tempfile(); on.exit(unlink(path)); writeBin(bytes, path)
  unname(tools::md5sum(path))
}
agentic_legacy_match <- function(bytes, hash) {
  if (is.null(bytes) || is.null(hash)) return(FALSE)
  text <- agentic_text(bytes)
  hash %in% vapply(list(bytes, charToRaw(text), charToRaw(gsub("\n", "\r\n", text, fixed = TRUE))), agentic_md5, character(1))
}
agentic_update_baseline <- function(path, local, manifest, profiles, supplied) {
  hash <- manifest$seeded_files[[path]]
  if (is.null(hash)) {
    if (!is.null(supplied)) stop("No recorded seed exists to verify this supplied baseline: ", path)
    return(NULL)
  }
  if (!is.null(supplied)) {
    bytes <- agentic_bytes(supplied)
    if (!agentic_legacy_match(bytes, hash)) stop("Supplied baseline does not match the recorded seed: ", path)
    return(bytes)
  }
  state <- manifest$file_states[[path]]
  if (!is.null(state$baseline_generation) && !is.null(state$baseline_repository)) {
    old <- tryCatch(agentic_generation_load(state$baseline_generation), error = function(e) NULL)
    if (!is.null(old)) {
      bytes <- tryCatch(agentic_generation_files(old, profiles, state$baseline_repository)[[path]], error = function(e) NULL)
      if (!is.null(bytes) && identical(agentic_sha256(charToRaw(agentic_text(bytes))), state$baseline_text_sha256)) return(bytes)
    }
  }
  if (agentic_legacy_match(local, hash)) local else NULL
}
agentic_update_plan_id <- function(plan) {
  plan$plan_id <- NULL; class(plan) <- NULL
  agentic_sha256(charToRaw(enc2utf8(agentic_json(plan))))
}
agentic_update_finish_plan <- function(plan) {
  plan$plan_id <- agentic_update_plan_id(plan)
  class(plan) <- "agentic_context_update_plan"; plan
}
agentic_update_git <- function(root, paths) {
  run <- function(args) {
    if (!nzchar(Sys.which("git"))) return(character())
    out <- suppressWarnings(system2("git", c("--no-optional-locks", "-C", shQuote(root), "-c", "core.quotepath=false",
      vapply(args, shQuote, character(1))), stdout = TRUE, stderr = FALSE))
    if (!is.null(attr(out, "status"))) character() else out
  }
  top <- run(c("rev-parse", "--show-toplevel"))
  head <- run(c("rev-parse", "--verify", "HEAD"))
  available <- length(top) == 1L && length(head) == 1L && identical(tolower(normalizePath(top, winslash = "/")), tolower(root))
  index <- run(c("ls-files", "--stage", "--", paths))
  tracked <- sub("^[^\t]+\t", "", index)
  dirty <- sort(unique(c(run(c("diff", "--name-only", "--", paths)),
    run(c("diff", "--cached", "--name-only", "--", paths)))))
  list(available = available, root = top, head = head,
    branch = run(c("rev-parse", "--symbolic-full-name", "HEAD")), index = index, tracked = tracked,
    dirty = dirty)
}
agentic_update_diff <- function(before, after, path) {
  if (is.null(before)) before <- raw()
  if (!nzchar(Sys.which("git"))) return(paste0("--- original/", path, "\n", agentic_text(before), "\n+++ candidate/", path, "\n", agentic_text(after)))
  files <- c(tempfile(), tempfile()); on.exit(unlink(files))
  writeBin(before, files[1]); writeBin(after, files[2])
  out <- suppressWarnings(system2("git", c("diff", "--no-index", "--no-ext-diff", "--no-textconv", "--",
    shQuote(files[1]), shQuote(files[2])), stdout = TRUE, stderr = FALSE))
  out <- out[!grepl("^(diff --git |index )", out)]
  old_header <- which(startsWith(out, "--- "))[1]
  new_header <- which(startsWith(out, "+++ "))[1]
  if (!is.na(old_header)) out[old_header] <- paste0("--- original/", path)
  if (!is.na(new_header)) out[new_header] <- paste0("+++ candidate/", path)
  paste(out, collapse = "\n")
}
agentic_update_validate <- function(root) {
  validation <- validate_agentic_context(root)
  if (!validation$valid) stop("Candidate scaffold failed structural validation: ",
    paste(validation$findings$message[validation$findings$level == "error"], collapse = "; "), call. = FALSE)
  validation
}
agentic_update_write <- function(path, bytes) agentic_update_atomic(path, bytes)
agentic_update_atomic <- function(path, bytes) {
  dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)
  stage <- tempfile(".reproducibleai-update-", tmpdir = dirname(path))
  backup <- tempfile(".reproducibleai-previous-", tmpdir = dirname(path))
  on.exit(unlink(stage), add = TRUE)
  writeBin(bytes, stage)
  existed <- file.exists(path)
  if (existed && !file.rename(path, backup)) stop("Could not preserve previous file: ", path)
  if (!file.rename(stage, path)) {
    if (existed && !file.rename(backup, path)) stop("File installation failed; preimage remains at ", backup)
    stop("Could not install staged file: ", path)
  }
  if (existed) unlink(backup)
  invisible(path)
}

#' @export
print.agentic_context_update_plan <- function(x, ...) {
  cat("Scaffold update plan ", substr(x$plan_id, 1L, 12L), "\n", sep = "")
  cat("Repository: ", x$path, "\nTarget: ", x$target_generation, "\n", sep = "")
  if (nrow(x$operations)) print(x$operations[c("path", "classification", "action", "status")], row.names = FALSE)
  if (length(x$problems)) cat("Preflight findings:\n", paste0("- ", x$problems, collapse = "\n"), "\n", sep = "")
  cat("Inspect $comparisons for exact old/local/target/candidate text and diffs.\n")
  if (length(x$regions)) cat("Inspect $regions for body comparisons, protected-span hashes, and cross-boundary review.\n")
  invisible(x)
}
