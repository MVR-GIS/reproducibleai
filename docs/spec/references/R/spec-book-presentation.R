# Read-only presentation evidence. Do not call the updater: its Git/application
# preflight is unrelated to whether an archived or incomplete spec can be read.
spec_book_source_provenance <- function(root, paths) {
  manifest <- tryCatch(agentic_manifest_read(file.path(root,"dev/agentic-context.yml")),error=identity)
  assess <- function(path) {
    result <- list(assessment="unclassified",summary="Source provenance unclassified; not recorded as seeded.",
      comparison="unassessed",origin="unclassified",whole_frame="none",
      recorded_disposition=NULL,reason="No seed record.",regions=list(),markers=list())
    if (inherits(manifest,"error")) {
      result$assessment <- "unassessed"; result$summary <- "Source provenance unassessed."
      result$reason <- conditionMessage(manifest); return(result)
    }
    if (!path %in% names(manifest$seeded_files)) return(result)
    bytes <- agentic_read_bytes(spec_book_within(root,file.path(root,path)))
    state <- manifest$file_states[[path]]
    same <- if (!is.null(state$baseline_text_sha256))
      identical(agentic_sha256(charToRaw(agentic_text(bytes))),state$baseline_text_sha256) else
        agentic_legacy_match(bytes,manifest$seeded_files[[path]])
    result$assessment <- "recorded"; result$comparison <- if(same) "matches" else "differs"
    result$recorded_disposition <- state$disposition
    result$recorded_origin <- state$origin
    # The updater preserves recorded_seed for a verified pre-schema-2 seed.
    # It is distinct from a retained local collision, even when both match.
    if(identical(state$origin,"framework_seed") ||
       (identical(state$origin,"recorded_seed") && !is.null(state$baseline_text_sha256) &&
        !is.null(state$baseline_generation))) result$origin <- "framework_seed"
    result$baseline_generation <- state$baseline_generation
    result$reason <- "Current text compared with the recorded upstream hash; this is not acceptance evidence."
    result$summary <- if(identical(state$origin,"local_with_framework_baseline"))
      "Source compared with a framework baseline; origin unclassified." else
        paste0(if(same) "Framework seed record" else "Framework-linked source", "; text ",if(same) "matches" else "differs from"," baseline.")
    if (is.null(state$regions)) {
      if(result$origin=="framework_seed") result$whole_frame <- if(same) "matches" else "local_changes"
      return(result)
    }
    if(!grepl("[.]md$",path,ignore.case=TRUE)) return(result)
    valid <- agentic_region_validate_files(root,stats::setNames(list(state),path))
    if (any(valid$level=="error")) {
      result$assessment <- "unassessed";result$summary <- "Region framing unassessed; full source retained."
      result$reason <- paste(valid$message,collapse="; ");return(result)
    }
    parsed <- agentic_region_parse(bytes)
    for (id in names(parsed$regions)) {
      region <- parsed$regions[[id]]; record <- state$regions[[id]]
      hash <- agentic_sha256(charToRaw(agentic_text(region$body)))
      comparison <- if(region$kind=="project") "not_applicable" else
        if(is.null(record$baseline_text_sha256)) "unassessed" else
          if(identical(hash,record$baseline_text_sha256)) "matches" else "differs"
      label <- if(region$kind=="project") "Declared project-specific source" else
        paste0("Declared framework-derived source; text ",
          if(comparison=="unassessed") "comparison unassessed" else paste(if(comparison=="matches") "matches" else "differs from","baseline"))
      result$regions[[id]] <- list(id=id,kind=region$kind,comparison=comparison,
        recorded_disposition=record$disposition,current_body_sha256=hash,label=label)
      result$markers <- c(result$markers,list(list(id=id,event="start"),list(id=id,event="end")))
    }
    result
  }
  stats::setNames(lapply(paths,function(path) tryCatch(assess(path),error=function(e)
    list(assessment="unassessed",summary="Source provenance unassessed.",comparison="unassessed",
      origin="unclassified",whole_frame="none",reason=conditionMessage(e),regions=list(),markers=list()))),paths)
}

