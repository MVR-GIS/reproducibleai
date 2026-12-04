#' Check explicitly declared context evidence offline
#'
#' Checks document/source paths, recorded local-file MD5 checksums, citation
#' metadata, and declared review status. This opt-in diagnostic does not parse
#' prose, contact external services, modify files, or establish that a source
#' supports a claim. It is separate from Standard 0.1 scaffold validation.
#'
#' @param evidence A data frame with character columns `claim_id`, `claim_path`,
#'   `source_kind` (`"local"` or `"external"`), and `source`. Each row is one
#'   claim/source link; multiple rows may share a claim identifier. Optional
#'   character columns are `locator`, `revision`, `source_hash`, and
#'   `review_status` (`"pending"`, `"reviewed"`, or `"disputed"`). Missing optional
#'   values are treated as empty; missing review status means `"pending"`.
#' @param path Existing root directory for repository-relative paths. Local paths
#'   must stay inside this root and cannot contain parent (`..`) components.
#'
#' @return A list with `records` (row, claim ID, source state) and `findings`
#'   (row, claim ID, level, code, path, message). No overall scientific-validity
#'   or requirements-completeness flag is returned. An `unchanged` source state
#'   means only that local bytes match the supplied checksum. External sources
#'   are always `external_unchecked`. An empty input reports unknown coverage.
#'
#' @details `source_hash` is an optional 32-character hexadecimal MD5 digest of a
#'   local source file, supplied by the caller. MD5 is used for change detection,
#'   consistent with existing package tooling, not for security or authority.
#'   A revision is descriptive metadata, not an independently checked version.
#'   External source identifiers must use `http:`, `https:`, `doi:`, or `urn:`;
#'   basic scheme-specific structure is checked, not complete URI conformance or
#'   registration. Their existence, content, and hashes are never checked over
#'   the network. Scheme names are case-insensitive.
#'
#'   The caller selects the evidence scope. Findings cannot reveal undeclared
#'   claims, establish source applicability, or certify semantic agreement.
#'   Ordinary data-frame/CSV tooling can supply records; no registry is required.
#'
#' @examples
#' root <- tempfile()
#' dir.create(root)
#' writeLines("A maintained claim", file.path(root, "claim.md"))
#' evidence <- data.frame(
#'   claim_id = "example", claim_path = "claim.md",
#'   source_kind = "external", source = "doi:10.3133/sir20135078",
#'   locator = "Table 5, equation 1, p. 19", revision = "2013",
#'   review_status = "pending"
#' )
#' result <- check_context_evidence(evidence, root)
#' result$findings
#' unlink(root, recursive = TRUE)
#' @export
check_context_evidence <- function(evidence, path = ".") {
  root <- agentic_context_root(path)
  required <- c("claim_id", "claim_path", "source_kind", "source")
  optional <- c("locator", "revision", "source_hash", "review_status")
  if (!is.data.frame(evidence) || anyDuplicated(names(evidence)) ||
      !all(required %in% names(evidence))) {
    stop("`evidence` must be a data frame with unique column names and columns: ",
         paste(required, collapse = ", "), ".", call. = FALSE)
  }
  for (column in intersect(c(required, optional), names(evidence))) {
    if (!is.character(evidence[[column]])) {
      stop("Evidence column `", column, "` must be character.", call. = FALSE)
    }
    evidence[[column]][is.na(evidence[[column]])] <- ""
    evidence[[column]] <- trimws(evidence[[column]])
  }
  for (column in setdiff(optional, names(evidence))) evidence[[column]] <- rep("", nrow(evidence))
  evidence$review_status[evidence$review_status == ""] <- "pending"
  records <- data.frame(row = seq_len(nrow(evidence)), claim_id = evidence$claim_id,
                        source_state = rep("unknown", nrow(evidence)), stringsAsFactors = FALSE)
  findings <- data.frame(row = integer(), claim_id = character(), level = character(),
                         code = character(), path = character(), message = character(),
                         stringsAsFactors = FALSE)
  add <- function(row, level, code, target, message) {
    findings[nrow(findings) + 1L, ] <<- list(
      row, if (is.na(row)) "" else evidence$claim_id[[row]], level, code, target, message
    )
  }
  if (!nrow(evidence)) {
    add(NA_integer_, "warning", "coverage_unknown", "", "No evidence links were supplied; coverage is unknown.")
  }
  for (i in seq_len(nrow(evidence))) {
    item <- evidence[i, , drop = FALSE]
    if (!nzchar(item$claim_id)) add(i, "error", "missing_claim_id", item$claim_path, "Claim identifier is missing.")
    claim <- context_evidence_file(item$claim_path, root)
    if (claim$state != "present") {
      add(i, "error", paste0("claim_", claim$state), item$claim_path,
          "Claim document must be an existing file within the supplied root.")
    }
    if (!nzchar(item$locator)) add(i, "warning", "missing_locator", item$source, "A precise source locator has not been recorded.")
    if (!nzchar(item$revision) && !nzchar(item$source_hash)) {
      add(i, "warning", "missing_pin", item$source, "Neither a source revision nor a local checksum has been recorded.")
    }
    if (!item$review_status %in% c("pending", "reviewed", "disputed")) {
      add(i, "error", "invalid_review_status", item$claim_path, "Review status must be pending, reviewed, or disputed.")
    } else if (item$review_status != "reviewed") {
      add(i, "warning", paste0("review_", item$review_status), item$claim_path,
          "The declared claim/source relationship still needs human resolution.")
    }
    if (!nzchar(item$source)) {
      add(i, "error", "missing_source", "", "Source identity is missing; source coverage is unknown.")
      next
    }
    if (item$source_kind == "external") {
      if (!context_evidence_external(item$source)) {
        add(i, "error", "invalid_external_identifier", item$source,
            "External identifier lacks supported http(s), DOI, or URN structure.")
        next
      }
      records$source_state[[i]] <- "external_unchecked"
      add(i, "info", "external_unchecked", item$source, "External source content and availability were not checked.")
      if (nzchar(item$source_hash)) add(i, "info", "external_hash_unchecked", item$source, "An external checksum was supplied but cannot be verified offline.")
    } else if (item$source_kind == "local") {
      source <- context_evidence_file(item$source, root)
      records$source_state[[i]] <- source$state
      if (source$state != "present") {
        add(i, "error", paste0("source_", source$state), item$source,
            "Local source must be an existing file within the supplied root.")
        next
      }
      if (!nzchar(item$source_hash)) {
        records$source_state[[i]] <- "present_unhashed"
        add(i, "info", "local_hash_unchecked", item$source, "Local source exists; no checksum comparison was possible.")
      } else if (!grepl("^[A-Fa-f0-9]{32}$", item$source_hash)) {
        records$source_state[[i]] <- "unknown"
        add(i, "error", "invalid_source_hash", item$source, "Local source_hash must be a 32-character hexadecimal MD5 digest.")
      } else {
        actual <- suppressWarnings(unname(tools::md5sum(source$file)))
        if (is.na(actual)) {
          records$source_state[[i]] <- "unreadable"
          add(i, "error", "source_unreadable", item$source, "Local source checksum could not be read.")
        } else if (actual != tolower(item$source_hash)) {
          records$source_state[[i]] <- "changed"
          add(i, "warning", "source_changed", item$source, "Source bytes differ from the recorded checksum; review is needed.")
        } else records$source_state[[i]] <- "unchanged"
      }
    } else {
      add(i, "error", "invalid_source_kind", item$source, "Source kind must be local or external.")
    }
  }
  list(records = records, findings = findings)
}

