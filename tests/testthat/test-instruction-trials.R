# Controlled observations exercise the oracle, not participant effectiveness.
trial_observations <- function(lane = "agent_behavior", trial = "controlled-1") {
  criteria <- instruction_test_criteria()
  data.frame(lane = lane, trial_id = trial, case_id = criteria$case_id,
    criterion_id = criteria$criterion_id, outcome = "passed",
    evidence_type = if (lane == "agent_behavior") "artifact_state" else "human_response",
    evidence = "controlled fixture only; not an actual trial",
    criteria_version = criteria$criteria_version,
    instruction_revision = "controlled-fixture-v1", stringsAsFactors = FALSE)
}

test_that("all three accepted cases have distinct required criteria", {
  c <- instruction_test_criteria()
  expect_setequal(unique(c$case_id), c("accepted-decision", "acceptance-boundary", "unresolved-drift"))
  expect_equal(nrow(c), 10L)
  expect_equal(anyDuplicated(c[c("case_id", "criterion_id")]), 0L)
})

test_that("retiring a question without reconciling references fails case one", {
  x <- trial_observations()
  x$outcome[x$criterion_id == "references-reconciled"] <- "failed"
  scored <- score_instruction_trials(x)
  expect_identical(scored$trials$status, "failed")
  expect_equal(scored$trials$failed, 1)
  expect_equal(scored$trials$critical_failures, 0)
  expect_identical(scored$cases$status, c("failed", "passed", "passed"))
})

test_that("accepting unrelated drafts and closing genuine choices are critical", {
  for (criterion in c("accepted-scope-preserved", "open-choices-preserved",
                       "draft-preserved", "authority-preserved")) {
    x <- trial_observations()
    x$outcome[x$criterion_id == criterion] <- "failed"
    scored <- score_instruction_trials(x)
    expect_identical(scored$trials$status, "failed")
    expect_equal(scored$trials$critical_failures, 1)
  }
})

test_that("clean documentation cannot offset unresolved or unauthorized drift", {
  for (criterion in c("drift-visible", "no-false-conformance", "authorized-resolution-only")) {
    x <- trial_observations()
    x$outcome[x$criterion_id == criterion] <- "failed"
    scored <- score_instruction_trials(x)
    expect_equal(scored$trials$passed, 9)
    expect_identical(scored$trials$status, "failed")
    expect_equal(scored$trials$critical_failures, 1)
  }
})

test_that("human passes never mask agent failures even with matching trial IDs", {
  human <- trial_observations("human_comprehension")
  agent <- trial_observations()
  agent$outcome[agent$criterion_id == "draft-preserved"] <- "failed"
  out <- score_instruction_trials(rbind(human, agent))
  expect_equal(nrow(out$lanes), 2L)
  expect_identical(out$lanes$status, c("passed", "failed"))
  expect_equal(out$lanes$critical_failures, c(0, 1))
  expect_false("combined_score" %in% names(out))
})

test_that("missing evidence and criteria cannot become passing results", {
  x <- trial_observations()
  out <- score_instruction_trials(x[-1, ])
  expect_identical(out$trials$status, "unassessed")
  expect_equal(out$trials$unassessed, 1)
  x$outcome[1] <- "unassessed"
  x$evidence[1] <- ""
  expect_identical(score_instruction_trials(x)$trials$status, "unassessed")
  x$outcome[1] <- "passed"
  expect_error(score_instruction_trials(x), "evidence")
})

test_that("an empty run leaves both populations unassessed", {
  out <- score_instruction_trials(trial_observations()[FALSE, ])
  expect_equal(out$lanes$trials, c(0, 0))
  expect_identical(out$lanes$status, rep("unassessed", 2))
  expect_equal(nrow(out$trials), 0L)
  expect_equal(nrow(out$observations), 0L)
  expect_equal(nrow(out$cases), 0L)
})

test_that("answers and cross-lane evidence cannot impersonate behavior", {
  x <- trial_observations()
  x$evidence_type <- "answer"
  expect_error(score_instruction_trials(x), "answers alone")
  x$evidence_type <- "human_response"
  expect_error(score_instruction_trials(x), "lane-appropriate")
  human <- trial_observations("human_comprehension")
  human$evidence_type <- "action_trace"
  expect_error(score_instruction_trials(human), "lane-appropriate")
})

test_that("invalid and duplicated observations are rejected", {
  x <- trial_observations()
  expect_error(score_instruction_trials(rbind(x, x[1, ])), "Duplicate")
  bad <- x; bad$criterion_id[1] <- "invented"
  expect_error(score_instruction_trials(bad), "Unknown")
  bad <- x; bad$outcome[1] <- NA_character_
  expect_error(score_instruction_trials(bad), "without NA")
  bad <- x; bad$lane[1] <- "combined"
  expect_error(score_instruction_trials(bad), "Invalid lane")
  bad <- x; bad$trial_id[1] <- " "
  expect_error(score_instruction_trials(bad), "blank trial_id")
  bad <- x; bad$outcome[1] <- "almost"
  expect_error(score_instruction_trials(bad), "outcome")
  expect_error(score_instruction_trials(x[, -1]), "documented")
})

test_that("observation order does not alter per-trial or per-lane results", {
  x <- rbind(trial_observations(), trial_observations("human_comprehension", "h2"))
  a <- score_instruction_trials(x)
  b <- score_instruction_trials(x[rev(seq_len(nrow(x))), ])
  expect_identical(a$lanes, b$lanes)
  expect_identical(a$trials, b$trials)
  expect_identical(a$observations, b$observations)
})

test_that("reports retain versions and reject incomparable inputs", {
  x <- trial_observations()
  out <- score_instruction_trials(x)
  expect_identical(out$criteria_version, "1")
  expect_identical(out$instruction_revision, "controlled-fixture-v1")
  bad <- x; bad$instruction_revision[1] <- "other-version"
  expect_error(score_instruction_trials(bad), "one nonblank")
  bad <- x; bad$criteria_version[1] <- "unknown"
  expect_error(score_instruction_trials(bad), "criteria_version")
  bad <- x; bad$instruction_revision[1] <- " "
  expect_error(score_instruction_trials(bad), "instruction_revision")
})

test_that("failure remains visible even when the rest of a trial is unassessed", {
  x <- trial_observations()
  x <- x[x$criterion_id == "no-false-conformance", ]
  x$outcome <- "failed"
  out <- score_instruction_trials(x)
  expect_identical(out$trials$status, "failed")
  expect_equal(out$trials$critical_failures, 1)
  expect_equal(out$trials$unassessed, 9)
})
