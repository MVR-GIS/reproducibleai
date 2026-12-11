# Standard Quarto/Pandoc handle rendering; these helpers supply repository
# snapshots, link context, coverage, and non-destructive promotion semantics.
spec_book_prepare <- function(root, stage, config, version = NULL, output="docs/spec") {
  inv <- spec_book_inventory(root,config)
  inventory <- inv$included
  version2 <- config$schema_version>=2L
  version3 <- identical(config$schema_version,3L)
  package_site <- spec_book_package_site(root,config,output)
  provenance <- if(version2) spec_book_source_provenance(root,inventory) else NULL
  revision <- spec_book_git(root,c("rev-parse","HEAD"))
  dirty <- unique(c(spec_book_git(root,c("diff","--name-only","HEAD")),
    spec_book_git(root,c("ls-files","--others","--exclude-standard"))))
  book_parts <- config$parts
  artifact_part <- function(path) {
    if (path %in% names(config$path_parts)) {
      part <- config$path_parts[[path]]
      if (!part %in% names(book_parts)) stop("Unknown configured reading part: ",part)
      return(part)
    }
    if (path=="dev/README.md") return("framework")
    if (grepl("/template[.]md$|^dev/(scripts|working)/",path)) return("reference")
    if (grepl("^dev/checkpoints/",path)) return("continuity")
    if (grepl("^dev/(goals|features)/",path)) return("intent")
    if (grepl("^dev/(architecture|schemas)/",path) || path=="dev/agentic-context.yml") return("architecture")
    if (grepl("^dev/decisions/",path)) return("decisions")
    if (path=="AGENTS.md" || grepl("^dev/(governance|workflows)/",path)) return("governance")
    "reference"
  }
  parts <- vapply(inventory,artifact_part,character(1))
  if (any(!parts %in% c(names(book_parts),"framework"))) stop("Configuration lacks a required reading part.")
  artifact_role <- function(path,part) {
    if (path %in% names(config$path_roles)) return(config$path_roles[[path]])
    if (grepl("/template[.]md$",path)) return("Template; not an accepted project decision")
    if (part=="continuity") return("Resumable/historical context; follow current owners")
    if (part=="experiments") return("Historical/experimental context; not standing authority")
    if (basename(path)=="README.md") return("Artifact convention or directory index")
    "Consult the source's explicit status; inclusion implies no acceptance or conformance"
  }
  csv_references <- list()
  sources <- inventory
  pages <- paste0("artifact-", tolower(gsub("[^A-Za-z0-9]+", "-",sources)),"-",
    vapply(sources,function(p) substr(paste(as.character(openssl::sha256(charToRaw(p))),collapse=""),1L,12L),character(1)))
  stopifnot(!anyDuplicated(pages))
  names(pages) <- sources
  navigation <- if(version3) spec_book_navigation(config,sources,parts,pages) else NULL
  roles <- vapply(seq_along(sources), function(i) artifact_role(sources[i], parts[i]), character(1))
  title_for <- function(path) {
    if (basename(path) == "README.md") {
      if (path == "dev/README.md") return("The artifact framework")
      return(paste(basename(dirname(path)), "artifact conventions"))
    }
    if (path == "dev/agentic-context.yml") return("Installed scaffold manifest")
    if (grepl("[.]csv$", path)) return("Claim-to-source evidence records")
    if (grepl("[.]R$", path)) return(paste("Developer source:", basename(path)))
    text <- readLines(file.path(root,path), warn = FALSE, encoding = "UTF-8")
    heading <- grep("^# ", text, value = TRUE)
    if (length(heading)) sub("^# ", "", heading[1]) else sub("[.][^.]+$", "", basename(path))
  }
  titles <- vapply(sources, title_for, character(1))
  html_escape <- function(x) {
    for (pair in list(c("&","&amp;"), c("<","&lt;"), c(">","&gt;"), c('"',"&quot;"), c("'","&#39;")))
      x <- gsub(pair[1], pair[2], x, fixed = TRUE)
    x
  }
  quoted <- function(x) as.character(jsonlite::toJSON(x, auto_unbox = TRUE))
  inputs <- unique(c(inventory, file.path("spec-book",spec_book_tree(file.path(root,"spec-book"))),
    if(!is.null(package_site)) package_site$path,
    if(file.exists(file.path(root,"DESCRIPTION"))) "DESCRIPTION"))
  before <- spec_book_hashes(root,inputs)
  book_files <- spec_book_tree(file.path(root,"spec-book"))
  for (p in book_files) {
    to <- file.path(stage,p); dir.create(dirname(to),recursive=TRUE,showWarnings=FALSE)
    stopifnot(file.copy(spec_book_within(root,file.path(root,"spec-book",p)),to))
  }
  for (path in inventory) {
    target <- file.path(stage, "sources", path)
    dir.create(dirname(target), recursive = TRUE, showWarnings = FALSE)
    stopifnot(file.copy(file.path(root,path), target), identical(spec_book_hash(target), before[[path]]))
  }
  known <- spec_book_git(root,c("ls-files","--cached","--others","--exclude-standard"))
  if (!length(known)) known <- spec_book_tree(root)
  known <- known[!grepl("^(docs|[.]git|spec-book)/",known) & file.exists(file.path(root,known))]
  reference_urls <- stats::setNames(as.list(paste0("references/",known,
    ifelse(grepl("[.]html?$",known,ignore.case=TRUE),".txt",""))),known)
  dir.create(file.path(stage,"reference-requests"))
  if(version2) dir.create(file.path(stage,"presentation-assessments"))
  metadata <- list(source_pages = stats::setNames(as.list(paste0(unname(pages), ".html")), sources),
    source_assets = stats::setNames(as.list(paste0("sources/",sources)),sources),
    source_snapshot_root = normalizePath(file.path(stage,"sources"),winslash="/"),
    repository_files = reference_urls,
    external_references = config$external_references,
    source_provenance = provenance,
    presentation_assessments_dir = if(version2) normalizePath(file.path(stage,"presentation-assessments"),winslash="/") else NULL,
    reference_requests_dir = normalizePath(file.path(stage,"reference-requests"),winslash="/"))
  jsonlite::write_json(metadata, file.path(stage, "_metadata.yml"), auto_unbox = TRUE, pretty = TRUE)
  qconfig <- yaml::yaml.load(paste(readLines(file.path(root,"spec-book/_quarto.yml"), encoding = "UTF-8"), collapse = "\n"))
  qconfig$filters <- as.list(qconfig$filters)
  site_key <- if(version3) "website" else "book"
  if(version3 && (!identical(qconfig$project$type,"website") || !is.list(qconfig$website)))
    stop("Presentation 3 needs its reviewed native website configuration.",call.=FALSE)
  qconfig[[site_key]]$title <- gsub("{{PROJECT}}",spec_book_project(root),qconfig[[site_key]]$title,fixed=TRUE)
  if(!is.null(package_site)) {
    existing <- qconfig$website$sidebar$header
    if(!is.null(existing) && (!is.character(existing) || length(existing)!=1L))
      stop("Pairing requires a text sidebar header; reconcile the existing header first.",call.=FALSE)
    back <- paste0('<a class="spec-package-site" href="',html_escape(package_site$href),'">',
      html_escape(package_site$label),'</a>')
    qconfig$website$sidebar$header <- paste(c(back,existing),collapse="\n\n")
  }
  chapters <- list("index.qmd", "review.qmd")
  if ("dev/README.md" %in% sources) chapters <- c(chapters,list(paste0(pages[["dev/README.md"]],".qmd")))
  for (part in names(book_parts)) {
    group <- which(parts == part)
    if (!length(group)) next
    preferred <- c("dev/goals/README.md", "dev/goals/project-purpose.md", "dev/goals/project-plan.md",
      "dev/features/README.md", "dev/architecture/README.md", "dev/architecture/design.md",
      "dev/decisions/README.md", "AGENTS.md", "dev/governance/README.md")
    group <- group[order(match(sources[group], preferred, nomatch = length(preferred) + 1L), sources[group])]
    if(version3) group <- navigation$ordered[[part]]
    part_page <- paste0("part-", part, ".qmd")
    part_info <- book_parts[[part]]
    part_info$why <- unlist(part_info$why,use.names=FALSE)
    orientation <- c(as.vector(rbind(part_info$why, "")), "## Questions for review", "",part_info$review)
    body <- c("---", paste0("title: ", quoted(part_info$title)), "---", "",
      if(version2) spec_book_guidance(orientation) else orientation,
      "", "## Documents in this part", "",
      if(version3) unlist(lapply(names(spec_book_reading_groups()),function(kind) {
        selected <- group[navigation$groups[group]==kind]
        if(!length(selected)) return(character())
        c(paste0("### ",spec_book_reading_groups()[[kind]]),"",
          paste0("- [",titles[selected],"](",unname(pages[selected]),".qmd)  -  ",roles[selected]),"")
      }),use.names=FALSE) else
        paste0("- [", titles[group], "](", unname(pages[group]), ".qmd)  -  ", roles[group]))
    writeLines(body, file.path(stage, part_page))
    chapters <- c(chapters, list(list(part = part_page,
      chapters = as.list(paste0(unname(pages[group]), ".qmd")))))
  }
  if(version3) {
    qconfig$website$sidebar$contents <- navigation$contents
    qconfig$website$`page-navigation` <- TRUE
    qconfig$project$render <- unlist(lapply(navigation$chapters,function(x)
      if(is.list(x)) c(x$part,unlist(x$chapters)) else x),use.names=FALSE)
  } else qconfig$book$chapters <- c(chapters,list("catalogue.qmd"))
  jsonlite::write_json(qconfig, file.path(stage, "_quarto.yml"), auto_unbox = TRUE, pretty = TRUE)
  for (i in seq_along(sources)) {
    path <- sources[i]
    intro <- if (path == "dev/README.md")
      "This source defines the artifact families that organize the rest of the book. Their separate responsibilities make intent, rationale, exact contracts, procedures, and evidence inspectable."
    else paste0("This document is read within the ",
      tolower(book_parts[[parts[i]]]$title), " part. The source below is reproduced in full; its explicit status and authority remain decisive.")
    # Book navigation uses renderer-owned HTML; Markdown links are owner-relative.
    info <- c("::: {.callout-note collapse=\"true\"}", "## Source snapshot and provenance", "",
      paste0("[", path, "](sources/", path, ")"), "",
      '<a href="catalogue.html#build-provenance">Build provenance</a> records the build revision and rendering context.', "",
      paste0("Working-tree change: ",
        if (!length(revision)) "unassessed" else if (path %in% dirty) "yes" else "no", ". SHA-256: ", before[[path]], "."),
      "Rendering does not change acceptance or verify implementation.", ":::")
    ext <- tolower(tools::file_ext(path))
    if (ext == "md") {
      body <- c("::: {.spec-source}",":::")
    } else if (ext == "csv") {
      data <- utils::read.csv(file.path(root,path), colClasses = "character", na.strings = NULL, check.names = FALSE)
      cell <- function(value) {
        label <- html_escape(value)
        if (value %in% sources) paste0("<a href='", pages[[value]], ".html'>", label, "</a>")
        else if (value %in% names(reference_urls)) {
          csv_references[[value]] <<- list(path=value,locator="",kind="table")
          paste0("<a href='",html_escape(reference_urls[[value]]),"'>",label,"</a>")
        } else label
      }
      body <- c("<div class='table-responsive'><table class='table table-striped'>",
        paste0("<thead><tr>", paste0("<th>", html_escape(names(data)), "</th>", collapse=""), "</tr></thead><tbody>"),
        vapply(seq_len(nrow(data)), function(j) paste0("<tr>", paste0("<td>",
          vapply(data[j,], cell, character(1)), "</td>", collapse=""), "</tr>"), character(1)),
        "</tbody></table></div>")
    } else if (ext %in% c("r","rmd","qmd","py","yml","yaml","json","txt","ttl","sql","xml","html","css","js","toml","bib","sh","ps1")) {
      text <- readLines(file.path(root,path),warn=FALSE,encoding="UTF-8")
      ticks <- lengths(regmatches(text,gregexpr("[\x60]+",text)))
      longest <- max(c(4L,nchar(unlist(regmatches(text,gregexpr("[\x60]+",text))))+1L))
      fence <- strrep(intToUtf8(96),longest)
      language <- if (ext %in% c("yml","yaml")) "yaml" else ext
      body <- c("Source displayed as reference text; not executed.", "", paste0(fence, language),
        text, fence)
    } else if (ext %in% c("png","jpg","jpeg","gif","webp","svg")) {
      body <- paste0("![Source image](sources/",path,")")
    } else {
      body <- c("Binary or non-text reference material is not executed or interpreted.",
        paste0("[Download the exact source snapshot](sources/",path,"). Size: ",
          file.info(file.path(root,path))$size," bytes."))
    }
    if(version2 && ext != "md") {
      if(startsWith(body[1],"Source displayed") || startsWith(body[1],"Binary or non-text")) {
        intro <- paste(intro,body[1]);body <- body[-1L]
      }
      body <- c("::::: {.spec-source-reference}","","::: {.spec-source-label}","Source content",":::","",body,"",":::::")
      if(version3) body <- spec_book_frame_reference(body,provenance[[path]])
    }
    context <- if(version2) spec_book_chapter_guidance(path,roles[i],intro,revision,dirty,before[[path]],provenance[[path]]) else
      c(paste0("**Role / authority:** ",roles[i]),"",intro,"",info)
    if(version3) context <- append(context,c("",
      paste0("**Reading group (declared):** ",spec_book_reading_groups()[[navigation$groups[i]]],
        ". This organizes reading; it does not establish origin or acceptance.")),after=2L)
    writeLines(c("---", paste0("title: ", quoted(titles[i])),
      paste0("source_path: ", path), "---", "",context,"",body),
      file.path(stage, paste0(pages[i], ".qmd")))
  }
  coverage <- data.frame(path = sources, title = titles, part = parts, role = roles,
    rendered = TRUE, page = paste0(unname(pages), ".html"),
    sha256 = unname(before[sources]), stringsAsFactors = FALSE)
  if(version3) coverage$reading_group <- unname(navigation$groups)
  search_text <- vapply(seq_along(sources), function(i) {
    headings <- if (grepl("[.]md$",sources[i],ignore.case=TRUE)) grep("^#{1,6} ", readLines(file.path(root,sources[i]), warn = FALSE,encoding="UTF-8"), value = TRUE) else character()
    tolower(paste(c(titles[i], sources[i], parts[i], roles[i],
      if(version3) spec_book_reading_groups()[[navigation$groups[i]]],headings), collapse = " "))
  }, character(1))
  rows <- vapply(seq_along(sources), function(i) paste0("<tr data-search='",
    html_escape(search_text[i]), "'><td><a href='", pages[i], ".html'>",
    html_escape(titles[i]), "</a><br><small>", html_escape(sources[i]),
    "</small></td><td>", html_escape(if (parts[i]=="framework") "Artifact framework" else book_parts[[parts[i]]]$title),
    "</td><td>",html_escape(paste(c(if(version3) spec_book_reading_groups()[[navigation$groups[i]]],roles[i]),collapse=" - ")), "</td></tr>"), character(1))
  build_context <- c(
    paste0("Base commit: ",if(length(revision)) revision else "unversioned snapshot","."),"",
    paste0("Renderer package: reproducibleai ",spec_book_version(),". Quarto: ",
      if(length(version)) paste(version,collapse=" ") else "unassessed","."),"",
    "[Build inputs](preview-inputs.json) record the included sources, working-tree changes, and exact hashes. Source pages retain their own checksums and working-tree states.","",
    "Build context and successful rendering do not establish source acceptance, implementation conformance, or scientific validity.")
  writeLines(c("---", 'title: "Artifact finder and coverage"', 'include-after-body: catalogue-filter.html', "---", "",
    if(version2) spec_book_guidance(c(
      "Every included development artifact has a rendered destination. Filter by title, file, engineering part, role/status description, or source heading. This finder works locally without fetching an index. It does not interpret requirement meaning.","",
      paste(nrow(coverage)-1L,"files under dev and AGENTS.md are included. Exclusions are listed below."))) else c(
      "Every included development artifact has a rendered destination. Filter by title, file, engineering part, role/status description, or source heading. This finder works locally without fetching an index. It does not interpret requirement meaning.","",
      paste(nrow(coverage)-1L,"files under dev and AGENTS.md are included. Exclusions are listed below.")), "",
    "<label for='artifact-filter'><strong>Find an artifact</strong></label>",
    "<input id='artifact-filter' type='search' class='form-control' placeholder='Try units, drift, proposed, migration, or a filename' aria-describedby='artifact-count'>",
    paste0("<p id='artifact-count' aria-live='polite'>", length(sources), " of ", length(sources), " artifacts shown</p>"),
    "<div class='table-responsive'><table id='artifact-catalogue' class='table table-striped'>",
    "<thead><tr><th>Artifact</th><th>Engineering part</th><th>Role / status context</th></tr></thead><tbody>",
    rows, "</tbody></table></div>", "", "## Exclusions", "",
    if(version2) spec_book_guidance(if(!length(inv$excluded)) "None." else paste0("- ",names(inv$excluded),": ",unlist(inv$excluded))) else
      if (!length(inv$excluded)) "None." else paste0("- ",names(inv$excluded),": ",unlist(inv$excluded)),
    "", "## Build provenance {#build-provenance}", "",
    if(version2) spec_book_guidance(build_context) else build_context), file.path(stage, "catalogue.qmd"))
  manifest <- list(base_commit = revision, selected_sources = sources,
    scope = "Included dev artifacts plus AGENTS, with explicit exclusions",
    acceptance = "Presentation only; source acceptance, implementation, and verification remain distinct",
    dirty_tracked_files = dirty, quarto_version = version,
    source_and_presentation_sha256 = as.list(before), coverage = coverage,
    external_links = "Not fetched or validated; local references bundled as exact snapshots",
    presentation_schema = config$schema_version, source_provenance = provenance,navigation=navigation,
    package_site=package_site[c("path","label","href")])
  jsonlite::write_json(manifest, file.path(stage, "preview-inputs.json"), auto_unbox = TRUE, pretty = TRUE)

  # Substitute only project presentation metadata in staged front matter.
  for (p in list.files(stage,pattern="[.]qmd$",full.names=TRUE)) {
    lines <- readLines(p,warn=FALSE,encoding="UTF-8")
    lines <- gsub("{{PROJECT}}",spec_book_project(root),lines,fixed=TRUE)
    if(version2 && basename(p) %in% c("index.qmd","review.qmd")) lines <- spec_book_frame_page(lines)
    if (length(lines) && lines[1]=="---") lines <- append(lines,
      paste0("request_key: ",tools::file_path_sans_ext(basename(p))),after=1L)
    writeLines(lines,p,useBytes=TRUE)
  }
  list(coverage=coverage,input_hashes=before,inventory=inventory,
    presentation_inventory=spec_book_tree(file.path(root,"spec-book")),excluded=inv$excluded,
    known_references=reference_urls,references=unname(csv_references),source_provenance=provenance,
    presentation_schema=config$schema_version,navigation=navigation,package_site=package_site)
}

