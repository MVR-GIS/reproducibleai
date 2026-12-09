test_that("navigation declarations are typed, complete by part, and never guessed from prose", {
  root <- spec_book_fixture();use_spec_book(root,presentation=3L,quiet=TRUE)
  cfg <- spec_book_config(root)
  expect_identical(cfg$schema_version,3L)
  before <- book_presentation_snapshot(root)
  expect_length(use_spec_book(root,quiet=TRUE)$created,0L)
  expect_identical(book_presentation_snapshot(root),before)
  expect_error(use_spec_book(root,presentation=2L),"review/adopt")
  for(role in list("user-authored",c("project","framework"),NULL)) {
    invalid <- cfg;invalid$navigation$path_groups <- list("dev/new.md"=role)
    expect_error(spec_book_validate_navigation(invalid),"Invalid presentation-3")
  }
  invalid <- cfg;invalid$navigation$reference_parts <- c(invalid$navigation$reference_parts,list("intent"))
  expect_error(spec_book_validate_navigation(invalid),"Invalid presentation-3")
  invalid <- cfg;invalid$navigation$path_groups <- list("dev/../outside.md"="project")
  expect_error(spec_book_validate_navigation(invalid),"Invalid presentation-3")
  writeLines(c("# New local requirement","","Status: accepted","","Follow the expert specification."),file.path(root,"dev/features/new.md"))
  stage <- withr::local_tempdir();p <- spec_book_prepare(root,stage,cfg)
  expect_identical(unname(p$navigation$groups[["dev/features/new.md"]]),"other")
  expect_identical(p$source_provenance[["dev/features/new.md"]]$assessment,"unclassified")
  cfg$navigation$path_groups[["dev/features/new.md"]] <- "project"
  p <- spec_book_prepare(root,withr::local_tempdir(),cfg)
  expect_identical(unname(p$navigation$groups[["dev/features/new.md"]]),"project")
  expect_identical(p$source_provenance[["dev/features/new.md"]]$assessment,"unclassified")
  nodes <- p$navigation$contents
  expect_identical(vapply(nodes,function(x) if(is.null(x$section)) x$text else x$section,character(1)),
    c("Start here","Specification","Reference","Find"))
  flatten <- function(x) {
    if(is.character(x)) return(x)
    if(!is.list(x)) return(character())
    if(!is.null(x$href)) return(x$href)
    if(!is.null(x$contents)) return(flatten(x$contents))
    unlist(lapply(x,flatten),use.names=FALSE)
  }
  destinations <- flatten(nodes)
  owner_pages <- sub("html$","qmd",p$coverage$page)
  expect_setequal(destinations[startsWith(destinations,"artifact-")],owner_pages)
  expect_false(anyDuplicated(destinations)>0L)
  book_order <- unlist(lapply(p$navigation$chapters,function(x) if(is.list(x)) c(x$part,unlist(x$chapters)) else x),use.names=FALSE)
  expect_identical(destinations,book_order)
  text <- paste(readLines(file.path(stage,"catalogue.qmd")),collapse="\n")
  expect_match(text,"Reading group|Framework")
})

test_that("whole-file framework framing requires recorded origin and yields to region validity", {
  root <- book_presentation_fixture(3L);mp <- file.path(root,"dev/agentic-context.yml")
  p <- "dev/goals/README.md"
  original <- agentic_read_bytes(file.path(root,p))
  m <- agentic_manifest_read(mp);m$file_states[[p]]$origin <- "recorded_seed"
  writeLines(agentic_manifest_encode(m),mp)
  expect_identical(spec_book_source_provenance(root,p)[[p]]$whole_frame,"matches")
  writeLines(c(readLines(file.path(root,p)),"Local requirement stays authoritative."),file.path(root,p))
  evidence <- spec_book_source_provenance(root,p)[[p]]
  expect_identical(evidence$whole_frame,"local_changes")
  expect_identical(evidence$recorded_disposition,"adopted")
  m <- agentic_manifest_read(mp);m$file_states[[p]]$origin <- "local_with_framework_baseline"
  writeLines(agentic_manifest_encode(m),mp)
  expect_identical(spec_book_source_provenance(root,p)[[p]]$whole_frame,"none")
  writeBin(original,file.path(root,p))
  expect_identical(spec_book_source_provenance(root,p)[[p]]$comparison,"matches")
  expect_identical(spec_book_source_provenance(root,p)[[p]]$whole_frame,"none")
  agents <- spec_book_source_provenance(root,"AGENTS.md")[[1]]
  expect_identical(agents$whole_frame,"none")
  path <- file.path(root,"AGENTS.md");text <- agentic_text(agentic_read_bytes(path))
  writeBin(charToRaw(sub('end id="base.review"','end id="missing"',text,fixed=TRUE)),path)
  bad <- spec_book_source_provenance(root,"AGENTS.md")[[1]]
  expect_identical(bad$assessment,"unassessed")
  expect_identical(bad$whole_frame,"none")
  plain <- spec_book_fixture();use_spec_book(plain,presentation=3L,quiet=TRUE)
  stage <- withr::local_tempdir();prepared <- spec_book_prepare(plain,stage,spec_book_config(plain))
  expect_error(spec_book_presentation_assessments(stage,prepared),"was not assessed")
})

