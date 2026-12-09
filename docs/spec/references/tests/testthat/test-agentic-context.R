local_git_repository <- function(path = tempfile()) {
  tmp <- path
  dir.create(tmp, showWarnings = FALSE)
  system2("git", c("-C", shQuote(tmp), "init", "--quiet"))
  system2("git", c("-C", shQuote(tmp), "config", "user.email", "test@example.com"))
  system2("git", c("-C", shQuote(tmp), "config", "user.name", "Test User"))
  system2("git", c("-C", shQuote(tmp), "config", "commit.gpgsign", "false"))
  tmp
}

git_commit_all <- function(path) {
  system2("git", c("-C", shQuote(path), "add", "."))
  system2("git", c("-C", shQuote(path), "commit", "--quiet", "-m", "fixture"))
}

test_that("use_agentic_context() creates a deterministic base R package scaffold", {
  tmp <- withr::local_tempdir()
  writeLines(c("Package: example", "Version: 0.0.1"), file.path(tmp, "DESCRIPTION"))

  out <- use_agentic_context(tmp, profiles = c("base", "r-package"), quiet = TRUE)

  expect_s3_class(out, "agentic_context_result")
  expect_identical(out$profiles, c("base", "r-package"))
  expect_true(file.exists(file.path(tmp, "AGENTS.md")))
  expect_true(file.exists(file.path(tmp, "dev", "agentic-context.yml")))
  expect_true(file.exists(file.path(
    tmp, "dev", "workflows", "r-package-development.md"
  )))
  expect_false(dir.exists(file.path(tmp, "dev", "instructions")))
  expect_false(dir.exists(file.path(tmp, "dev", "sessions")))

  agents <- paste(readLines(file.path(tmp, "AGENTS.md")), collapse = "\n")
  expect_match(agents, paste0("`", basename(tmp), "`"), fixed = TRUE)
  expect_match(agents, "tests/testthat/", fixed = TRUE)

  repeated <- use_agentic_context(
    tmp, profiles = c("base", "r-package"), quiet = TRUE
  )
  expect_length(repeated$files_written, 0)
  expect_gt(length(repeated$files_skipped), 0)
})

test_that("use_agentic_context() never overwrites repository-owned content", {
  tmp <- withr::local_tempdir()
  writeLines("custom instructions", file.path(tmp, "AGENTS.md"))

  expect_error(
    use_agentic_context(tmp, profiles = "base", quiet = TRUE),
    "would overwrite repository-owned files"
  )
  expect_identical(readLines(file.path(tmp, "AGENTS.md")), "custom instructions")
  expect_false(dir.exists(file.path(tmp, "dev")))
})

test_that("detect_agentic_context_profiles() is advisory", {
  tmp <- withr::local_tempdir()
  writeLines(c("Package: example", "Version: 0.0.1"), file.path(tmp, "DESCRIPTION"))

  detected <- detect_agentic_context_profiles(tmp)

  expect_identical(detected$profile, c("base", "r-package"))
  expect_true(all(detected$detected))
  expect_identical(list.files(tmp), "DESCRIPTION")
})

test_that("validate_agentic_context() reports structural errors and local drift", {
  tmp <- withr::local_tempdir()
  use_agentic_context(tmp, profiles = "base", quiet = TRUE)

  valid <- validate_agentic_context(tmp)
  expect_s3_class(valid, "agentic_context_validation")
  expect_true(valid$valid)
  expect_length(valid$findings$level, 0)

  writeLines("repository-specific goals", file.path(tmp, "dev", "goals", "README.md"))
  drift <- validate_agentic_context(tmp)
  expect_true(drift$valid)
  expect_true(any(drift$findings$code == "repository_owned_change"))

  unlink(file.path(tmp, "dev", "architecture", "README.md"))
  invalid <- validate_agentic_context(tmp)
  expect_false(invalid$valid)
  expect_error(validate_agentic_context(tmp, strict = TRUE), "validation failed")
})

