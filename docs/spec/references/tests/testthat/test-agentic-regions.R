region_pair <- function(id = "base.test", body = "Shared requirement.\n", kind = "framework") {
  paste0('<!-- reproducibleai:region:start id="', id, '" kind="', kind, '" -->\n', body,
    '<!-- reproducibleai:region:end id="', id, '" -->\n')
}

region_fixture <- function(eol = "\n", bom = FALSE, final_newline = TRUE) {
  root <- update_fixture(); legacy <- agentic_generation_load()
  path <- file.path(root,"AGENTS.md")
  writeBin(charToRaw(gsub("\n",eol,agentic_text(agentic_read_bytes(path)),fixed=TRUE)),path)
  update_commit(root)
  current <- legacy; current$payload$schema_version <- 2L
  current$payload$region_contract_version <- 1L
  current$payload$files[["base/AGENTS.md"]] <- paste0(current$payload$files[["base/AGENTS.md"]],
    "\n", region_pair())
  current$payload$regions <- list("base/AGENTS.md" = list("base.test" = "framework"))
  current$id <- agentic_generation_id(current$payload)
  future <- current
  future$payload$files[["base/AGENTS.md"]] <- sub("Shared requirement.","Changed upstream requirement.",
    future$payload$files[["base/AGENTS.md"]],fixed=TRUE)
  future$id <- agentic_generation_id(future$payload)
  content <- paste0(agentic_text(agentic_read_bytes(file.path(root,"AGENTS.md"))),
    "\nLocal purpose stays authoritative.\n",region_pair(),
    region_pair("project.compatibility","Preserve local units and field names.\n","project"),
    "Local tail remains unchanged.",if(final_newline) "\n" else "")
  if (bom) content <- paste0("\ufeff",content)
  content <- gsub("\n",eol,content,fixed=TRUE)
  loader <- function(id=NULL) {
    if(is.null(id)) return(legacy)
    for(g in list(legacy,current,future)) if(identical(g$id,id)) return(g)
    stop("Generation unavailable")
  }
  list(root=root,legacy=legacy,current=current,future=future,content=content,loader=loader)
}

region_enroll <- function(f) {
  plan <- plan_agentic_context_update(f$root,target=f$current$id,resolutions=list("AGENTS.md"=
    list(action="replace",reason="Reviewed preservation of framework and local requirements.",
      content=f$content,adopt_regions=TRUE)))
  apply_agentic_context_update(plan,approved=TRUE,quiet=TRUE)
  update_commit(f$root)
  invisible(plan)
}

test_that("MR-03 boundary parsing preserves offsets, literal fences, empty and adjacent bodies", {
  literal <- paste0("````markdown\n```\n",region_pair("base.example"),"```\n````\n",
    "~~~markdown\n",region_pair("base.tilde"),"~~~\n")
  bytes <- charToRaw(paste0("\ufeffLocal intro.\n",literal,region_pair(),region_pair("base.empty",""),
    region_pair("project.local","Local body.\n","project"),"tail"))
  p <- agentic_region_parse(bytes)
  expect_identical(names(p$regions),c("base.test","base.empty","project.local"))
  expect_identical(p$regions[["base.empty"]]$body,raw())
  before <- agentic_region_protected(bytes,p)
  changed <- agentic_region_splice(bytes,p,list("base.test"=charToRaw("Replacement body.\n")))
  expect_identical(agentic_region_protected(changed,agentic_region_parse(changed)),before)
  expect_true(endsWith(rawToChar(changed),"tail"))
  expect_identical(changed[1:3],charToRaw(enc2utf8("\ufeff")))
  expect_identical(agentic_region_parse(raw())$regions,list())
})