test_that("native Quarto navigation and framework frames preserve owner source and mixed regions", {
  quarto <- Sys.getenv("REPRODUCIBLEAI_TEST_QUARTO")
  skip_if(!nzchar(quarto),"Opt-in local Quarto/Pandoc integration check")
  root <- book_presentation_fixture(3L)
  dir.create(file.path(root,"docs"));writeLines("<html><body>Package site</body></html>",file.path(root,"docs/index.html"))
  config_path <- file.path(root,"spec-book/book.json")
  config <- jsonlite::read_json(config_path);config$package_site <- list(path="docs/index.html")
  jsonlite::write_json(config,config_path,auto_unbox=TRUE)
  collision <- "dev/governance/artifact-lifecycle.md"
  mp <- file.path(root,"dev/agentic-context.yml");m <- agentic_manifest_read(mp)
  m$file_states[[collision]]$origin <- "local_with_framework_baseline"
  m$file_states[["dev/checkpoints/template.md"]]$origin <- "recorded_seed"
  writeLines(agentic_manifest_encode(m),mp)
  writeLines(c(readLines(file.path(root,"dev/goals/README.md")),"Local requirement must survive."),file.path(root,"dev/goals/README.md"))
  stage <- withr::local_tempdir();p <- spec_book_prepare(root,stage,spec_book_config(root))
  cfg <- jsonlite::read_json(file.path(stage,"_quarto.yml"))
  expect_length(cfg$website$sidebar$contents,4L)
  paths <- c("AGENTS.md","dev/checkpoints/template.md","dev/goals/README.md",collision)
  qmd <- sub("html$","qmd",p$coverage$page[match(paths,p$coverage$path)])
  for(chapter in qmd) {
    log <- system2(quarto,c("render",shQuote(file.path(stage,chapter)),"--to","html","--no-execute"),stdout=TRUE,stderr=TRUE)
    expect_null(attr(log,"status"),info=paste(log,collapse="\n"))
  }
  read <- function(i) xml2::read_html(file.path(stage,"_site",sub("qmd$","html",qmd[i])))
  agents <- read(1);template <- read(2);local <- read(3)
  expect_length(xml2::xml_find_all(agents,"//*[@data-region-id]"),2L)
  expect_length(xml2::xml_find_all(agents,"//*[@data-framework-framing]"),0L)
  expect_length(xml2::xml_find_all(template,"//*[@data-framework-framing='matches']"),1L)
  expect_length(xml2::xml_find_all(local,"//*[@data-framework-framing='local_changes']"),1L)
  expect_length(xml2::xml_find_all(read(4),"//*[@data-framework-framing]"),0L)
  expect_match(xml2::xml_text(local),"Local requirement must survive.",fixed=TRUE)
  selected <- p;selected$source_provenance <- p$source_provenance[paths]
  expect_true(all(paths %in% vapply(spec_book_presentation_assessments(stage,selected),function(x) x$path,character(1))))
  sidebar <- xml2::xml_find_first(agents,"//*[@id='quarto-sidebar']")
  expect_false(inherits(sidebar,"xml_missing"))
  expect_identical(xml2::xml_attr(xml2::xml_find_first(sidebar,".//a[contains(@class,'spec-package-site')]"),"href"),"../index.html")
  expect_match(xml2::xml_text(sidebar),"Start here",fixed=TRUE)
  labels <- trimws(xml2::xml_text(xml2::xml_find_all(sidebar,".//*[contains(@class,'menu-text')]")))
  expect_true("Framework" %in% labels)
  expect_true("Overview" %in% labels)
  expect_match(xml2::xml_text(sidebar),"Find",fixed=TRUE)
  expect_false(anyDuplicated(xml2::xml_attr(xml2::xml_find_all(sidebar,".//a[contains(@href,'artifact-')]"),"href"))>0L)
  for(path in paths) expect_identical(agentic_read_bytes(file.path(stage,"sources",path)),agentic_read_bytes(file.path(root,path)))
})