test_that("migration planning is read-only and classifies legacy artifacts", {
  tmp <- local_git_repository()
  dir.create(file.path(tmp, "dev", "instructions"), recursive = TRUE)
  writeLines("old instructions", file.path(tmp, "dev", "instructions", "legacy.md"))
  writeLines("old plan", file.path(tmp, "dev", "05_plan.md"))
  git_commit_all(tmp)
  before <- sort(list.files(tmp, recursive = TRUE, all.files = TRUE))

  plan <- plan_agentic_context_migration(tmp, profiles = "base")
  after <- sort(list.files(tmp, recursive = TRUE, all.files = TRUE))

  expect_s3_class(plan, "agentic_context_migration_plan")
  expect_identical(after, before)
  expect_true(any(
    plan$operations$action == "move" &
      plan$operations$source == "dev/05_plan.md"
  ))
  expect_true(any(
    plan$operations$action == "remove" &
      plan$operations$source == "dev/instructions/legacy.md"
  ))
  expect_false(any(plan$operations$status == "manual_review"))
})

test_that("migration planning preserves the Git index when only file timestamps changed", {
  # Exercise ordinary Git's optional cache writes regardless of the host default.
  withr::local_envvar(c(GIT_OPTIONAL_LOCKS = "1"))
  tmp <- local_git_repository(withr::local_tempdir())
  source <- file.path(tmp, "dev", "instructions", "legacy.md")
  dir.create(dirname(source), recursive = TRUE)
  writeLines("unchanged legacy context", source)
  git_commit_all(tmp)
  expect_true(Sys.setFileTime(source, Sys.time() + 120))
  index <- file.path(tmp, ".git", "index")
  before <- unname(tools::md5sum(c(source, index)))

  plan <- plan_agentic_context_migration(tmp, profiles = "base")

  expect_false(any(plan$operations$status == "manual_review"))
  expect_identical(unname(tools::md5sum(c(source, index))), before)
  # Positive control: an ordinary status call can refresh this same index.
  status <- system2("git", c("-C", shQuote(tmp), "status", "--porcelain"),
    stdout = TRUE, stderr = TRUE)
  expect_null(attr(status, "status"))
  expect_false(identical(unname(tools::md5sum(index)), before[2]))
  expect_identical(unname(tools::md5sum(source)), before[1])
})

test_that("approved migration creates, validates, then removes legacy files", {
  tmp <- local_git_repository()
  dir.create(file.path(tmp, "dev", "instructions"), recursive = TRUE)
  dir.create(file.path(tmp, "dev", "sessions"), recursive = TRUE)
  writeLines("old instructions", file.path(tmp, "dev", "instructions", "legacy.md"))
  writeLines("old transcript", file.path(tmp, "dev", "sessions", "session.md"))
  writeLines("old plan", file.path(tmp, "dev", "05_plan.md"))
  git_commit_all(tmp)

  plan <- plan_agentic_context_migration(tmp, profiles = "base")
  expect_error(
    apply_agentic_context_migration(plan),
    "requires `approved = TRUE`"
  )

  result <- apply_agentic_context_migration(
    plan, approved = TRUE, quiet = TRUE
  )

  expect_s3_class(result, "agentic_context_migration_result")
  expect_true(result$validation$valid)
  expect_true(file.exists(file.path(tmp, "AGENTS.md")))
  expect_identical(
    readLines(file.path(tmp, "dev", "goals", "project-plan.md")),
    "old plan"
  )
  expect_false(file.exists(file.path(tmp, "dev", "05_plan.md")))
  expect_false(dir.exists(file.path(tmp, "dev", "instructions")))
  expect_false(dir.exists(file.path(tmp, "dev", "sessions")))
  expect_true(file.exists(file.path(tmp, "dev", "governance", "migration-0.1.md")))
})

test_that("migration refuses untracked destructive sources", {
  tmp <- local_git_repository()
  dir.create(file.path(tmp, "dev", "sessions"), recursive = TRUE)
  writeLines("untracked transcript", file.path(tmp, "dev", "sessions", "session.md"))

  plan <- plan_agentic_context_migration(tmp, profiles = "base")
  expect_true(any(plan$operations$status == "manual_review"))
  expect_error(
    apply_agentic_context_migration(plan, approved = TRUE, quiet = TRUE),
    "manual-review"
  )
  expect_true(file.exists(file.path(tmp, "dev", "sessions", "session.md")))
})