context_evidence_external <- function(identifier) {
  # Bounded structural checks, not a URI parser or a resolution/registration test.
  patterns <- c(
    "^https?://(?:[^/?#\\s@\\\\]+@)?(?:\\[[0-9A-Za-z:.%_-]+\\]|[^:/?#\\s@\\[\\]\\\\]+)(?::[0-9]+)?(?:[/?#][^\\s\\\\]*)?$",
    "^doi:10\\.[0-9]+(?:\\.[0-9]+)*/[^\\s]+$",
    "^urn:[A-Za-z0-9][A-Za-z0-9-]{0,30}[A-Za-z0-9]:[^/?#\\s][^\\s]*$"
  )
  any(vapply(patterns, function(pattern) {
    grepl(pattern, identifier, ignore.case = TRUE, perl = TRUE)
  }, logical(1)))
}

context_evidence_file <- function(target, root) {
  target <- gsub("\\\\", "/", target)
  if (!nzchar(target)) return(list(state = "missing", file = NULL))
  if (grepl("^[/~]|^[A-Za-z]:|(^|/)\\.\\.(/|$)", target)) {
    return(list(state = "outside_root", file = NULL))
  }
  full <- file.path(root, target)
  if (!file.exists(full) || dir.exists(full)) return(list(state = "missing", file = NULL))
  resolved <- tryCatch(normalizePath(full, winslash = "/", mustWork = TRUE),
                       error = function(e) NA_character_)
  if (is.na(resolved)) return(list(state = "unreadable", file = NULL))
  boundary <- paste0(sub("/+$", "", root), "/")
  compared <- resolved
  if (.Platform$OS.type == "windows") {
    compared <- tolower(compared)
    boundary <- tolower(boundary)
  }
  if (!startsWith(compared, boundary)) return(list(state = "outside_root", file = NULL))
  list(state = "present", file = resolved)
}