spec_book_references <- function(root,stage,prepared) {
  paths <- list.files(file.path(stage,"reference-requests"),pattern="[.]json$",full.names=TRUE)
  requests <- c(prepared$references,unlist(lapply(paths,jsonlite::read_json),recursive=FALSE))
  seen <- character()
  external <- Filter(function(x) identical(x$kind,"external"),requests)
  local_requests <- Filter(function(x) !identical(x$kind,"external"),requests)
  for (request in local_requests) {
    path <- request$path
    if (!is.character(path) || length(path)!=1L || !path %in% names(prepared$known_references))
      stop("Invalid reference request.")
    input <- spec_book_within(root,file.path(root,path))
    if (!file.exists(input) || dir.exists(input)) stop("Referenced file is missing: ",path)
    ext <- tolower(tools::file_ext(path))
    if (ext %in% c("key","pem","p12") || basename(path) %in% c(".Renviron",".env"))
      stop("Refusing a credential-like reference attachment: ",path)
    if (!path %in% seen) {
      target <- file.path(stage,"_site",prepared$known_references[[path]])
      dir.create(dirname(target),recursive=TRUE,showWarnings=FALSE)
      digest <- spec_book_hash(input)
      stopifnot(file.copy(input,target),identical(digest,spec_book_hash(target)))
      prepared$input_hashes[[path]] <- digest
      seen <- c(seen,path)
    }
  }
  if (length(external)) {
    html_escape <- function(x) {
      for (pair in list(c("&","&amp;"),c("<","&lt;"),c(">","&gt;"),c('"',"&quot;"),c("'","&#39;")))
        x <- gsub(pair[1],pair[2],x,fixed=TRUE)
      x
    }
    records <- c("<!doctype html><html><head><meta charset='utf-8'><title>External source references</title></head><body>",
      "<h1>External source references</h1><p>This repository and book function independently. These relationships are not bundled, traversed, or validated. Missing sibling checkouts do not prevent building or checking this book.</p><p><a href='index.html'>Back to specification book</a></p>")
    for (ref in external) {
      if (!is.character(ref$id) || !grepl("^[a-z0-9-]+$",ref$id)) stop("Invalid external reference identifier.")
      if (!is.null(ref$url) && !grepl("^https?://",ref$url)) stop("External reference URLs must be HTTP(S).")
      records <- c(records,paste0("<section id='",ref$id,"'><h2>",html_escape(ref$key),"</h2><p>",html_escape(ref$note),"</p>",
        if (!is.null(ref$url)) paste0("<p><a href='",html_escape(ref$url),"'>Open declared external source</a></p>") else "<p>No verified hosted destination is supplied. The original locator is retained above; this source remains unassessed.</p>","</section>"))
    }
    writeLines(c(records,"</body></html>"),file.path(stage,"_site","external-references.html"))
  }
  prepared$references <- requests
  prepared$presentation_assessments <- spec_book_presentation_assessments(stage,prepared)
  # Include all reference bytes in source snapshots/provenance, never fetch them.
  info <- jsonlite::read_json(file.path(stage,"_site","preview-inputs.json"))
  info$source_and_presentation_sha256 <- as.list(prepared$input_hashes)
  info$references <- requests
  if(length(prepared$presentation_assessments)) info$presentation_assessments <- prepared$presentation_assessments
  jsonlite::write_json(info,file.path(stage,"_site","preview-inputs.json"),auto_unbox=TRUE,pretty=TRUE)
  prepared
}

