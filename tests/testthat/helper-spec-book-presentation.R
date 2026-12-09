book_presentation_snapshot <- function(root) {
  files <- spec_book_tree(root)
  stats::setNames(vapply(files,function(p) spec_book_hash(file.path(root,p)),character(1)),files)
}

book_presentation_region <- function(id,kind,body) {
  paste0('<!-- reproducibleai:region:start id="',id,'" kind="',kind,'" -->\n',body,
    '<!-- reproducibleai:region:end id="',id,'" -->\n')
}

book_presentation_fixture <- function(presentation=2L) {
  root <- spec_book_fixture();use_spec_book(root,presentation=presentation,quiet=TRUE)
  path <- file.path(root,"AGENTS.md")
  body <- paste0("## Shared procedure\n\nA shared [reference][method] and a footnote[^note].\n\n",
    "```html\n",book_presentation_region("base.literal","framework","Literal example.\n"),"```\n\n",
    "::: {.callout-note}\nOwner note stays source.\n:::\n\n",
    "| Field | Unit |\n| --- | --- |\n| Height | m |\n\n[Local units](#local-units)\n\n",
    "<script>must_not_execute()</script>\n\n")
  text <- paste0(agentic_text(agentic_read_bytes(path)),"\n",
    book_presentation_region("base.review","framework",body),
    # The actual enrolled AGENTS ends its final paragraph immediately before
    # the closing marker; Pandoc represents that comment as a RawInline.
    book_presentation_region("project.units","project","## Local units\n\nPreserve metres.\n"),
    "\n[method]: https://example.org/method\n\n[^note]: The shared note is defined outside its region.\n")
  writeBin(charToRaw(text),path)
  mp <- file.path(root,"dev/agentic-context.yml");m <- agentic_manifest_read(mp)
  m$schema_version <- 3L;m$file_states[["AGENTS.md"]]$region_contract_version <- 1L
  m$file_states[["AGENTS.md"]]$regions <- list(
    "base.review"=agentic_region_state("AGENTS.md","base.review",charToRaw(body),
      agentic_generation_load(),basename(root),unlist(m$profiles),"adopted","Controlled upstream body fixture.","verified_old_body"),
    "project.units"=list(kind="project",path="AGENTS.md"))
  writeLines(agentic_manifest_encode(m),mp,useBytes=TRUE)
  root
}

book_ast_nodes <- function(x,type) {
  result <- list()
  walk <- function(value) {
    if(!is.list(value)) return(invisible(NULL))
    if(identical(value$t,type)) result[[length(result)+1L]] <<- value
    for(item in value) walk(item)
  }
  walk(x);result
}

