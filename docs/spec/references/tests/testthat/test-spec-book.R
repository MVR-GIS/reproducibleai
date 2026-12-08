spec_book_fixture <- function() {
  root <- tempfile("book-project-"); dir.create(root)
  writeLines(c("Package: example", "Version: 0.1.0"),file.path(root,"DESCRIPTION"))
  use_agentic_context(root,quiet=TRUE)
  root
}

spec_book_fake_render <- function(stage, quarto) {
  site <- file.path(stage,"_site"); dir.create(site)
  file.copy(file.path(stage,"sources"),site,recursive=TRUE)
  file.copy(file.path(stage,"preview-inputs.json"),site)
  info <- jsonlite::read_json(file.path(stage,"preview-inputs.json"))
  pages <- vapply(info$coverage,function(row) row$page,character(1))
  for (name in c("index.html",pages)) writeLines("<!doctype html><html><body>Controlled renderer fixture</body></html>",file.path(site,name))
}

test_that("book setup preserves customization and is opt-in", {
  root <- spec_book_fixture()
  writeLines("# retained site configuration",file.path(root,"_pkgdown.yml"))
  first <- use_spec_book(root,quiet=TRUE)
  expect_true("spec-book/book.json" %in% first$created)
  expect_true("^spec-book$" %in% readLines(file.path(root,".Rbuildignore")))
  index <- file.path(root,"spec-book/index.qmd")
  writeLines("Custom project introduction",index)
  second <- use_spec_book(root,quiet=TRUE)
  expect_length(second$created,0)
  expect_identical(readLines(index),"Custom project introduction")
  expect_identical(readLines(file.path(root,"_pkgdown.yml")),"# retained site configuration")
  expect_false(dir.exists(file.path(root,"docs/spec")))
  expect_length(spec_book_inventory(root,spec_book_config(root))$excluded,0)
})

test_that("unconfigured existing book directories and invalid scaffolds stop before writes", {
  root <- spec_book_fixture()
  dir.create(file.path(root,"spec-book")); writeLines("user file",file.path(root,"spec-book/index.qmd"))
  expect_error(use_spec_book(root,quiet=TRUE),"review/migrate")
  expect_false(file.exists(file.path(root,"spec-book/book.json")))
  empty <- withr::local_tempdir()
  expect_error(use_spec_book(empty,quiet=TRUE),"valid agentic-context")
})

test_that("book output cannot replace source directories or escape the repository", {
  root <- spec_book_fixture()
  for (output in c("dev/book","DEV/book","R/book","docs","spec-book/output","../other","docs/../../other"))
    expect_error(build_spec_book(root,output=output),"source directory|relative|site root")
  dir.create(file.path(root,"docs/spec"),recursive=TRUE)
  writeLines("existing site",file.path(root,"docs/spec/index.html"))
  expect_error(build_spec_book(root),"unmanaged")
  expect_identical(readLines(file.path(root,"docs/spec/index.html")),"existing site")
})

test_that("book builds track additions, inputs, and output independently", {
  skip_if_not_installed("openssl"); skip_if_not_installed("xml2"); skip_if_not_installed("yaml")
  root <- spec_book_fixture(); use_spec_book(root,quiet=TRUE)
  quarto <- tempfile(); writeLines("controlled renderer",quarto)
  local_mocked_bindings(spec_book_render=spec_book_fake_render,
    spec_book_quarto_version=function(...) "controlled-renderer",.package="reproducibleai")
  built <- build_spec_book(root,quarto=quarto,quiet=TRUE)
  expect_true(file.exists(built$index))
  expect_identical(check_spec_book(root)$status,"fresh")
  source <- file.path(root,"dev/features/new-requirement.md")
  writeLines("# A new requirement",source)
  expect_true("inventory_changed" %in% check_spec_book(root)$findings$code)
  build_spec_book(root,quarto=quarto,quiet=TRUE)
  expect_identical(check_spec_book(root)$status,"fresh")
  writeLines(c("# A new requirement","Changed intent"),source)
  expect_true("input_changed" %in% check_spec_book(root)$findings$code)
  build_spec_book(root,quarto=quarto,quiet=TRUE)
  writeLines("changed rendered bytes",built$index)
  expect_true("output_changed" %in% check_spec_book(root)$findings$code)
  expect_error(check_spec_book(root,strict=TRUE),"stale")
  unlink(source); dir.create(source)
  expect_true("input_changed" %in% check_spec_book(root)$findings$code)
})

test_that("render failure preserves the previous managed book", {
  skip_if_not_installed("openssl"); skip_if_not_installed("xml2"); skip_if_not_installed("yaml")
  root <- spec_book_fixture(); use_spec_book(root,quiet=TRUE)
  quarto <- tempfile(); writeLines("controlled renderer",quarto)
  local_mocked_bindings(spec_book_render=spec_book_fake_render,
    spec_book_quarto_version=function(...) "controlled-renderer",.package="reproducibleai")
  built <- build_spec_book(root,quarto=quarto,quiet=TRUE)
  before <- tools::md5sum(built$index)
  local_mocked_bindings(spec_book_render=function(...) stop("controlled render failure"),.package="reproducibleai")
  expect_error(build_spec_book(root,quarto=quarto,quiet=TRUE),"controlled render failure")
  expect_identical(tools::md5sum(built$index),before)
  expect_identical(check_spec_book(root)$status,"fresh")
})

