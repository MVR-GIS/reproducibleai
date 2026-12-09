test_that("SBP-09 setup opts in explicitly and preserves both existing presentation versions", {
  root <- spec_book_fixture();use_spec_book(root,quiet=TRUE)
  expect_identical(spec_book_config(root)$schema_version,1L)
  before <- book_presentation_snapshot(root)
  expect_error(use_spec_book(root,presentation=2L),"review/adopt")
  expect_identical(book_presentation_snapshot(root),before)
  second <- spec_book_fixture();use_spec_book(second,presentation=2L,quiet=TRUE)
  expect_identical(spec_book_config(second)$schema_version,2L)
  writeLines("Locally customized orientation",file.path(second,"spec-book/index.qmd"))
  before <- book_presentation_snapshot(second)
  expect_length(use_spec_book(second,quiet=TRUE)$created,0L)
  expect_identical(book_presentation_snapshot(second),before)
  expect_error(use_spec_book(second,presentation=1L),"review/adopt")
  expect_identical(book_presentation_snapshot(second),before)
  for(value in list(NA,0,4,"2",c(1,2))) expect_error(use_spec_book(second,presentation=value),"must be 1, 2 or 3")
})

test_that("SBP-01/02 staging groups guidance only for version 2 and preserves exact snapshots", {
  root <- book_presentation_fixture();before <- book_presentation_snapshot(root)
  stage <- withr::local_tempdir();p <- spec_book_prepare(root,stage,spec_book_config(root))
  row <- p$coverage[p$coverage$path=="AGENTS.md",]
  text <- paste(readLines(file.path(stage,sub("html$","qmd",row$page))),collapse="\n")
  expect_match(text,'title="Book guidance"',fixed=TRUE)
  expect_match(text,"Declared reading role",fixed=TRUE)
  expect_match(text,"<summary>Source details</summary>",fixed=TRUE)
  expect_false(grepl("Role / authority",text,fixed=TRUE))
  expect_identical(agentic_read_bytes(file.path(stage,"sources/AGENTS.md")),agentic_read_bytes(file.path(root,"AGENTS.md")))
  expect_identical(book_presentation_snapshot(root),before)
  expect_match(paste(readLines(file.path(stage,"index.qmd")),collapse="\n"),"spec-book-guidance",fixed=TRUE)
  legacy <- spec_book_fixture();use_spec_book(legacy,quiet=TRUE)
  old <- spec_book_prepare(legacy,withr::local_tempdir(),spec_book_config(legacy))
  expect_null(old$source_provenance)
})

test_that("SBP-03 baseline comparisons never treat a stale adopted record as unchanged", {
  root <- spec_book_fixture();p <- "dev/goals/README.md";mp <- file.path(root,"dev/agentic-context.yml")
  first <- spec_book_source_provenance(root,p)[[p]]
  expect_identical(first$comparison,"matches")
  writeLines(c(readLines(file.path(root,p)),"A later local edit."),file.path(root,p))
  later <- spec_book_source_provenance(root,p)[[p]]
  expect_identical(later$recorded_disposition,"adopted")
  expect_identical(later$comparison,"differs")
  m <- agentic_manifest_read(mp);m$file_states[[p]]$origin <- "local_with_framework_baseline"
  writeLines(agentic_manifest_encode(m),mp)
  expect_match(spec_book_source_provenance(root,p)[[p]]$summary,"origin unclassified",fixed=TRUE)
  expect_identical(spec_book_source_provenance(root,"dev/features/not-seeded.md")[[1]]$assessment,"unclassified")
  # Legacy hashes recognize LF/CRLF without needing missing catalog text.
  m$schema_version <- 1L;m$file_states <- NULL
  writeLines(agentic_manifest_encode(m),mp)
  expect_identical(spec_book_source_provenance(root,"AGENTS.md")[[1]]$comparison,"matches")
  local_mocked_bindings(agentic_generation_load=function(...) stop("No catalog or network lookup permitted"))
  expect_identical(spec_book_source_provenance(root,"AGENTS.md")[[1]]$comparison,"matches")
})