test_that("MR-03/07 malformed and ambiguous boundaries fail conservatively", {
  examples <- list(
    duplicate=paste0(region_pair(),region_pair()),
    missing=sub('<!-- reproducibleai:region:end id="base.test" -->\n','',region_pair(),fixed=TRUE),
    mismatch=sub('end id="base.test"','end id="base.other"',region_pair(),fixed=TRUE),
    nested=paste0(sub('<!-- reproducibleai:region:end id="base.test" -->\n','',region_pair(),fixed=TRUE),region_pair("base.inner")),
    indented=paste0("  ",region_pair()),
    inline=paste0("Text ",region_pair()),
    quoted=paste0("> ",region_pair()),
    unknown=sub("region:start","region:future",region_pair(),fixed=TRUE),
    extra=sub('kind="framework"','kind="framework" extra="x"',region_pair(),fixed=TRUE),
    kind=sub('kind="framework"','kind="unknown"',region_pair(),fixed=TRUE),
    html=paste0("<div>\n",region_pair(),"</div>\n"),
    comment=paste0("<!-- literal\n",region_pair(),"-->\n"),
    front=paste0("---\n",region_pair(),"---\n"),
    fence=paste0("```\n",region_pair()),
    mixed=sub("Shared requirement.\n","Shared requirement.\r\n",region_pair(),fixed=TRUE))
  for (name in names(examples)) expect_error(agentic_region_parse(charToRaw(examples[[name]])),info=name)
  expect_error(agentic_region_parse(as.raw(c(255L,10L))),"UTF-8")
  expect_error(agentic_region_parse(as.raw(c(0L,10L))),"binary")
  expect_error(agentic_region_parse(charToRaw("text\rtext")),"bare CR")
})

test_that("MR-02 enrollment is explicit, read-only, typed, and keeps unknown history honest", {
  f <- region_fixture(); local_mocked_bindings(agentic_generation_load=f$loader)
  before <- update_snapshot(f$root)
  unreviewed <- plan_agentic_context_update(f$root,target=f$current$id)
  expect_identical(unreviewed$operations$action[unreviewed$operations$path=="AGENTS.md"],"manual_review")
  expect_error(apply_agentic_context_update(unreviewed,approved=TRUE),"unresolved")
  expect_identical(update_snapshot(f$root),before)
  plan <- region_enroll(f)
  expect_identical(plan$schema_version,2L)
  m <- agentic_manifest_read(file.path(f$root,"dev/agentic-context.yml"))
  expect_identical(m$schema_version,3L)
  expect_identical(m$file_states[["AGENTS.md"]]$regions[["base.test"]]$comparison_evidence,
    "reviewed_enrollment_no_historical_region_comparison")
  expect_null(m$file_states[["AGENTS.md"]]$regions[["project.compatibility"]]$baseline_generation)
  expect_true(validate_agentic_context(f$root,strict=TRUE)$valid)
  again <- plan_agentic_context_update(f$root,target=f$current$id)
  expect_length(apply_agentic_context_update(again,approved=TRUE,quiet=TRUE)$files_written,0L)
  expect_identical(plan_agentic_context_update(f$root,target=f$current$id)$plan_id,again$plan_id)
  # A caller selecting an unmarked generation receives structural review, never downgrade writes.
  expect_error(apply_agentic_context_update(plan_agentic_context_update(f$root),approved=TRUE),"unresolved")
})

test_that("MR-04/05 only framework bodies change, including CRLF/BOM and no final newline", {
  f <- region_fixture(eol="\r\n",bom=TRUE); local_mocked_bindings(agentic_generation_load=f$loader)
  region_enroll(f)
  # A committed local tail without a newline must not be normalized by a body update.
  p <- file.path(f$root,"AGENTS.md"); bytes <- agentic_read_bytes(p)
  bytes <- bytes[-c(length(bytes)-1L,length(bytes))]; writeBin(bytes,p); update_commit(f$root)
  protected <- agentic_region_protected(bytes,agentic_region_parse(bytes))
  writeLines("Unrelated work",file.path(f$root,"ongoing.R"))
  before <- update_snapshot(f$root)
  plan <- plan_agentic_context_update(f$root,target=f$future$id)
  expect_identical(update_snapshot(f$root),before)
  expect_identical(plan$regions[["AGENTS.md"]]$comparisons[["base.test"]]$classification,"unchanged_seed")
  expect_match(plan$comparisons[["AGENTS.md"]]$diff,"Changed upstream requirement",fixed=TRUE)
  result <- apply_agentic_context_update(plan,approved=TRUE,quiet=TRUE)
  expect_setequal(result$files_written,c("AGENTS.md","dev/agentic-context.yml"))
  after <- agentic_read_bytes(p)
  expect_identical(agentic_region_protected(after,agentic_region_parse(after)),protected)
  expect_identical(after[1:3],charToRaw(enc2utf8("\ufeff")))
  expect_false(endsWith(rawToChar(after),"\n"))
  expect_identical(readLines(file.path(f$root,"ongoing.R")),"Unrelated work")
  expect_length(apply_agentic_context_update(plan_agentic_context_update(f$root,target=f$future$id),approved=TRUE,quiet=TRUE)$files_written,0L)
})

