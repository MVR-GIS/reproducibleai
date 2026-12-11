test_that("build revisions change centrally without changing artifact chapters", {
  revision <- strrep("a",40)
  local_mocked_bindings(spec_book_git=function(root,args) {
    if(identical(args,c("rev-parse","HEAD"))) revision else character()
  })
  for(presentation in 1:3) {
    root <- spec_book_fixture();use_spec_book(root,presentation=presentation,quiet=TRUE)
    config <- spec_book_config(root)
    first <- withr::local_tempdir();second <- withr::local_tempdir()
    revision <- strrep("a",40)
    prepared <- spec_book_prepare(root,first,config,"controlled")
    revision <- strrep("b",40)
    spec_book_prepare(root,second,config,"controlled")
    chapters <- sub("[.]html$",".qmd",prepared$coverage$page)
    read_chapters <- function(stage) lapply(file.path(stage,chapters),readLines,warn=FALSE)
    expect_identical(read_chapters(first),read_chapters(second))
    expect_false(any(grepl(strrep("a",40),unlist(read_chapters(first)),fixed=TRUE)))
    chapter <- paste(readLines(file.path(second,chapters[1]),warn=FALSE),collapse="\n")
    expect_match(chapter,"catalogue.html#build-provenance",fixed=TRUE)
    expect_match(chapter,prepared$coverage$sha256[1],fixed=TRUE)
    expect_match(chapter,"Working-tree change: no",fixed=TRUE)
    catalogue <- paste(readLines(file.path(second,"catalogue.qmd"),warn=FALSE),collapse="\n")
    expect_match(catalogue,"## Build provenance {#build-provenance}",fixed=TRUE)
    expect_match(catalogue,revision,fixed=TRUE)
    expect_false(grepl(strrep("a",40),catalogue,fixed=TRUE))
    expect_match(catalogue,"Quarto: controlled",fixed=TRUE)
    expect_identical(jsonlite::read_json(file.path(second,"preview-inputs.json"))$base_commit,revision)

    revision <- character()
    unversioned <- withr::local_tempdir()
    spec_book_prepare(root,unversioned,config,"controlled")
    expect_match(paste(readLines(file.path(unversioned,"catalogue.qmd")),collapse="\n"),
      "unversioned snapshot",fixed=TRUE)
    expect_match(paste(readLines(file.path(unversioned,chapters[1])),collapse="\n"),
      "Working-tree change: unassessed",fixed=TRUE)
  }
})

test_that("source edits and source-specific dirty states remain visible", {
  revision <- strrep("a",40);dirty <- character()
  local_mocked_bindings(spec_book_git=function(root,args) {
    if(identical(args,c("rev-parse","HEAD"))) revision
    else if(identical(args,c("diff","--name-only","HEAD"))) dirty
    else character()
  })
  root <- spec_book_fixture();use_spec_book(root,presentation=3L,quiet=TRUE)
  config <- spec_book_config(root)
  first <- withr::local_tempdir();second <- withr::local_tempdir()
  before <- spec_book_prepare(root,first,config,"controlled")
  writeLines(c(readLines(file.path(root,"AGENTS.md")),"A genuine source amendment."),file.path(root,"AGENTS.md"))
  revision <- strrep("b",40);dirty <- "AGENTS.md"
  after <- spec_book_prepare(root,second,config,"controlled")
  chapter <- sub("[.]html$",".qmd",before$coverage$page[before$coverage$path=="AGENTS.md"])
  expect_false(identical(readLines(file.path(first,chapter)),readLines(file.path(second,chapter))))
  expect_match(paste(readLines(file.path(second,chapter)),collapse="\n"),"Working-tree change: yes",fixed=TRUE)
  expect_false(identical(before$input_hashes[["AGENTS.md"]],after$input_hashes[["AGENTS.md"]]))
  expect_identical(agentic_read_bytes(file.path(second,"sources/AGENTS.md")),agentic_read_bytes(file.path(root,"AGENTS.md")))
  other <- sub("[.]html$",".qmd",before$coverage$page[before$coverage$path=="dev/goals/README.md"])
  expect_identical(readLines(file.path(first,other)),readLines(file.path(second,other)))
  expect_identical(jsonlite::read_json(file.path(second,"preview-inputs.json"))$dirty_tracked_files,"AGENTS.md")
})

test_that("native HTML stays identical across build revisions and links to central provenance", {
  quarto <- Sys.getenv("REPRODUCIBLEAI_TEST_QUARTO")
  skip_if(!nzchar(quarto),"Opt-in local Quarto/Pandoc integration check")
  revision <- strrep("a",40)
  local_mocked_bindings(spec_book_git=function(root,args) {
    if(identical(args,c("rev-parse","HEAD"))) revision else character()
  })
  root <- spec_book_fixture();use_spec_book(root,presentation=3L,quiet=TRUE)
  config <- spec_book_config(root)
  stages <- c(withr::local_tempdir(),withr::local_tempdir())
  pages <- character()
  for(i in seq_along(stages)) {
    revision <- strrep(c("a","b")[i],40)
    prepared <- spec_book_prepare(root,stages[i],config,"controlled")
    page <- prepared$coverage$page[prepared$coverage$path=="AGENTS.md"]
    chapter <- sub("[.]html$",".qmd",page)
    log <- suppressWarnings(system2(quarto,c("render",shQuote(file.path(stages[i],chapter)),"--to","html","--no-execute"),stdout=TRUE,stderr=TRUE))
    expect_null(attr(log,"status"),info=paste(tail(log,15L),collapse="\n"))
    if(!is.null(attr(log,"status"))) return(invisible(NULL))
    pages <- c(pages,file.path(stages[i],"_site",page))
  }
  expect_identical(agentic_read_bytes(pages[1]),agentic_read_bytes(pages[2]))
  html <- xml2::read_html(pages[2])
  expect_true("catalogue.html#build-provenance" %in% xml2::xml_attr(xml2::xml_find_all(html,"//a"),"href"))
  expect_false(grepl(revision,paste(readLines(pages[2],warn=FALSE),collapse="\n"),fixed=TRUE))
  log <- suppressWarnings(system2(quarto,c("render",shQuote(file.path(stages[2],"catalogue.qmd")),"--to","html","--no-execute"),stdout=TRUE,stderr=TRUE))
  expect_null(attr(log,"status"),info=paste(tail(log,15L),collapse="\n"))
  if(!is.null(attr(log,"status"))) return(invisible(NULL))
  catalogue <- xml2::read_html(file.path(stages[2],"_site/catalogue.html"))
  expect_length(xml2::xml_find_all(catalogue,"//*[@id='build-provenance']"),1L)
  expect_match(xml2::xml_text(catalogue),revision,fixed=TRUE)
})
