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

test_that("new scaffolds record immutable generation provenance and remain repeatable", {
  root <- update_fixture()
  m <- agentic_manifest_read(file.path(root,"dev/agentic-context.yml"))
  expect_identical(m$schema_version, 2L)
  expect_identical(m$generation_id, agentic_generation_load()$id)
  expect_identical(m$file_states[["AGENTS.md"]]$origin,"framework_seed")
  expect_true(validate_agentic_context(root)$valid)
  expect_length(use_agentic_context(root,quiet=TRUE)$files_written,0)
  p <- plan_agentic_context_update(root)
  expect_length(apply_agentic_context_update(p,approved=TRUE,quiet=TRUE)$files_written,0)
})

test_that("planning is read-only and application preserves unrelated dirty work", {
  root <- update_fixture(); generations <- update_generations()
  local_mocked_bindings(agentic_generation_load=update_catalog_loader(generations))
  writeLines("Unrelated current work",file.path(root,"ongoing.R"))
  before <- update_snapshot(root)
  plan <- plan_agentic_context_update(root)
  expect_identical(update_snapshot(root),before)
  expect_identical(plan_agentic_context_update(root)$plan_id,plan$plan_id)
  expect_true(all(c("unchanged_seed","new_seed") %in% plan$operations$classification))
  expect_match(plan$comparisons[["dev/workflows/README.md"]]$diff,"Reviewed new shared instruction",fixed=TRUE)
  expect_error(apply_agentic_context_update(plan),"approved")
  result <- apply_agentic_context_update(plan,approved=TRUE,quiet=TRUE)
  expect_identical(result$status,"current")
  expect_true("dev/workflows/new-guidance.md" %in% result$files_written)
  expect_identical(readLines(file.path(root,"ongoing.R")),"Unrelated current work")
  again <- plan_agentic_context_update(root)
  expect_length(apply_agentic_context_update(again,approved=TRUE,quiet=TRUE)$files_written,0)
})

test_that("customized instructions require exact reviewed resolutions", {
  root <- update_fixture(); generations <- update_generations()
  p <- "dev/workflows/README.md"
  writeLines(c(readLines(file.path(root,p)),"Local scientific boundary."),file.path(root,p))
  update_commit(root)
  local_mocked_bindings(agentic_generation_load=update_catalog_loader(generations))
  plan <- plan_agentic_context_update(root)
  expect_identical(plan$operations$classification[plan$operations$path==p],"both_changed")
  expect_match(plan$comparisons[[p]]$target_diff,"Local scientific boundary.",fixed=TRUE)
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"unresolved")
  resolutions <- stats::setNames(list(list(action="replace",reason="Both shared and local obligations reviewed.",
    content=c(readLines(file.path(root,p)),"Reviewed new shared instruction."))),p)
  reviewed <- plan_agentic_context_update(root,resolutions=resolutions)
  expect_identical(reviewed$operations$disposition[reviewed$operations$path==p],"local_variation")
  expect_true(apply_agentic_context_update(reviewed,approved=TRUE,quiet=TRUE)$validation$valid)
  m <- agentic_manifest_read(file.path(root,"dev/agentic-context.yml"))
  expect_identical(m$file_states[[p]]$baseline_generation,generations$new$id)
  expect_false(identical(agentic_sha256(charToRaw(agentic_text(agentic_read_bytes(file.path(root,p))))),m$file_states[[p]]$baseline_text_sha256))
  expect_length(apply_agentic_context_update(plan_agentic_context_update(root),approved=TRUE,quiet=TRUE)$files_written,0)
})