test_that("missing metadata never becomes a fresh result", {
  root <- spec_book_fixture()
  expect_identical(check_spec_book(root)$status,"unassessed")
  expect_true(is.na(check_spec_book(root)$fresh))
  expect_error(check_spec_book(root,strict=TRUE),"unassessed")
})

test_that("source links bundle exact local references with locators", {
  skip_if_not_installed("openssl"); skip_if_not_installed("xml2"); skip_if_not_installed("yaml")
  root <- spec_book_fixture(); use_spec_book(root,quiet=TRUE)
  dir.create(file.path(root,"R")); writeLines("x <- 1",file.path(root,"R/example.R"))
  stage <- withr::local_tempdir()
  prepared <- spec_book_prepare(root,stage,spec_book_config(root))
  spec_book_fake_render(stage,"")
  jsonlite::write_json(list(list(path="R/example.R",locator="#L1",kind="source")),
    file.path(stage,"reference-requests/test.json"),auto_unbox=TRUE)
  result <- spec_book_references(root,stage,prepared)
  expect_identical(readLines(file.path(stage,"_site/references/R/example.R")),"x <- 1")
  expect_true("R/example.R" %in% names(result$input_hashes))
  expect_identical(result$references[[1]]$locator,"#L1")
})

test_that("unavailable sibling repositories are reference records, not inputs", {
  skip_if_not_installed("openssl"); skip_if_not_installed("xml2"); skip_if_not_installed("yaml")
  root <- spec_book_fixture(); use_spec_book(root,quiet=TRUE)
  stage <- withr::local_tempdir()
  prepared <- spec_book_prepare(root,stage,spec_book_config(root))
  spec_book_fake_render(stage,"")
  record <- list(kind="external",key="dev/feature.md::../../../absent/contract.md",
    id="external-absent-1",locator="../../../absent/contract.md",note="Unassessed external source")
  jsonlite::write_json(list(record),file.path(stage,"reference-requests/external.json"),auto_unbox=TRUE)
  result <- spec_book_references(root,stage,prepared)
  expect_true(file.exists(file.path(stage,"_site/external-references.html")))
  expect_false(any(grepl("absent",names(result$input_hashes))))
  expect_identical(result$references[[1]]$kind,"external")
})

test_that("different artifact types and punctuation have stable distinct page IDs", {
  skip_if_not_installed("openssl"); skip_if_not_installed("xml2"); skip_if_not_installed("yaml")
  root <- spec_book_fixture(); use_spec_book(root,quiet=TRUE)
  for (name in c("example.md","example.json","example_name.md","example-name.md"))
    writeLines("Example",file.path(root,"dev/features",name))
  prepared <- spec_book_prepare(root,withr::local_tempdir(),spec_book_config(root))
  expect_equal(anyDuplicated(prepared$coverage$page),0L)
  expected <- prepared$coverage$page[prepared$coverage$path=="dev/features/example.md"]
  writeLines("Another",file.path(root,"dev/features/example.yml"))
  second <- spec_book_prepare(root,withr::local_tempdir(),spec_book_config(root))
  expect_identical(second$coverage$page[second$coverage$path=="dev/features/example.md"],expected)
})

test_that("the Pandoc filter records missing siblings and neutralizes owner HTML", {
  quarto <- Sys.getenv("REPRODUCIBLEAI_TEST_QUARTO")
  skip_if(!nzchar(quarto),"Opt-in local Quarto/Pandoc integration check")
  skip_if_not_installed("jsonlite")
  root <- withr::local_tempdir()
  dir.create(file.path(root,"requests"))
  markdown <- file.path(root,"owner.md")
  dir.create(file.path(root,"sources/dev/features"),recursive=TRUE)
  writeLines(c("[Other project](../../../not-present/dev/contract.md#units)","",
    "<script>throw new Error('must remain source text');</script>",
    "{{< include ../../../absent-content.txt >}}"),file.path(root,"sources/dev/features/example.md"))
  writeLines(c("::: {.spec-source}",":::"),markdown)
  jsonlite::write_json(list(source_path="dev/features/example.md",request_key="missing-sibling",
    source_pages=list(),source_assets=list(),repository_files=list(),external_references=list(),
    source_snapshot_root=normalizePath(file.path(root,"sources"),winslash="/"),
    reference_requests_dir=normalizePath(file.path(root,"requests"),winslash="/")),
    file.path(root,"metadata.yml"),auto_unbox=TRUE,pretty=TRUE)
  filter <- system.file("spec-book/1/source-links.lua",package="reproducibleai")
  output <- file.path(root,"ast.json")
  status <- system2(quarto,c("pandoc",shQuote(markdown),"--from","markdown","--to","json",
    "--lua-filter",shQuote(filter),"--metadata-file",shQuote(file.path(root,"metadata.yml")),"--output",shQuote(output)),
    stdout=TRUE,stderr=TRUE)
  expect_null(attr(status,"status"))
  ast <- paste(readLines(output,warn=FALSE),collapse="")
  expect_match(ast,"external-references.html#external-missing-sibling",fixed=TRUE)
  expect_match(ast,'"t":"CodeBlock"',fixed=TRUE)
  expect_false(grepl('"t":"RawBlock"',ast,fixed=TRUE))
  record <- jsonlite::read_json(file.path(root,"requests/missing-sibling.json"))
  expect_identical(record[[1]]$kind,"external")
})