spec_book_validate_links <- function(site,package_site=NULL) {
  html <- list.files(site, pattern = "\\.html$", recursive = TRUE, full.names = TRUE)
  ids <- lapply(html, function(p) xml2::xml_attr(xml2::xml_find_all(xml2::read_html(p), "//*[@id]"), "id"))
  names(ids) <- normalizePath(html, winslash = "/")
  checked <- 0L
  for (page in html) {
    doc <- xml2::read_html(page)
    urls <- xml2::xml_text(xml2::xml_find_all(doc, "//@href | //@src"))
    for (url in urls) {
      if (!nzchar(url) || url == "#") next
      if(!is.null(package_site) && identical(url,package_site$href)) {
        if(!file.exists(package_site$target) || dir.exists(package_site$target))
          stop("Configured package site is missing: ",package_site$path,call.=FALSE)
        checked <- checked+1L;next
      }
      if (grepl("^([A-Za-z][A-Za-z0-9+.-]*:|//)", url)) next
      parts <- strsplit(url, "#", fixed = TRUE)[[1]]
      path <- utils::URLdecode(sub("\\?.*$", "", parts[1]))
      target <- if (!nzchar(path)) page else file.path(dirname(page), path)
      if (!file.exists(target)) stop("Broken rendered local reference: ", url, " in ", page)
      if (length(parts) > 1L && nzchar(parts[2]) && grepl("\\.html$", target)) {
        key <- normalizePath(target, winslash = "/")
        if (!utils::URLdecode(parts[2]) %in% ids[[key]])
          stop("Missing rendered anchor: ", url, " in ", page)
      }
      checked <- checked + 1L
    }
  }
  list(rendered_html_pages=length(html),checked_local_references=checked,inputs_unchanged=TRUE)
}
