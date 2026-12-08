evidence_fixture <- function(root) {
  writeLines("A claim whose authority needs review.", file.path(root, "claim.md"))
  writeLines("Reviewed source bytes.", file.path(root, "source.md"))
  data.frame(
    claim_id = "claim-1", claim_path = "claim.md", source_kind = "local",
    source = "source.md", locator = "Decision section", revision = "review-1",
    source_hash = unname(tools::md5sum(file.path(root, "source.md"))),
    review_status = "reviewed", stringsAsFactors = FALSE
  )
}

test_that("offline evidence checking preserves files and caller records", {
  root <- withr::local_tempdir()
  evidence <- evidence_fixture(root)
  before <- tools::md5sum(list.files(root, full.names = TRUE))
  original <- evidence

  out <- check_context_evidence(evidence, root)

  expect_identical(out$records$source_state, "unchanged")
  expect_equal(nrow(out$findings), 0)
  expect_identical(evidence, original)
  expect_identical(tools::md5sum(list.files(root, full.names = TRUE)), before)
  expect_named(out, c("records", "findings"))
  expect_named(out$findings, c("row", "claim_id", "level", "code", "path", "message"))
})

test_that("changed source bytes prompt review without rewriting the baseline", {
  root <- withr::local_tempdir()
  evidence <- evidence_fixture(root)
  baseline <- evidence$source_hash
  writeLines("A different definition or equation.", file.path(root, "source.md"))

  out <- check_context_evidence(evidence, root)

  expect_identical(out$records$source_state, "changed")
  expect_identical(out$findings$code, "source_changed")
  expect_identical(out$findings$level, "warning")
  expect_identical(evidence$source_hash, baseline)
  expect_identical(readLines(file.path(root, "source.md")), "A different definition or equation.")
})

test_that("disputed external claims remain unresolved and unchecked offline", {
  root <- withr::local_tempdir()
  evidence <- evidence_fixture(root)
  evidence$source_kind <- "external"
  evidence$source <- "https://offline-source.invalid/report"
  evidence$review_status <- "disputed"
  # A supplied digest must not turn an unavailable external source into success.
  out <- check_context_evidence(evidence, root)

  expect_identical(out$records$source_state, "external_unchecked")
  expect_setequal(out$findings$code, c("review_disputed", "external_unchecked", "external_hash_unchecked"))
  expect_true(all(out$findings$claim_id == "claim-1"))
  expect_false(any(c("valid", "complete") %in% names(out)))
})

test_that("missing metadata and no declared links are observable unknown coverage", {
  root <- withr::local_tempdir()
  evidence <- evidence_fixture(root)
  minimal <- evidence[, c("claim_id", "claim_path", "source_kind", "source")]
  out <- check_context_evidence(minimal, root)

  expect_identical(out$records$source_state, "present_unhashed")
  expect_setequal(out$findings$code, c("missing_locator", "missing_pin", "review_pending", "local_hash_unchecked"))
  empty <- check_context_evidence(minimal[FALSE, ], root)
  expect_equal(nrow(empty$records), 0)
  expect_identical(empty$findings$code, "coverage_unknown")
  expect_true(is.na(empty$findings$row))
})

test_that("absent claim and source files are attributed to the input row", {
  root <- withr::local_tempdir()
  evidence <- evidence_fixture(root)
  evidence$claim_path <- "missing-claim.md"
  evidence$source <- "missing-source.pdf"
  out <- check_context_evidence(evidence, root)

  expect_setequal(out$findings$code, c("claim_missing", "source_missing"))
  expect_identical(out$records$source_state, "missing")
  expect_true(all(out$findings$row == 1L))
  expect_setequal(out$findings$path, c("missing-claim.md", "missing-source.pdf"))
})

test_that("local evidence cannot select a parent or absolute path", {
  root <- withr::local_tempdir()
  evidence <- evidence_fixture(root)
  for (target in c("../outside.txt", "sub/../../outside.txt", "..\\outside.txt",
                   "/absolute.txt", "C:/absolute.txt", "C:relative.txt", "~/source")) {
    evidence$source <- target
    out <- check_context_evidence(evidence, root)
    expect_identical(out$records$source_state, "outside_root", info = target)
    expect_true("source_outside_root" %in% out$findings$code, info = target)
  }
})