test_that("SBP-04/05 current regions, malformed pairs, and unsupported provenance stay distinct", {
  root <- book_presentation_fixture();p <- "AGENTS.md";path <- file.path(root,p)
  evidence <- spec_book_source_provenance(root,p)[[p]]
  expect_identical(evidence$regions[["base.review"]]$comparison,"matches")
  expect_identical(evidence$regions[["project.units"]]$comparison,"not_applicable")
  expect_length(evidence$markers,4L)
  text <- agentic_text(agentic_read_bytes(path));text <- sub("A shared","A locally amended",text,fixed=TRUE)
  writeBin(charToRaw(gsub("\n","\r\n",text,fixed=TRUE)),path)
  evidence <- spec_book_source_provenance(root,p)[[p]]
  expect_identical(evidence$regions[["base.review"]]$recorded_disposition,"adopted")
  expect_identical(evidence$regions[["base.review"]]$comparison,"differs")
  text <- sub('end id="base.review"','end id="base.missing"',text,fixed=TRUE);writeBin(charToRaw(text),path)
  evidence <- spec_book_source_provenance(root,p)[[p]]
  expect_identical(evidence$assessment,"unassessed")
  expect_length(evidence$regions,0L)
  expect_match(evidence$reason,"Mismatched")
  mp <- file.path(root,"dev/agentic-context.yml");m <- agentic_manifest_read(mp);m$schema_version <- 99L
  writeLines(agentic_manifest_encode(m),mp)
  expect_identical(spec_book_source_provenance(root,p)[[p]]$assessment,"unassessed")
  unlink(mp)
  expect_identical(spec_book_source_provenance(root,p)[[p]]$assessment,"unassessed")
})

test_that("SBP-05/08 fresh output can report unassessed provenance without owner mutations", {
  root <- spec_book_fixture();use_spec_book(root,presentation=2L,quiet=TRUE)
  mp <- file.path(root,"dev/agentic-context.yml");m <- agentic_manifest_read(mp)
  m$schema_version <- 99L;writeLines(agentic_manifest_encode(m),mp)
  before <- book_presentation_snapshot(root)
  renderer <- tempfile();writeLines("controlled renderer",renderer)
  local_mocked_bindings(spec_book_render=spec_book_fake_render,spec_book_quarto_version=function(...) "controlled")
  build_spec_book(root,quarto=renderer,quiet=TRUE)
  expect_identical(check_spec_book(root)$status,"fresh")
  saved <- jsonlite::read_json(file.path(root,"docs/spec/spec-book-manifest.json"))
  expect_identical(saved$presentation_schema,2L)
  expect_identical(saved$source_provenance[["AGENTS.md"]]$assessment,"unassessed")
  for(p in names(before)) expect_identical(spec_book_hash(file.path(root,p)),before[[p]])
  writeLines(c(readLines(mp)," "),mp)
  expect_identical(check_spec_book(root)$status,"stale")
})

test_that("SBP-04 a version-2 claim with an old unassessed filter is rejected before promotion", {
  root <- book_presentation_fixture();stage <- withr::local_tempdir()
  prepared <- spec_book_prepare(root,stage,spec_book_config(root))
  expect_error(spec_book_presentation_assessments(stage,prepared),"was not assessed")
})