spec_book_presentation_assessments <- function(stage, prepared) {
  files <- list.files(file.path(stage,"presentation-assessments"),pattern="[.]json$",full.names=TRUE)
  records <- lapply(files,jsonlite::read_json)
  expected <- if(identical(prepared$presentation_schema,3L)) names(prepared$source_provenance) else
    names(Filter(function(x) length(x$markers)>0L,prepared$source_provenance))
  for(path in expected) {
    found <- Filter(function(x) identical(x$path,path),records)
    allowed <- if(length(prepared$source_provenance[[path]]$markers)) c("framed","unassessed") else "unsegmented"
    if(length(found)!=1L || !isTRUE(found[[1]]$region_framing %in% allowed))
      stop("Presentation source framing was not assessed; review the project filter: ",path,call.=FALSE)
    if(identical(found[[1]]$region_framing,"framed")) {
      page <- prepared$coverage$page[prepared$coverage$path==path]
      html <- xml2::read_html(file.path(stage,"_site",page))
      ids <- xml2::xml_attr(xml2::xml_find_all(html,"//*[@data-region-id]"),"data-region-id")
      if(!identical(ids,names(prepared$source_provenance[[path]]$regions)))
        stop("Rendered region framing does not match assessed source: ",path,call.=FALSE)
    } else if(identical(found[[1]]$region_framing,"unassessed") &&
      (!is.character(found[[1]]$reason) || !nzchar(found[[1]]$reason)))
      stop("Unassessed region framing needs an explicit reason.",call.=FALSE)
    if(identical(prepared$presentation_schema,3L)) {
      expected_whole <- prepared$source_provenance[[path]]$whole_frame
      if(!identical(found[[1]]$whole_framing,expected_whole))
        stop("Whole-file framework framing was not assessed: ",path,call.=FALSE)
      html <- xml2::read_html(file.path(stage,"_site",prepared$coverage$page[prepared$coverage$path==path]))
      frames <- xml2::xml_find_all(html,"//*[@data-framework-framing]")
      if(length(frames)!=as.integer(expected_whole!="none") ||
         (length(frames) && !identical(xml2::xml_attr(frames,"data-framework-framing"),expected_whole)))
        stop("Rendered whole-file framing differs from its assessment: ",path,call.=FALSE)
    }
  }
  records
}

spec_book_framework_label <- function(frame) {
  if(identical(frame,"matches")) "Framework content" else
    "Framework-derived document \u00b7 contains local changes"
}

spec_book_frame_reference <- function(body,evidence) {
  if(is.null(evidence$whole_frame) || evidence$whole_frame=="none") return(body)
  c(paste0('::::: {.spec-framework-document data-framework-framing="',evidence$whole_frame,'"}'),"",
    '::: {.spec-source-label}',spec_book_framework_label(evidence$whole_frame),':::',"",body,"",':::::')
}

spec_book_guidance <- function(lines) {
  c('::::: {.callout-note .spec-book-guidance title="Book guidance"}',"",lines,"",":::::")
}

spec_book_frame_page <- function(lines) {
  end <- if(length(lines) && lines[1]=="---") which(lines=="---")[2L] else 0L
  if(is.na(end)) stop("Unclosed presentation front matter.")
  c(if(end) lines[seq_len(end)] else character(),"",
    spec_book_guidance(if(end < length(lines)) lines[seq.int(end+1L,length(lines))] else character()))
}

spec_book_chapter_guidance <- function(path, role, intro, revision, dirty, hash, evidence) {
  lines <- c(paste0("**Declared reading role:** ",role),"",intro,"",
    paste0("**Source:** [",path,"](sources/",path,")"),"",evidence$summary,
    "All source remains project-owned. Provenance does not establish acceptance, implementation, or overwrite permission.")
  if(evidence$assessment=="unassessed") lines <- c(lines,"",paste0("**Unassessed:** ",evidence$reason))
  # Renderer-owned HTML navigation avoids interpreting this book destination
  # as an owner-relative Markdown source link in existing versioned filters.
  details <- c("<details class=\"spec-book-details\">","<summary>Source details</summary>","",
    '<a href="catalogue.html#build-provenance">Build provenance</a> records the build revision and rendering context.',"",
    paste0("Working-tree change: ",
      if(!length(revision)) "unassessed" else if(path %in% dirty) "yes" else "no", "."),"",
    paste0("Source SHA-256: `",hash,"`."),"",
    paste0("Current baseline comparison: ",evidence$comparison,". Recorded disposition: ",
      if(is.null(evidence$recorded_disposition)) "unclassified" else evidence$recorded_disposition,"."))
  if(!is.null(evidence$baseline_generation)) details <- c(details,"",paste0("Recorded baseline generation: `",evidence$baseline_generation,"`."))
  for(r in evidence$regions) details <- c(details,"",paste0("- `",r$id,"`: ",r$kind,
    "; current comparison ",r$comparison,"; recorded disposition ",
    if(is.null(r$recorded_disposition)) "not applicable" else r$recorded_disposition,"."))
  spec_book_guidance(c(lines,"",details,"","</details>"))
}
