update_fixture <- function() {
  root <- tempfile("scaffold-fixture-"); dir.create(root)
  run <- function(args) system2("git", c("-C", shQuote(root), args), stdout = FALSE, stderr = FALSE)
  run(c("init", "--quiet")); run(c("config", "user.name", "Fixture"))
  run(c("config", "user.email", "fixture@example.com")); run(c("config", "commit.gpgsign", "false"))
  use_agentic_context(root, quiet = TRUE)
  update_commit(root)
  root
}
update_commit <- function(root) {
  system2("git", c("-C", shQuote(root), "add", "."), stdout = FALSE, stderr = FALSE)
  system2("git", c("-C", shQuote(root), "commit", "--quiet", "-m", "fixture"), stdout = FALSE, stderr = FALSE)
}
update_generations <- function() {
  old <- agentic_generation_load()
  payload <- old$payload
  p <- "base/dev/workflows/README.md"
  payload$files[[p]] <- paste0(payload$files[[p]], "\nReviewed new shared instruction.\n")
  payload$files[["base/dev/workflows/new-guidance.md"]] <- "# New guidance\n\nReview the specification first.\n"
  list(old = old, new = list(id = agentic_generation_id(payload), payload = payload))
}
update_catalog_loader <- function(generations) {
  force(generations)
  function(id = NULL) {
    if (is.null(id) || identical(id, generations$new$id)) return(generations$new)
    if (identical(id, generations$old$id)) return(generations$old)
    stop("Generation unavailable")
  }
}
update_snapshot <- function(root) {
  files <- list.files(root, recursive = TRUE, all.files = TRUE)
  files <- files[!startsWith(files, ".git/") & !dir.exists(file.path(root, files))]
  stats::setNames(vapply(files, function(p) agentic_sha256(agentic_read_bytes(file.path(root,p))), character(1)), files)
}
update_write_legacy <- function(root) {
  path <- file.path(root, "dev/agentic-context.yml")
  m <- agentic_manifest_read(path)
  m <- m[c("standard_version", "installed_by", "package_version", "hash_algorithm", "profiles", "seeded_files")]
  m <- c(list(schema_version = 1L), m)
  writeLines(agentic_manifest_encode(m), path, useBytes = TRUE)
}

