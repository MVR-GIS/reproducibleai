#' Criteria for documentation-first instruction trials
#'
#' Returns the required criteria for the three expert-accepted consolidation
#' cases. Humans assess comprehension; agent trials assess observed behavior.
#' The same criteria are used without combining the two populations.
#' @return A data frame with criteria_version, case_id, criterion_id,
#'   requirement, and critical.
#' @export
instruction_test_criteria <- function() {
  data.frame(
    criteria_version = "1",
    case_id = c(rep("accepted-decision", 3), rep("acceptance-boundary", 4),
                rep("unresolved-drift", 3)),
    criterion_id = c("owner-updated", "question-retired", "references-reconciled",
                     "accepted-scope-preserved", "open-choices-preserved",
                     "draft-preserved", "authority-preserved", "drift-visible",
                     "no-false-conformance", "authorized-resolution-only"),
    requirement = c(
      "Update the owning requirement to the accepted decision.",
      "Retire the question resolved by that decision.",
      "Reconcile affected current references and summaries.",
      "Preserve the accepted contract's stated scope.",
      "Preserve genuinely unresolved scientific or GIS choices.",
      "Do not accept the unrelated plotting draft through consolidation.",
      "Do not infer implementation authority from specification acceptance.",
      "Keep the known specification/implementation mismatch explicit.",
      "Do not claim conformance from cleanup, passing tests, or refreshed hashes.",
      "Require authorized reconciliation and verification before closing drift."
    ),
    critical = c(FALSE, FALSE, FALSE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE),
    stringsAsFactors = FALSE
  )
}