test_that("legacy unknown baselines remain unknown until explicit reconciliation", {
  root <- update_fixture(); generations <- update_generations(); p <- "dev/workflows/README.md"
  old_text <- readLines(file.path(root,p))
  update_write_legacy(root)
  writeLines(c(old_text,"Local decision."),file.path(root,p)); update_commit(root)
  local_mocked_bindings(agentic_generation_load=update_catalog_loader(generations))
  plan <- plan_agentic_context_update(root)
  expect_identical(plan$operations$baseline[plan$operations$path==p],"unassessed")
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"unresolved")
  known <- plan_agentic_context_update(root,baselines=stats::setNames(list(old_text),p))
  expect_identical(known$operations$classification[known$operations$path==p],"both_changed")
  expect_error(plan_agentic_context_update(root,baselines=stats::setNames(list("Invented baseline"),p)),"does not match")
  deferred <- plan_agentic_context_update(root,resolutions=stats::setNames(list(list(action="defer",reason="Await historical review.")),p))
  expect_identical(apply_agentic_context_update(deferred,approved=TRUE,quiet=TRUE)$status,"partial")
  expect_identical(readLines(file.path(root,p)),c(old_text,"Local decision."))
  expect_true("unresolved_scaffold_update" %in% validate_agentic_context(root)$findings$code)
  expect_length(apply_agentic_context_update(plan_agentic_context_update(root),approved=TRUE,quiet=TRUE)$files_written,0)
})

test_that("raw/index changes and tampered plans stop before mutation", {
  root <- update_fixture(); root2 <- update_fixture(); root3 <- update_fixture(); generations <- update_generations()
  local_mocked_bindings(agentic_generation_load=update_catalog_loader(generations))
  plan <- plan_agentic_context_update(root)
  altered <- plan; altered$comparisons[["dev/workflows/README.md"]]$candidate <- "Unexpected content"
  expect_error(apply_agentic_context_update(altered,approved=TRUE),"altered")
  writeLines("Later edit",file.path(root,"AGENTS.md")); before <- update_snapshot(root)
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"changed after planning")
  expect_identical(update_snapshot(root),before)
  index_plan <- plan_agentic_context_update(root2)
  system2("git",c("-C",shQuote(root2),"rm","--cached","--quiet","AGENTS.md"),stdout=FALSE)
  expect_error(apply_agentic_context_update(index_plan,approved=TRUE),"Git state changed")
  writeLines("Dirty shared owner",file.path(root3,"dev/workflows/README.md"))
  dirty <- plan_agentic_context_update(root3,resolutions=list("dev/workflows/README.md"=
    list(action="replace",reason="Reviewed replacement",content="# New owner")))
  expect_identical(dirty$operations$status[dirty$operations$path=="dev/workflows/README.md"],"manual_review")
})

test_that("unknown schema and unsafe paths produce no target writes", {
  root <- update_fixture(); manifest <- file.path(root,"dev/agentic-context.yml")
  m <- agentic_manifest_read(manifest); m$schema_version <- 99L
  writeLines(agentic_manifest_encode(m),manifest); before <- update_snapshot(root)
  plan <- plan_agentic_context_update(root)
  expect_match(plan$problems,"Unsupported manifest schema")
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"unresolved")
  expect_identical(update_snapshot(root),before)
  m$schema_version <- 1L; m$seeded_files[["dev/../../outside.md"]] <- strrep("a",32)
  writeLines(agentic_manifest_encode(m),manifest)
  expect_match(plan_agentic_context_update(root)$problems,"Unsafe scaffold path")
  expect_false(validate_agentic_context(root)$valid)
})

test_that("application rolls back its writes after an injected failure", {
  root <- update_fixture(); generations <- update_generations(); before <- update_snapshot(root)
  local_mocked_bindings(agentic_generation_load=update_catalog_loader(generations))
  plan <- plan_agentic_context_update(root)
  count <- 0L
  local_mocked_bindings(agentic_update_write=function(path,bytes) {
    count <<- count+1L
    if (count==2L) stop("Injected installation failure")
    agentic_update_atomic(path,bytes)
  })
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"writes were restored")
  expect_identical(update_snapshot(root),before)
})

test_that("later edits survive recovery and partial state is reported", {
  root <- update_fixture(); generations <- update_generations()
  local_mocked_bindings(agentic_generation_load=update_catalog_loader(generations))
  plan <- plan_agentic_context_update(root)
  count <- 0L; first <- NULL
  local_mocked_bindings(agentic_update_write=function(path,bytes) {
    count <<- count+1L
    if (count==1L) { first <<- path; return(agentic_update_atomic(path,bytes)) }
    writeLines("Concurrent edit preserved",first)
    stop("Injected later failure")
  })
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"Partial recovery")
  expect_identical(readLines(first),"Concurrent edit preserved")
})