test_that("MR-05/06 local variations and two-sided changes need honest dispositions", {
  f <- region_fixture(); local_mocked_bindings(agentic_generation_load=f$loader); region_enroll(f)
  p <- file.path(f$root,"AGENTS.md")
  writeBin(charToRaw(sub("Shared requirement.","Reviewed local requirement.",rawToChar(agentic_read_bytes(p)),fixed=TRUE)),p)
  update_commit(f$root)
  local <- plan_agentic_context_update(f$root,target=f$current$id)
  expect_identical(local$regions[["AGENTS.md"]]$comparisons[["base.test"]]$classification,"local_only")
  expect_false("AGENTS.md" %in% apply_agentic_context_update(local,approved=TRUE,quiet=TRUE)$files_written)
  update_commit(f$root)
  both <- plan_agentic_context_update(f$root,target=f$future$id)
  expect_identical(both$regions[["AGENTS.md"]]$comparisons[["base.test"]]$classification,"both_changed")
  expect_error(apply_agentic_context_update(both,approved=TRUE),"unresolved")
  decision <- list("AGENTS.md"=list("base.test"=list(action="replace",reason="Reconcile both accepted obligations.",
    content="Reviewed local and upstream requirements.")))
  reviewed <- plan_agentic_context_update(f$root,target=f$future$id,region_resolutions=decision)
  apply_agentic_context_update(reviewed,approved=TRUE,quiet=TRUE)
  m <- agentic_manifest_read(file.path(f$root,"dev/agentic-context.yml"))
  r <- m$file_states[["AGENTS.md"]]$regions[["base.test"]]
  expect_identical(r$disposition,"local_variation")
  expect_identical(r$baseline_generation,f$future$id)
  expect_false(identical(r$baseline_text_sha256,agentic_sha256(charToRaw("Reviewed local and upstream requirements.\n"))))
  expect_length(apply_agentic_context_update(plan_agentic_context_update(f$root,target=f$future$id),approved=TRUE,quiet=TRUE)$files_written,0L)
})

test_that("MR-05/09 unknown region history and deferrals remain visible across generations", {
  f <- region_fixture(); local_mocked_bindings(agentic_generation_load=f$loader); region_enroll(f)
  p <- file.path(f$root,"AGENTS.md"); writeBin(charToRaw(sub("Shared requirement.","Local edit.",rawToChar(agentic_read_bytes(p)),fixed=TRUE)),p)
  mp <- file.path(f$root,"dev/agentic-context.yml"); m <- agentic_manifest_read(mp)
  m$file_states[["AGENTS.md"]]$regions[["base.test"]]$baseline_generation <- paste0("sha256-",strrep("a",64))
  writeLines(agentic_manifest_encode(m),mp); update_commit(f$root)
  unknown <- plan_agentic_context_update(f$root,target=f$future$id)
  expect_identical(unknown$regions[["AGENTS.md"]]$comparisons[["base.test"]]$baseline,"unassessed")
  expect_error(apply_agentic_context_update(unknown,approved=TRUE),"unresolved")
  decision <- list("AGENTS.md"=list("base.test"=list(action="defer",reason="Await expert reconciliation.")))
  deferred <- plan_agentic_context_update(f$root,target=f$future$id,region_resolutions=decision)
  expect_identical(apply_agentic_context_update(deferred,approved=TRUE,quiet=TRUE)$status,"partial")
  expect_true(validate_agentic_context(f$root)$valid)
  expect_length(apply_agentic_context_update(plan_agentic_context_update(f$root,target=f$future$id),approved=TRUE,quiet=TRUE)$files_written,0L)
  changed_target <- plan_agentic_context_update(f$root,target=f$current$id)
  expect_identical(changed_target$regions[["AGENTS.md"]]$comparisons[["base.test"]]$classification,"prior_deferral")
  expect_error(apply_agentic_context_update(changed_target,approved=TRUE),"unresolved")
})