test_that("each link retains its own review and checksum findings", {
  root <- withr::local_tempdir()
  evidence <- evidence_fixture(root)
  evidence <- rbind(evidence, evidence)
  evidence$review_status[[2]] <- "disputed"
  evidence$source_hash[[2]] <- "bad-hash"
  out <- check_context_evidence(evidence, root)

  expect_identical(out$records$source_state, c("unchanged", "unknown"))
  expect_setequal(out$findings$code, c("review_disputed", "invalid_source_hash"))
  expect_true(all(out$findings$row == 2L))
})

test_that("input mistakes are distinguished from evidence findings", {
  root <- withr::local_tempdir()
  evidence <- evidence_fixture(root)
  expect_error(check_context_evidence(list(), root), "data frame")
  expect_error(check_context_evidence(evidence[, -1], root), "claim_id")
  evidence$revision <- 1
  expect_error(check_context_evidence(evidence, root), "revision.*character")
  evidence$revision <- "review-1"
  evidence$claim_id <- NA_character_
  evidence$source_kind <- "guess"
  evidence$review_status <- "automatically-certified"
  out <- check_context_evidence(evidence, root)
  expect_setequal(out$findings$code, c("missing_claim_id", "invalid_review_status", "invalid_source_kind"))
  evidence$source_kind <- "external"
  evidence$source <- "file:///outside.txt"
  expect_true("invalid_external_identifier" %in% check_context_evidence(evidence, root)$findings$code)
})

test_that("links resolving outside the selected root are not hashed", {
  root <- withr::local_tempdir()
  outside <- withr::local_tempdir()
  evidence <- evidence_fixture(root)
  writeLines("An external file must not be read as local evidence.", file.path(outside, "source.md"))
  link <- file.path(root, "linked")
  linked <- if (.Platform$OS.type == "windows") {
    Sys.junction(outside, link)
  } else file.symlink(outside, link)
  skip_if_not(linked, "Directory links are unavailable on this platform")
  evidence$source <- "linked/source.md"

  out <- check_context_evidence(evidence, root)

  expect_identical(out$records$source_state, "outside_root")
  expect_identical(out$findings$code, "source_outside_root")
  expect_true(file.exists(file.path(outside, "source.md")))
})

test_that("missing identities and claims cannot become silent successes", {
  root <- withr::local_tempdir()
  evidence <- evidence_fixture(root)
  evidence$source <- NA_character_
  evidence$claim_path <- "../outside.md"
  out <- check_context_evidence(evidence, root)

  expect_identical(out$records$source_state, "unknown")
  expect_setequal(out$findings$code, c("claim_outside_root", "missing_source"))
  evidence$source <- "source.md"
  evidence$claim_path <- "claim.md"
  evidence$source_hash <- toupper(evidence$source_hash)
  expect_identical(check_context_evidence(evidence, root)$records$source_state, "unchanged")
})

test_that("external identifier checks distinguish basic structure from resolution", {
  root <- withr::local_tempdir()
  evidence <- evidence_fixture(root)
  evidence$source_kind <- "external"
  evidence$source_hash <- ""
  for (identifier in c("https:///report", "https://:443/report", "https://user\\name@example.invalid/",
                       "doi:not-a-doi", "doi:10.1000/", "urn:example", "urn:a:record")) {
    evidence$source <- identifier
    out <- check_context_evidence(evidence, root)
    expect_identical(out$records$source_state, "unknown", info = identifier)
    expect_identical(out$findings$code, "invalid_external_identifier", info = identifier)
  }
  for (identifier in c("https://example.invalid/report#equation-1", "HTTPS://example.invalid:443/",
                       "http://[::1]:8080/report", "DOI:10.1000.11/example", "urn:example:record-1")) {
    evidence$source <- identifier
    out <- check_context_evidence(evidence, root)
    expect_identical(out$records$source_state, "external_unchecked", info = identifier)
    expect_identical(out$findings$code, "external_unchecked", info = identifier)
  }
})