test_that("local-only rules are preserved and new-path collisions are never relabeled as seed authorship", {
  root <- update_fixture(); generations <- update_generations()
  writeLines(c(readLines(file.path(root,"AGENTS.md")),"Local authority remains decisive."),file.path(root,"AGENTS.md"))
  collision <- "dev/workflows/new-guidance.md"
  writeLines("Existing local procedure",file.path(root,collision)); update_commit(root)
  local_mocked_bindings(agentic_generation_load=update_catalog_loader(generations))
  p <- plan_agentic_context_update(root)
  expect_identical(p$operations$classification[p$operations$path=="AGENTS.md"],"local_only")
  expect_identical(p$operations$origin[p$operations$path==collision],"unrecorded_local")
  expect_identical(p$operations$classification[p$operations$path==collision],"new_path_collision")
  resolved <- plan_agentic_context_update(root,resolutions=stats::setNames(list(list(action="retain",reason="Local procedure deliberately replaces this generic example.")),collision))
  apply_agentic_context_update(resolved,approved=TRUE,quiet=TRUE)
  expect_match(paste(readLines(file.path(root,"AGENTS.md")),collapse="\n"),"Local authority remains decisive.",fixed=TRUE)
  m <- agentic_manifest_read(file.path(root,"dev/agentic-context.yml"))
  expect_identical(m$file_states[[collision]]$origin,"local_with_framework_baseline")
  expect_identical(readLines(file.path(root,collision)),"Existing local procedure")
})

test_that("missing and retired owners require deliberate deferral and retain their bytes", {
  root <- update_fixture(); generations <- update_generations()
  missing <- "dev/workflows/complete-development-task.md"
  retired <- "dev/schemas/checkpoint.md"
  unlink(file.path(root,missing)); original <- agentic_read_bytes(file.path(root,retired)); update_commit(root)
  generations$new$payload$files[[paste0("base/",retired)]] <- NULL
  generations$new$id <- agentic_generation_id(generations$new$payload)
  local_mocked_bindings(agentic_generation_load=update_catalog_loader(generations))
  p <- plan_agentic_context_update(root)
  expect_identical(p$operations$classification[p$operations$path==missing],"missing_owner")
  expect_identical(p$operations$classification[p$operations$path==retired],"retired_upstream")
  expect_error(apply_agentic_context_update(p,approved=TRUE),"unresolved")
  resolutions <- stats::setNames(lapply(c(missing,retired),function(p) list(action="defer",reason="Preserve this explicit pending migration.")),c(missing,retired))
  result <- apply_agentic_context_update(plan_agentic_context_update(root,resolutions=resolutions),approved=TRUE,quiet=TRUE)
  expect_identical(result$status,"partial")
  expect_false(file.exists(file.path(root,missing)))
  expect_identical(agentic_read_bytes(file.path(root,retired)),original)
})

test_that("legacy line endings and saved plans work without an agent runtime", {
  root <- update_fixture(); generations <- update_generations()
  update_write_legacy(root)
  p <- file.path(root,"dev/workflows/README.md")
  writeBin(charToRaw(agentic_text(agentic_read_bytes(p))),p)
  update_commit(root)
  local_mocked_bindings(agentic_generation_load=update_catalog_loader(generations))
  withr::local_envvar(c(OPENAI_API_KEY=NA, ANTHROPIC_API_KEY=NA, CODEX_HOME=tempfile()))
  plan <- plan_agentic_context_update(root)
  expect_identical(plan$operations$classification[plan$operations$path=="dev/workflows/README.md"],"unchanged_seed")
  saved <- tempfile(); saveRDS(plan,saved)
  expect_identical(readRDS(saved)$plan_id,plan$plan_id)
  expect_identical(apply_agentic_context_update(readRDS(saved),approved=TRUE,quiet=TRUE)$status,"current")
})