test_that("MR-07/08 registered boundary damage and dirty protected edits block writes", {
  f <- region_fixture(); local_mocked_bindings(agentic_generation_load=f$loader); region_enroll(f)
  p <- file.path(f$root,"AGENTS.md"); original <- agentic_read_bytes(p)
  writeBin(c(original,charToRaw("New local work.\n")),p)
  dirty <- plan_agentic_context_update(f$root,target=f$future$id)
  expect_identical(dirty$operations$status[dirty$operations$path=="AGENTS.md"],"manual_review")
  expect_error(apply_agentic_context_update(dirty,approved=TRUE),"unresolved")
  writeBin(charToRaw(sub('end id="base.test"','end id="base.missing"',rawToChar(original),fixed=TRUE)),p); update_commit(f$root)
  before <- update_snapshot(f$root)
  bad <- plan_agentic_context_update(f$root,target=f$future$id)
  expect_error(apply_agentic_context_update(bad,approved=TRUE),"unresolved")
  expect_identical(update_snapshot(f$root),before)
  expect_false(validate_agentic_context(f$root)$valid)
  expect_error(plan_agentic_context_update(f$root,target=f$future$id,
    resolutions=list("AGENTS.md"=list(action="retain",reason="Keep local text")),
    region_resolutions=list("AGENTS.md"=list("base.test"=list(action="retain",reason="Keep body")))),"overlap")
})

test_that("MR-08 stale plans, index-only changes, and injected failures preserve work", {
  f <- region_fixture(); local_mocked_bindings(agentic_generation_load=f$loader); region_enroll(f)
  plan <- plan_agentic_context_update(f$root,target=f$future$id)
  altered <- plan; altered$regions[["AGENTS.md"]]$protected_sha256[1] <- "tampered"
  expect_error(apply_agentic_context_update(altered,approved=TRUE),"altered")
  path <- file.path(f$root,"AGENTS.md"); original <- agentic_read_bytes(path)
  writeBin(c(original,charToRaw("Later local change.\n")),path)
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"changed after planning")
  writeBin(original,path)
  before <- update_snapshot(f$root); calls <- 0L
  local_mocked_bindings(agentic_update_write=function(path,bytes) {
    calls <<- calls+1L
    if(calls==2L) stop("Injected provenance write failure")
    agentic_update_atomic(path,bytes)
  })
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"writes were restored")
  expect_identical(update_snapshot(f$root),before)
  calls <- 0L; first <- NULL
  local_mocked_bindings(agentic_update_write=function(path,bytes) {
    calls <<- calls+1L
    if(calls==1L) { first <<- path; return(agentic_update_atomic(path,bytes)) }
    writeLines("Concurrent protected change",first); stop("Injected failure after concurrent edit")
  })
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"Partial recovery")
  expect_identical(readLines(path),"Concurrent protected change")
})

test_that("MR-03 catalog declarations and manifest registrations are checked across files", {
  f <- region_fixture(); payload <- f$current$payload
  expect_silent(agentic_region_catalog_validate(payload))
  payload$regions[["base/AGENTS.md"]][["base.test"]] <- "project"
  expect_error(agentic_region_catalog_validate(payload),"declarations")
  payload <- f$current$payload
  payload$files[["base/dev/workflows/README.md"]] <- region_pair()
  payload$regions[["base/dev/workflows/README.md"]] <- list("base.test"="framework")
  expect_error(agentic_region_catalog_validate(payload),"Duplicate")
  local_mocked_bindings(agentic_generation_load=f$loader); region_enroll(f)
  p <- file.path(f$root,"dev/agentic-context.yml"); m <- agentic_manifest_read(p)
  state <- m$file_states[["AGENTS.md"]]
  original_workflow_state <- m$file_states[["dev/workflows/README.md"]]
  m$file_states[["dev/workflows/README.md"]] <- state
  for(id in names(m$file_states[["dev/workflows/README.md"]]$regions))
    m$file_states[["dev/workflows/README.md"]]$regions[[id]]$path <- "dev/workflows/README.md"
  writeLines(agentic_manifest_encode(m),p)
  expect_error(agentic_manifest_read(p),"Duplicate")
  m$file_states[["dev/workflows/README.md"]] <- original_workflow_state; m$schema_version <- 2L
  writeLines(agentic_manifest_encode(m),p)
  expect_error(agentic_manifest_read(p),"schema 3")
})