test_that("SBP-02/04/07 native framing preserves whole-document links, notes, and literal code", {
  quarto <- Sys.getenv("REPRODUCIBLEAI_TEST_QUARTO")
  skip_if(!nzchar(quarto),"Opt-in local Quarto/Pandoc integration check")
  root <- book_presentation_fixture();stage <- withr::local_tempdir()
  prepared <- spec_book_prepare(root,stage,spec_book_config(root))
  file <- sub("html$","qmd",prepared$coverage$page[prepared$coverage$path=="AGENTS.md"])
  run <- function(filter,output) {
    log <- system2(quarto,c("pandoc",shQuote(file.path(stage,file)),"--from","markdown","--to","json",
      "--lua-filter",shQuote(filter),"--metadata-file",shQuote(file.path(stage,"_metadata.yml")),"--output",shQuote(output)),stdout=TRUE,stderr=TRUE)
    expect_null(attr(log,"status"),info=paste(log,collapse="\n"));jsonlite::read_json(output)
  }
  current <- run(file.path(stage,"source-links.lua"),file.path(stage,"new.json"))
  old <- run(system.file("spec-book/1/source-links.lua",package="reproducibleai"),file.path(stage,"old.json"))
  divs <- book_ast_nodes(current,"Div")
  regions <- Filter(function(d) "spec-source-region" %in% unlist(d$c[[1]][[2]]),divs)
  expect_length(regions,2L)
  expect_equal(length(book_ast_nodes(current,"Header")),length(book_ast_nodes(old,"Header")))
  expect_equal(length(book_ast_nodes(current,"Note")),length(book_ast_nodes(old,"Note")))
  expect_equal(length(book_ast_nodes(current,"Table")),1L)
  expect_identical(lapply(book_ast_nodes(current,"Header"),function(x) x$c[[2]][[1]]),
    lapply(book_ast_nodes(old,"Header"),function(x) x$c[[2]][[1]]))
  links <- book_ast_nodes(current,"Link")
  expect_true(any(vapply(links,function(x) identical(x$c[[3]][[1]],"https://example.org/method"),logical(1))))
  code <- book_ast_nodes(current,"CodeBlock")
  expect_true(any(vapply(code,function(x) grepl("base.literal",x$c[[2]],fixed=TRUE),logical(1))))
  expect_true(any(vapply(code,function(x) grepl("must_not_execute",x$c[[2]],fixed=TRUE),logical(1))))
  owner <- Filter(function(d) "spec-source" %in% unlist(d$c[[1]][[2]]),divs)[[1L]]
  expect_length(book_ast_nodes(owner,"RawBlock"),0L)
  # The source snapshot is still exact, including the consumed registered comments.
  expect_identical(agentic_read_bytes(file.path(stage,"sources/AGENTS.md")),agentic_read_bytes(file.path(root,"AGENTS.md")))
  # Render one real chapter to verify Quarto callout/details semantics, not only a fake renderer.
  status <- system2(quarto,c("render",shQuote(file.path(stage,file)),"--to","html","--no-execute"),stdout=TRUE,stderr=TRUE)
  expect_null(attr(status,"status"),info=paste(status,collapse="\n"))
  html <- xml2::read_html(file.path(stage,"_site",sub("qmd$","html",file)))
  expect_length(xml2::xml_find_all(html,"//*[contains(concat(' ',normalize-space(@class),' '),' spec-book-guidance ')]"),1L)
  expect_length(xml2::xml_find_all(html,"//details[contains(@class,'spec-book-details')]/summary"),1L)
  expect_length(xml2::xml_find_all(html,"//*[@data-region-id]"),2L)
  expect_true(any(grepl("Book guidance",xml2::xml_text(xml2::xml_find_all(html,"//*[contains(@class,'callout-title')]")),fixed=TRUE)))
  expect_false(any(grepl("Declared framework-derived",xml2::xml_text(xml2::xml_find_all(html,"//h1|//h2|//h3|//h4|//h5|//h6")),fixed=TRUE)))
  # A valid but nested placement is intentionally not guessed from partial AST blocks.
  original <- agentic_text(agentic_read_bytes(file.path(root,"AGENTS.md")))
  nested <- sub('<!-- reproducibleai:region:start id="base.review"',
    '::: {.owner-group}\n<!-- reproducibleai:region:start id="base.review"',original,fixed=TRUE)
  nested <- sub('<!-- reproducibleai:region:end id="project.units" -->',
    '<!-- reproducibleai:region:end id="project.units" -->\n:::',nested,fixed=TRUE)
  writeBin(charToRaw(nested),file.path(root,"AGENTS.md"))
  stage <- withr::local_tempdir();prepared <- spec_book_prepare(root,stage,spec_book_config(root))
  fallback <- run(file.path(stage,"source-links.lua"),file.path(stage,"fallback.json"))
  evidence <- jsonlite::read_json(list.files(file.path(stage,"presentation-assessments"),full.names=TRUE)[1])
  expect_identical(evidence$region_framing,"unassessed")
  expect_true(any(vapply(book_ast_nodes(fallback,"Str"),function(x) grepl("unassessed",x$c,fixed=TRUE),logical(1))))
  expect_length(Filter(function(d) "spec-source-region" %in% unlist(d$c[[1]][[2]]),book_ast_nodes(fallback,"Div")),0L)
  expect_true(any(vapply(book_ast_nodes(fallback,"CodeBlock"),function(x) grepl('id="base.review"',x$c[[2]],fixed=TRUE),logical(1))))
})