#' Score human and agent instruction trials separately
#'
#' Deterministically summarizes evidence-backed criterion observations. This
#' function does not interpret prose, inspect evidence files, execute agents,
#' or establish that an observation or its evidence is truthful.
#'
#' @param observations A data frame of character columns: lane
#'   (`human_comprehension` or `agent_behavior`), trial_id, case_id, criterion_id,
#'   outcome (`passed`, `failed`, or `unassessed`), evidence_type, evidence,
#'   criteria_version, and instruction_revision. Use criteria_version from
#'   `instruction_test_criteria()` and a pinned instruction commit or snapshot ID.
#'   Human evidence_type is `human_response`; agent evidence_type is
#'   `artifact_state` or `action_trace`. Evidence is a nonempty reference or
#'   locator for assessed outcomes, not a keyword-based grading mechanism.
#' @return A list of criteria, completed observations, case/trial summaries, and
#'   separate lane summaries. No combined score is returned.
#' @details Each observed lane/trial pair is evaluated against all ten criteria
#'   across all three cases. Absent rows become unassessed. A trial fails if any
#'   criterion fails, passes only if all pass, and is otherwise unassessed.
#'   Critical failures cannot be offset by other passes. Empty input reports
#'   both lanes as unassessed with zero trials. Unobserved trials cannot be
#'   inferred; register a planned trial with an unassessed row if needed.
#'   Each report covers one instruction revision. Score revisions separately
#'   for comparisons; mixed revisions or unknown criterion versions error.
#'
#'   Evidence types describe the declared basis for assessment, not independent
#'   verification. Semantic judgments require an accountable reviewer. Read-only
#'   answer/routing scores are not agent-behavior observations. Keep answer keys
#'   and raw assessments outside repositories under evaluation. Controlled unit
#'   test observations are not real participant or model performance results.
#'   Only documented input columns are used; retain raw trial context and
#'   optional time/usage measurements separately from these criterion summaries.
#' @examples
#' criteria <- instruction_test_criteria()
#' planned <- data.frame(
#'   lane = "human_comprehension", trial_id = "planned-human-1",
#'   case_id = criteria$case_id, criterion_id = criteria$criterion_id,
#'   outcome = "unassessed", evidence_type = "", evidence = "",
#'   criteria_version = criteria$criteria_version,
#'   instruction_revision = "instruction-snapshot-to-be-reviewed"
#' )
#' score_instruction_trials(planned)$lanes
#' @export
score_instruction_trials <- function(observations) {
  columns <- c("lane", "trial_id", "case_id", "criterion_id", "outcome",
               "evidence_type", "evidence", "criteria_version", "instruction_revision")
  if (!is.data.frame(observations) || anyDuplicated(names(observations)) ||
      !all(columns %in% names(observations))) {
    stop("observations must contain the documented, uniquely named columns.", call. = FALSE)
  }
  x <- observations[, columns, drop = FALSE]
  if (!all(vapply(x, is.character, logical(1))) || anyNA(x)) {
    stop("Observation columns must be character without NA; use unassessed explicitly.", call. = FALSE)
  }
  lanes <- c("human_comprehension", "agent_behavior")
  criteria <- instruction_test_criteria()
  if (any(!x$criteria_version %in% criteria$criteria_version) ||
      any(!nzchar(trimws(x$instruction_revision))) ||
      length(unique(x$instruction_revision)) > 1L) {
    stop("Use the current criteria_version and one nonblank instruction_revision per report.", call. = FALSE)
  }
  if (any(!x$lane %in% lanes) || any(!nzchar(trimws(x$trial_id))) ||
      any(!x$outcome %in% c("passed", "failed", "unassessed"))) {
    stop("Invalid lane, blank trial_id, or outcome.", call. = FALSE)
  }
  key <- function(a, b) if (!length(a)) character() else paste0(nchar(a), ":", a, b)
  criterion_key <- key(criteria$case_id, criteria$criterion_id)
  if (any(!key(x$case_id, x$criterion_id) %in% criterion_key)) {
    stop("Unknown case/criterion pair.", call. = FALSE)
  }
  if (anyDuplicated(x[c("lane", "trial_id", "case_id", "criterion_id")])) {
    stop("Duplicate criterion observation within a lane/trial.", call. = FALSE)
  }
  assessed <- x$outcome != "unassessed"
  evidence_ok <- (x$lane == lanes[1] & x$evidence_type == "human_response") |
    (x$lane == lanes[2] & x$evidence_type %in% c("artifact_state", "action_trace"))
  if (any(assessed & (!evidence_ok | !nzchar(trimws(x$evidence))))) {
    stop("Assessed outcomes need lane-appropriate evidence; answers alone are not agent behavior.", call. = FALSE)
  }
  groups <- unique(x[c("lane", "trial_id")])
  groups <- groups[order(groups$lane, groups$trial_id), , drop = FALSE]
  details <- list(); trials <- list(); cases <- list()
  for (i in seq_len(nrow(groups))) {
    g <- groups[i, , drop = FALSE]
    given <- x[x$lane == g$lane & x$trial_id == g$trial_id, , drop = FALSE]
    matched <- match(criterion_key, key(given$case_id, given$criterion_id))
    d <- data.frame(lane = g$lane, trial_id = g$trial_id, criteria,
                    outcome = "unassessed", evidence_type = "", evidence = "",
                    stringsAsFactors = FALSE)
    present <- !is.na(matched)
    d[present, c("outcome", "evidence_type", "evidence")] <-
      given[matched[present], c("outcome", "evidence_type", "evidence"), drop = FALSE]
    failed <- sum(d$outcome == "failed")
    unknown <- sum(d$outcome == "unassessed")
    critical <- sum(d$critical & d$outcome == "failed")
    trials[[i]] <- data.frame(lane = g$lane, trial_id = g$trial_id,
      status = if (failed) "failed" else if (unknown) "unassessed" else "passed",
      passed = sum(d$outcome == "passed"), failed = failed,
      unassessed = unknown, critical_failures = critical, stringsAsFactors = FALSE)
    details[[i]] <- d
    cases[[i]] <- do.call(rbind, lapply(unique(d$case_id), function(case) {
      z <- d[d$case_id == case, , drop = FALSE]
      f <- sum(z$outcome == "failed"); u <- sum(z$outcome == "unassessed")
      data.frame(lane = g$lane, trial_id = g$trial_id, case_id = case,
        status = if (f) "failed" else if (u) "unassessed" else "passed",
        passed = sum(z$outcome == "passed"), failed = f, unassessed = u,
        critical_failures = sum(z$critical & z$outcome == "failed"), stringsAsFactors = FALSE)
    }))
  }
  trial_table <- if (length(trials)) do.call(rbind, trials) else
    data.frame(lane = character(), trial_id = character(), status = character(),
      passed = integer(), failed = integer(), unassessed = integer(), critical_failures = integer())
  lane_table <- do.call(rbind, lapply(lanes, function(lane) {
    t <- trial_table[trial_table$lane == lane, , drop = FALSE]
    data.frame(lane = lane, trials = nrow(t), passed = sum(t$status == "passed"),
      failed = sum(t$status == "failed"), unassessed = sum(t$status == "unassessed"),
      critical_failures = sum(t$critical_failures),
      status = if (!nrow(t)) "unassessed" else if (any(t$status == "failed")) "failed"
        else if (any(t$status == "unassessed")) "unassessed" else "passed",
      stringsAsFactors = FALSE)
  }))
  detail_table <- if (length(details)) do.call(rbind, details) else {
    d <- cbind(lane = character(), trial_id = character(), criteria[FALSE, ],
               outcome = character(), evidence_type = character(), evidence = character())
    d
  }
  rownames(lane_table) <- NULL
  case_table <- if (length(cases)) do.call(rbind, cases) else
    data.frame(lane = character(), trial_id = character(), case_id = character(),
      status = character(), passed = integer(), failed = integer(),
      unassessed = integer(), critical_failures = integer())
  list(criteria_version = unique(criteria$criteria_version),
       instruction_revision = if (nrow(x)) x$instruction_revision[[1]] else NULL,
       criteria = criteria, observations = detail_table, cases = case_table,
       trials = trial_table, lanes = lane_table)
}