test_that("MR-07 region structural changes and protected-region resolutions never fall back", {
  f <- region_fixture(); loader <- f$loader
  local_mocked_bindings(agentic_generation_load=function(id=NULL) loader(id))
  region_enroll(f); before <- update_snapshot(f$root)
  cases <- list(
    added=paste0(f$current$payload$files[["base/AGENTS.md"]],region_pair("base.added")),
    removed=sub(region_pair(),"",f$current$payload$files[["base/AGENTS.md"]],fixed=TRUE),
    renamed=gsub("base.test","base.renamed",f$current$payload$files[["base/AGENTS.md"]],fixed=TRUE))
  base_loader <- loader
  for(content in cases) {
    g <- f$current; g$payload$files[["base/AGENTS.md"]] <- content
    g$payload$regions[["base/AGENTS.md"]] <- lapply(agentic_region_parse(charToRaw(content))$regions,`[[`,"kind")
    g$id <- agentic_generation_id(g$payload)
    loader <- function(id=NULL) if(identical(id,g$id)) g else base_loader(id)
    p <- plan_agentic_context_update(f$root,target=g$id)
    expect_identical(p$operations$action[p$operations$path=="AGENTS.md"],"manual_review")
    expect_error(apply_agentic_context_update(p,approved=TRUE),"unresolved")
    expect_identical(update_snapshot(f$root),before)
  }
  loader <- base_loader
  expect_error(plan_agentic_context_update(f$root,target=f$future$id,
    region_resolutions=list("AGENTS.md"=list("project.compatibility"=list(action="replace",reason="Not permitted",content="Wrong units")))),
    "framework IDs")
  expect_error(plan_agentic_context_update(f$root,target=f$future$id,
    region_resolutions=list("AGENTS.md"=list("base.test"=list(action="replace",reason="Rejected nested marker",content=region_pair("base.nested"))))),
    "Nested")
})

test_that("MR-08 index-only changes and staged validation errors stop before owner writes", {
  f <- region_fixture(); local_mocked_bindings(agentic_generation_load=f$loader); region_enroll(f)
  plan <- plan_agentic_context_update(f$root,target=f$future$id)
  system2("git",c("-C",shQuote(f$root),"rm","--cached","--quiet","AGENTS.md"),stdout=FALSE)
  before <- update_snapshot(f$root)
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"Git state changed")
  expect_identical(update_snapshot(f$root),before)
  update_commit(f$root)
  validation <- agentic_update_validate
  local_mocked_bindings(agentic_update_validate=function(path) {
    if(!identical(path,normalizePath(f$root,winslash="/"))) stop("Injected staged validation refusal")
    validation(path)
  })
  plan <- plan_agentic_context_update(f$root,target=f$future$id)
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"staged validation refusal")
  expect_identical(update_snapshot(f$root),before)
})

test_that("MR-08 post-install validation restores region bodies and provenance", {
  f <- region_fixture(); local_mocked_bindings(agentic_generation_load=f$loader); region_enroll(f)
  before <- update_snapshot(f$root); plan <- plan_agentic_context_update(f$root,target=f$future$id)
  validation <- agentic_update_validate
  local_mocked_bindings(agentic_update_validate=function(path) {
    if(identical(path,normalizePath(f$root,winslash="/"))) stop("Injected installed region validation failure")
    validation(path)
  })
  expect_error(apply_agentic_context_update(plan,approved=TRUE),"writes were restored")
  expect_identical(update_snapshot(f$root),before)
})

