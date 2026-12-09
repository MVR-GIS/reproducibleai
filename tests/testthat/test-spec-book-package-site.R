test_that("paired package-site links validate only the declared same-repository target", {
  root <- spec_book_fixture();use_spec_book(root,presentation=3L,quiet=TRUE)
  cfg <- spec_book_config(root);cfg$package_site <- list(path="docs/index.html")
  expect_error(spec_book_package_site(root,cfg,"docs/spec"),"Build the configured package site first")
  dir.create(file.path(root,"docs"));writeLines("<html><body>Package site</body></html>",file.path(root,"docs/index.html"))
  paired <- spec_book_package_site(root,cfg,"docs/spec")
  expect_identical(paired$href,"../index.html")
  expect_identical(spec_book_package_site(root,cfg,"archive/book")$href,"../../docs/index.html")
  for(p in c("../outside.html","https://example.org/","docs/index.html#anchor")) {
    bad <- cfg;bad$package_site$path <- p
    expect_error(spec_book_package_site_config(bad),"Invalid package_site")
  }
  bad <- cfg;bad$schema_version <- 2L
  expect_error(spec_book_package_site_config(bad),"Invalid package_site")
  site <- withr::local_tempdir();writeLines('<a href="../index.html">Package site</a>',file.path(site,"index.html"))
  expect_error(spec_book_validate_links(site),"Broken rendered local reference")
  expect_equal(spec_book_validate_links(site,paired)$checked_local_references,1L)
  writeLines('<a href="../unregistered.html">Other</a>',file.path(site,"index.html"))
  expect_error(spec_book_validate_links(site,paired),"Broken rendered local reference")
})

test_that("a paired homepage participates in freshness without copying the package site", {
  root <- spec_book_fixture();use_spec_book(root,presentation=3L,quiet=TRUE)
  dir.create(file.path(root,"docs"));writeLines("<html>Package site</html>",file.path(root,"docs/index.html"))
  cfg <- spec_book_config(root);cfg$package_site <- list(path="docs/index.html")
  jsonlite::write_json(cfg,file.path(root,"spec-book/book.json"),auto_unbox=TRUE)
  renderer <- tempfile();writeLines("controlled renderer",renderer)
  # Use a controlled renderer to isolate hash/freshness behavior; native
  # schema-3 sidebar framing and the real backlink are checked in navigation tests.
  local_mocked_bindings(spec_book_render=spec_book_fake_render,spec_book_quarto_version=function(...) "controlled",
    spec_book_presentation_assessments=function(...) list())
  build_spec_book(root,quarto=renderer,quiet=TRUE)
  expect_identical(check_spec_book(root)$status,"fresh")
  manifest <- jsonlite::read_json(file.path(root,"docs/spec/spec-book-manifest.json"))
  expect_true("docs/index.html" %in% names(manifest$input_hashes))
  expect_null(manifest$package_site$target)
  expect_false(file.exists(file.path(root,"docs/spec/sources/docs/index.html")))
  writeLines("<html>Updated package site</html>",file.path(root,"docs/index.html"))
  expect_identical(check_spec_book(root)$status,"stale")
})
