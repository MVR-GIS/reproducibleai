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