test_that("MR-01/03 versioned installed assets include boundaries and keep the default generation", {
  f <- region_fixture(); g <- f$current
  folder <- withr::local_tempdir(); dir.create(file.path(folder,"seeds")); dir.create(file.path(folder,"agentic-context"))
  catalog <- file.path(folder,"seeds",paste0(sub("^sha256-","",g$id),".json"))
  jsonlite::write_json(g$payload,catalog,auto_unbox=TRUE)
  local_mocked_bindings(agentic_catalog_root=function() file.path(folder,"agentic-context"))
  expect_identical(agentic_generation_load(g$id)$id,g$id)
  corrupt <- g$payload; corrupt$region_contract_version <- 99L
  id <- agentic_generation_id(corrupt)
  jsonlite::write_json(corrupt,file.path(folder,"seeds",paste0(sub("^sha256-","",id),".json")),auto_unbox=TRUE)
  expect_error(agentic_generation_load(id),"region catalog")
  corrupt <- g$payload; corrupt$files[["base/AGENTS.md"]] <- paste0(corrupt$files[["base/AGENTS.md"]],"Changed metadata-free text")
  jsonlite::write_json(corrupt,catalog,auto_unbox=TRUE)
  expect_error(agentic_generation_load(g$id),"altered")
  expect_false(agentic_supported_version("3",c(1L,2L,3L)))
  expect_false(agentic_supported_version(NULL,c(1L,2L,3L)))
  expect_false(agentic_supported_version(3,c(1L,2L,3L)))
})

test_that("MR-04 UTF-8 and empty replacements preserve protected bytes without AI services", {
  f <- region_fixture(); local_mocked_bindings(agentic_generation_load=f$loader); region_enroll(f)
  withr::local_envvar(c(OPENAI_API_KEY=NA,ANTHROPIC_API_KEY=NA,CODEX_HOME=tempfile()))
  path <- file.path(f$root,"AGENTS.md"); original <- agentic_read_bytes(path)
  protected <- agentic_region_protected(original,agentic_region_parse(original))
  decisions <- list("AGENTS.md"=list("base.test"=list(action="replace",reason="Reviewed accented scientific terminology.",
    content="Review caf\u00e9 measurements and \u03b1 coefficients.")))
  plan <- plan_agentic_context_update(f$root,target=f$future$id,region_resolutions=decisions)
  saved <- tempfile(); saveRDS(plan,saved)
  apply_agentic_context_update(readRDS(saved),approved=TRUE,quiet=TRUE)
  body <- agentic_region_parse(agentic_read_bytes(path))$regions[["base.test"]]$body
  expect_identical(charToRaw(agentic_text(body)),charToRaw(enc2utf8("Review caf\u00e9 measurements and \u03b1 coefficients.\n")))
  expect_identical(agentic_region_protected(agentic_read_bytes(path),agentic_region_parse(agentic_read_bytes(path))),protected)
  update_commit(f$root)
  decisions[["AGENTS.md"]][["base.test"]]$content <- ""
  plan <- plan_agentic_context_update(f$root,target=f$future$id,region_resolutions=decisions)
  apply_agentic_context_update(plan,approved=TRUE,quiet=TRUE)
  expect_identical(agentic_region_parse(agentic_read_bytes(path))$regions[["base.test"]]$body,raw())
  expect_identical(agentic_region_protected(agentic_read_bytes(path),agentic_region_parse(agentic_read_bytes(path))),protected)
})

test_that("MR-02 fenced examples in unenrolled files remain ordinary file-level text", {
  f <- region_fixture(); path <- file.path(f$root,"AGENTS.md")
  original <- agentic_read_bytes(path)
  eol <- if(grepl("\r\n",rawToChar(original),fixed=TRUE)) "\r\n" else "\n"
  example <- gsub("\n",eol,paste0("\n```markdown\n",region_pair(),"```\n"),fixed=TRUE)
  writeBin(c(original,charToRaw(example)),path)
  update_commit(f$root)
  plan <- plan_agentic_context_update(f$root)
  expect_null(plan$regions)
  expect_identical(plan$operations$action[plan$operations$path=="AGENTS.md"],"preserve")
})
