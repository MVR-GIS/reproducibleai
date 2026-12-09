# Reading purpose is a project declaration, independent of provenance/status.
spec_book_reading_groups <- function() c(project="Project documents",
  mixed="Mixed documents",framework="Framework",other="Other documents")

spec_book_validate_navigation <- function(config) {
  nav <- config$navigation
  fail <- function() stop("Invalid presentation-3 navigation declaration.",call.=FALSE)
  if(!is.list(nav) || !all(c("specification_parts","reference_parts","path_groups") %in% names(nav)) ||
     any(!names(nav) %in% c("specification_parts","reference_parts","path_groups"))) fail()
  for(key in c("specification_parts","reference_parts")) {
    values <- nav[[key]]
    if(!is.list(values) || !length(values) || !all(vapply(values,function(x)
      is.character(x) && length(x)==1L && !is.na(x) && nzchar(x),logical(1)))) fail()
  }
  parts <- unlist(c(nav$specification_parts,nav$reference_parts),use.names=FALSE)
  if(anyDuplicated(parts) || !setequal(parts,names(config$parts))) fail()
  roles <- nav$path_groups
  if(!is.list(roles) || (length(roles) && (is.null(names(roles)) || anyDuplicated(names(roles))))) fail()
  for(p in names(roles)) {
    value <- roles[[p]]
    if(!grepl("^(AGENTS[.]md|dev/.+)$",p) || grepl("\\\\|(^|/)[.][.]?(/|$)|//",p) ||
       !is.character(value) || length(value)!=1L || is.na(value) || !value %in% names(spec_book_reading_groups())) fail()
  }
  invisible(TRUE)
}

spec_book_navigation <- function(config,sources,parts,pages) {
  groups <- vapply(sources,function(p) {
    declared <- config$navigation$path_groups[[p]]
    if(is.null(declared)) "other" else declared
  },character(1))
  names(groups) <- sources
  # Quarto book mode overwrites sidebar.contents and rejects nested parts.
  # Presentation 3 uses native website navigation for the HTML-only product;
  # explicit render order and the sidebar share this one derived structure.
  intro <- c("index.qmd","review.qmd",if("dev/README.md" %in% sources) paste0(pages[["dev/README.md"]],".qmd"))
  chapters <- as.list(intro)
  section <- function(title,contents) list(section=title,contents=contents)
  sidebar <- list(section("Start here",as.list(intro)))
  labels <- spec_book_reading_groups()
  ordered <- list()
  for(destination in c("specification_parts","reference_parts")) {
    entries <- list()
    for(part in unlist(config$navigation[[destination]],use.names=FALSE)) {
      members <- which(parts==part)
      if(!length(members)) next
      preferred <- c("dev/goals/README.md","dev/goals/project-purpose.md","dev/goals/project-plan.md",
        "dev/features/README.md","dev/architecture/README.md","dev/architecture/design.md",
        "dev/decisions/README.md","AGENTS.md","dev/governance/README.md")
      members <- members[order(match(groups[members],names(labels)),
        match(sources[members],preferred,nomatch=length(preferred)+1L),sources[members])]
      ordered[[part]] <- members
      links <- list(list(text="Overview",href=paste0("part-",part,".qmd")))
      for(role in names(labels)) {
        selected <- members[groups[members]==role]
        if(length(selected)) links <- c(links,list(section(labels[[role]],as.list(paste0(unname(pages[selected]),".qmd")))))
      }
      entries <- c(entries,list(section(config$parts[[part]]$title,links)))
      chapters <- c(chapters,list(list(part=paste0("part-",part,".qmd"),
        chapters=as.list(paste0(unname(pages[members]),".qmd")))))
    }
    # Suppress empty sections when a project's explicit exclusions remove them.
    if(length(entries)) sidebar <- c(sidebar,list(section(if(destination=="specification_parts") "Specification" else "Reference",entries)))
  }
  sidebar <- c(sidebar,list(list(text="Find",href="catalogue.qmd")))
  list(groups=groups,ordered=ordered,chapters=c(chapters,list("catalogue.qmd")),contents=sidebar)
}