test_that("migration refuses tracked sources modified before planning", {
  tmp <- local_git_repository(withr::local_tempdir())
  dir.create(file.path(tmp, "dev", "instructions"), recursive = TRUE)
  source <- file.path(tmp, "dev", "instructions", "legacy.md")
  writeLines("committed instructions", source)
  git_commit_all(tmp)
  writeLines("uncommitted domain knowledge", source)

  plan <- plan_agentic_context_migration(tmp, profiles = "base")
  operation <- plan$operations[plan$operations$source %in%
    "dev/instructions/legacy.md", , drop = FALSE]

  expect_identical(operation$status, "manual_review")
  expect_error(
    apply_agentic_context_migration(plan, approved = TRUE, quiet = TRUE),
    "manual-review"
  )
  expect_identical(readLines(source), "uncommitted domain knowledge")
  expect_false(file.exists(file.path(tmp, "AGENTS.md")))
})

test_that("migration rejects source changes after planning before writing", {
  tmp <- local_git_repository(withr::local_tempdir())
  dir.create(file.path(tmp, "dev", "instructions"), recursive = TRUE)
  source <- file.path(tmp, "dev", "instructions", "legacy.md")
  writeLines("reviewed instructions", source)
  git_commit_all(tmp)
  plan <- plan_agentic_context_migration(tmp, profiles = "base")
  expect_false(any(plan$operations$status == "manual_review"))
  writeLines("new knowledge after planning", source)

  expect_error(
    apply_agentic_context_migration(plan, approved = TRUE, quiet = TRUE),
    "source changed after planning"
  )
  expect_identical(readLines(source), "new knowledge after planning")
  expect_false(file.exists(file.path(tmp, "AGENTS.md")))
  expect_false(file.exists(file.path(tmp, "dev", "agentic-context.yml")))
})

test_that("migration rechecks source tracking at application preflight", {
  for (relative in c("dev/instructions/legacy.md", "dev/05_plan.md")) {
    tmp <- local_git_repository(withr::local_tempdir())
    source <- file.path(tmp, relative)
    dir.create(dirname(source), recursive = TRUE, showWarnings = FALSE)
    writeLines("reviewed source retained on disk", source)
    git_commit_all(tmp)
    plan <- plan_agentic_context_migration(tmp, profiles = "base")
    expect_false(any(plan$operations$status == "manual_review"))
    before_hash <- unname(tools::md5sum(source))

    status <- system2("git", c(
      "-C", shQuote(tmp), "rm", "--quiet", "--cached", "--", shQuote(relative)
    ))
    expect_identical(status, 0L)
    expect_identical(unname(tools::md5sum(source)), before_hash)

    expect_error(
      apply_agentic_context_migration(plan, approved = TRUE, quiet = TRUE),
      "no longer tracked"
    )
    expect_true(file.exists(source))
    expect_false(file.exists(file.path(tmp, "AGENTS.md")))
    expect_false(file.exists(file.path(tmp, "dev", "agentic-context.yml")))
  }
})

test_that("migration rejects index-only source changes after planning", {
  tmp <- local_git_repository(withr::local_tempdir())
  relative <- "dev/05_plan.md"
  source <- file.path(tmp, relative)
  dir.create(dirname(source), recursive = TRUE, showWarnings = FALSE)
  writeLines("reviewed source retained on disk", source)
  git_commit_all(tmp)
  plan <- plan_agentic_context_migration(tmp, profiles = "base")
  before_hash <- unname(tools::md5sum(source))

  status <- system2("git", c(
    "-C", shQuote(tmp), "update-index", "--chmod=+x", "--", shQuote(relative)
  ))
  expect_identical(status, 0L)
  expect_identical(unname(tools::md5sum(source)), before_hash)
  expect_error(
    apply_agentic_context_migration(plan, approved = TRUE, quiet = TRUE),
    "source has uncommitted changes"
  )
  expect_identical(readLines(source), "reviewed source retained on disk")
  expect_false(file.exists(file.path(tmp, "AGENTS.md")))
  expect_false(file.exists(file.path(tmp, "dev", "agentic-context.yml")))
})