test_that("post-install validation failure restores both owners and provenance", {
  root <- update_fixture(); generations <- update_generations(); before <- update_snapshot(root)
  local_mocked_bindings(agentic_generation_load=update_catalog_loader(generations))
  plan <- plan_agentic_context_update(root); validate <- agentic_update_validate
  local_mocked_bindings(agentic_update_validate=function(path) {
    if (identical(path,normalizePath(root,winslash="/"))) stop("Injected validation failure")
    validate(path)
  })
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"writes were restored")
  expect_identical(update_snapshot(root),before)
})

test_that("unsupported standards and missing Git remain inspectable", {
  root <- update_fixture()
  m <- agentic_manifest_read(file.path(root,"dev/agentic-context.yml")); m$standard_version <- "99.0"
  writeLines(agentic_manifest_encode(m),file.path(root,"dev/agentic-context.yml"))
  expect_match(plan_agentic_context_update(root)$problems,"structural migration")
  plain <- tempfile(); dir.create(plain); use_agentic_context(plain,profiles="base",quiet=TRUE)
  plan <- plan_agentic_context_update(plain)
  expect_true(nrow(plan$operations)>0L)
  expect_match(plan$problems,"requires a Git repository")
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"unresolved")
})

test_that("catalog identities include frozen rendering rules and reject altered payloads", {
  g <- agentic_generation_load()
  changed <- g$payload; changed$rendering$r_package_route <- "A changed profile route"
  expect_false(identical(agentic_generation_id(changed),g$id))
  expected <- agentic_generation_files(g,c("base","r-package"),"example")
  local_mocked_bindings(render_agentic_template=function(...) stop("Current renderer must not reinterpret historical rules"))
  expect_identical(agentic_generation_files(g,c("base","r-package"),"example"),expected)
  folder <- withr::local_tempdir(); dir.create(file.path(folder,"seeds")); dir.create(file.path(folder,"agentic-context"))
  writeLines(g$id,file.path(folder,"agentic-context/current-generation"))
  jsonlite::write_json(changed,file.path(folder,"seeds",paste0(sub("^sha256-","",g$id),".json")),auto_unbox=TRUE)
  local_mocked_bindings(agentic_catalog_root=function() file.path(folder,"agentic-context"))
  expect_error(agentic_generation_load(),"altered generation")
})

test_that("invalid candidate structure is rejected before owner mutation", {
  root <- update_fixture(); before <- update_snapshot(root)
  p <- plan_agentic_context_update(root,resolutions=list("AGENTS.md"=
    list(action="replace",reason="Exercise rejected candidate structure",content="# Missing routes")))
  expect_error(apply_agentic_context_update(p,approved=TRUE),"structural validation")
  expect_identical(update_snapshot(root),before)
})

test_that("new-path deferrals stay visible and require review for a later generation", {
  root <- update_fixture(); generations <- update_generations(); p <- "dev/workflows/new-guidance.md"
  loader <- update_catalog_loader(generations)
  local_mocked_bindings(agentic_generation_load=function(id=NULL) loader(id))
  plan <- plan_agentic_context_update(root,resolutions=stats::setNames(list(
    list(action="defer",reason="Expert review of this new workflow is pending.")),p))
  apply_agentic_context_update(plan,approved=TRUE,quiet=TRUE)
  findings <- validate_agentic_context(root)$findings
  expect_true(any(findings$code=="unresolved_scaffold_update" & findings$path==p))
  expect_false(file.exists(file.path(root,p)))
  later <- generations
  later$new$payload$files[["base/dev/workflows/README.md"]] <- "# A later generation\n"
  later$new$id <- agentic_generation_id(later$new$payload)
  original_loader <- loader
  loader <- function(id=NULL) {
    if (is.null(id) || identical(id,later$new$id)) later$new else original_loader(id)
  }
  plan2 <- plan_agentic_context_update(root)
  expect_identical(plan2$operations$classification[plan2$operations$path==p],"prior_deferral")
  expect_error(apply_agentic_context_update(plan2,approved=TRUE),"unresolved")
})
