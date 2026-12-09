#' Add an optional specification book to an existing scaffold
#'
#' Creates project-owned presentation files without replacing existing configured
#' files. Requires a structurally valid agentic-context scaffold. No requirements
#' are accepted and no document content is rewritten by setup.
#' @param path Repository root.
#' @param quiet Suppress progress messages.
#' @param presentation Presentation version (1, 2 or 3) for new setup. When omitted,
#'   preserve an existing configured version; new books default to version 1.
#'   An explicit different version requires reviewed adoption, never overwrite.
#' @return A list of created and preserved paths and a pkgdown navigation hint.
#' @export
use_spec_book <- function(path = ".", quiet = FALSE, presentation = 1L) {
  root <- agentic_context_root(path)
  quiet <- validate_flag(quiet, "quiet")
  if (!validate_agentic_context(root)$valid) stop("A valid agentic-context scaffold is required.", call. = FALSE)
  folder <- file.path(root, "spec-book")
  config <- file.path(folder, "book.json")
  spec_book_within(root, folder)
  if (dir.exists(folder) && length(list.files(folder, all.files = TRUE, no.. = TRUE)) && !file.exists(config))
    stop("Existing spec-book directory has no book.json; review/migrate it before setup.", call. = FALSE)
  explicit <- !missing(presentation)
  if (!is.numeric(presentation) || length(presentation) != 1L || is.na(presentation) || !presentation %in% c(1,2,3))
    stop("presentation must be 1, 2 or 3.",call.=FALSE)
  if (file.exists(config)) {
    existing <- spec_book_config(root)$schema_version
    if (explicit && presentation != existing) stop("Existing presentation differs; review/adopt an exact asset diff before changing it.",call.=FALSE)
    presentation <- existing
  }
  assets <- system.file("spec-book", as.character(presentation), package = "reproducibleai")
  if (!nzchar(assets)) stop("Specification book assets are unavailable.", call. = FALSE)
  files <- list.files(assets, recursive = TRUE, full.names = FALSE)
  targets <- file.path(folder, files)
  for (target in c(folder, targets, file.path(root, ".Rbuildignore"))) {
    spec_book_within(root, target)
    if (target %in% c(targets, file.path(root, ".Rbuildignore")) && dir.exists(target))
      stop("Expected a file, found a directory: ", target, call. = FALSE)
  }
  created <- character(); preserved <- character()
  for (i in seq_along(files)) {
    if (file.exists(targets[i])) { preserved <- c(preserved, file.path("spec-book", files[i])); next }
    dir.create(dirname(targets[i]), recursive = TRUE, showWarnings = FALSE)
    if (!file.copy(file.path(assets, files[i]), targets[i])) stop("Could not create: ", targets[i])
    created <- c(created, file.path("spec-book", files[i]))
  }
  ignore <- file.path(root, ".Rbuildignore")
  lines <- if (file.exists(ignore)) readLines(ignore, warn = FALSE, encoding = "UTF-8") else character()
  if (!"^spec-book$" %in% lines) {
    writeLines(c(lines, "^spec-book$"), ignore, useBytes = TRUE)
    created <- c(created, ".Rbuildignore (exclusion appended)")
  }
  if (!quiet) message("Specification book configured. Build with build_spec_book(); add pkgdown navigation to spec/index.html when ready.")
  list(path = root, created = created, preserved = preserved,
    navigation = list(text = "Specification", href = "spec/index.html"))
}

#' Build an owned specification-book output
#'
#' Stages project-owned presentation and source snapshots, renders with Quarto
#' code execution disabled, checks local links, then promotes only managed output.
#' Does not publish to a remote service or build the main pkgdown site.
#' @param path Repository root.
#' @param output Repository-relative output directory, normally `docs/spec`.
#' @param quarto Optional path to the Quarto executable. Otherwise use
#'   `REPRODUCIBLEAI_QUARTO` or PATH.
#' @param quiet Suppress progress messages.
#' @return A list containing output/index paths, coverage, and technical checks.
#' @details Build pkgdown first, then this book. Existing output must carry this
#'   tool's ownership manifest. Source, site-root, traversing, and escaping paths
#'   are refused. Staging/render failures leave previous output untouched.
#'   Source roles and status remain declared project judgments, not inferred
#'   acceptance. Raw HTML in included owner Markdown is displayed as code;
#'   local code/assets referenced outside the book are bundled as snapshots.
#'   Each repository's book is standalone. Outside-repository references are
#'   recorded without reading sibling checkouts or requiring their books.
#'   Presentation schema 2 adds Book guidance and read-only source-provenance
#'   framing. Schema 1 retains its prior layout. Rendering an unavailable or
#'   malformed provenance record reports unassessed context, not acceptance.
#'   Schema 3 adds grouped native navigation and whole-file framework framing.
#'   Declared navigation groups do not establish source origin or acceptance.
#'   An optional schema-3 `package_site` declaration adds a same-repository
#'   package-homepage backlink. Build that site first; its hash participates in
#'   book freshness. Without this declaration, no package site is required.
#' @export
build_spec_book <- function(path = ".", output = "docs/spec", quarto = NULL, quiet = FALSE) {
  root <- agentic_context_root(path)
  quiet <- validate_flag(quiet, "quiet")
  target <- spec_book_output(root, output)
  spec_book_owned(target, root)
  config <- spec_book_config(root)
  spec_book_dependencies(c("openssl", "xml2", "yaml"))
  quarto <- spec_book_quarto(quarto)
  version <- spec_book_quarto_version(quarto)
  stage <- tempfile("spec-book-stage-"); dir.create(stage)
  prepared <- spec_book_prepare(root, stage, config, version, output=output)
  if (!quiet) message("Rendering ", nrow(prepared$coverage), " specification artifacts...")
  spec_book_render(stage, quarto)
  prepared <- spec_book_references(root, stage, prepared)
  if (!identical(prepared$input_hashes, spec_book_hashes(root, names(prepared$input_hashes))))
    stop("Inputs changed during rendering; previous output was preserved.", call. = FALSE)
  if (!identical(prepared$inventory, spec_book_inventory(root, config)$included))
    stop("Source inventory changed during rendering; previous output was preserved.", call. = FALSE)
  if (!identical(prepared$presentation_inventory, spec_book_tree(file.path(root,"spec-book"))))
    stop("Presentation inventory changed during rendering; previous output was preserved.",call.=FALSE)
  site <- file.path(stage, "_site")
  checks <- spec_book_validate_links(site,prepared$package_site)
  checks$unbundled_external_references <- sum(vapply(prepared$references,
    function(x) identical(x$kind,"external"),logical(1)))
  manifest <- list(tool = "reproducibleai-spec-book", schema_version = 1L,
    project = spec_book_project(root), package_version = spec_book_version(),
    base_commit = spec_book_git(root, c("rev-parse", "HEAD")), quarto_version = version,
    inventory = as.list(prepared$inventory), excluded = prepared$excluded,
    input_hashes = as.list(prepared$input_hashes), references = prepared$references,
    coverage = prepared$coverage, checks = checks,
    presentation_schema = config$schema_version, source_provenance = prepared$source_provenance,
    presentation_assessments = prepared$presentation_assessments,
    navigation = prepared$navigation,
    package_site = prepared$package_site[c("path","label","href")],
    output_hashes = as.list(spec_book_hashes(site, spec_book_tree(site))))
  jsonlite::write_json(manifest, file.path(site, "spec-book-manifest.json"), auto_unbox = TRUE, pretty = TRUE)
  spec_book_promote(site, target, root)
  if (!quiet) message("Specification book: ", file.path(target, "index.html"))
  list(path = root, output = target, index = file.path(target, "index.html"),
    coverage = prepared$coverage, checks = checks)
}

#' Check specification-book freshness and output integrity
#'
#' Compares current source inventory, input/reference hashes, and rendered files
#' to the managed build manifest. Does not render or assess semantic correctness.
#' @param path Repository root.
#' @param output Repository-relative managed output directory.
#' @param strict Raise an error unless the result is fresh.
#' @return A list with status (`fresh`, `stale`, or `unassessed`), fresh (logical
#'   or NA), and a findings data frame. No scientific conformance is implied.
#' @export
check_spec_book <- function(path = ".", output = "docs/spec", strict = FALSE) {
  root <- agentic_context_root(path)
  strict <- validate_flag(strict, "strict")
  target <- spec_book_output(root, output)
  findings <- data.frame(code = character(), path = character(), message = character())
  add <- function(code, path, message) {
    findings[nrow(findings)+1L, ] <<- list(code, path, message)
  }
  manifest_path <- file.path(target, "spec-book-manifest.json")
  m <- spec_book_read_manifest(manifest_path)
  assessed <- spec_book_manifest_valid(m, root)
  if (!assessed) add("unassessed_manifest", "spec-book-manifest.json", "Missing, malformed, incompatible, or foreign manifest.")
  else {
    spec_book_dependencies("openssl")
    cfg <- tryCatch(spec_book_config(root), error = function(e) NULL)
    if (is.null(cfg)) add("configuration", "spec-book/book.json", "Current configuration is unavailable or invalid.")
    else if (!setequal(unlist(m$inventory, use.names = FALSE), spec_book_inventory(root, cfg)$included))
      add("inventory_changed", "dev/", "Source files were added, removed, excluded, or included.")
    if (!is.null(cfg)) {
      required <- c(spec_book_inventory(root,cfg)$included,
        file.path("spec-book",spec_book_tree(file.path(root,"spec-book"))),
        if(!is.null(cfg$package_site)) cfg$package_site$path,
        if (file.exists(file.path(root,"DESCRIPTION"))) "DESCRIPTION")
      if (!all(required %in% names(m$input_hashes)))
        add("manifest_coverage", "spec-book-manifest.json", "Input hash coverage is incomplete.")
    }
    if (!identical(m$package_version, spec_book_version()))
      add("renderer_version", "reproducibleai", "Renderer package version differs; review and rebuild.")
    for (name in names(m$input_hashes)) {
      safe <- tryCatch(spec_book_within(root, file.path(root, name)), error = function(e) NULL)
      if (is.null(safe) || !file.exists(safe) || dir.exists(safe) || !identical(spec_book_hash(safe), m$input_hashes[[name]]))
        add("input_changed", name, "Source, presentation, or referenced input is missing or changed.")
    }
    for (name in names(m$output_hashes)) {
      safe <- tryCatch(spec_book_within(target, file.path(target, name)), error = function(e) NULL)
      if (is.null(safe) || !file.exists(safe) || dir.exists(safe) || !identical(spec_book_hash(safe), m$output_hashes[[name]]))
        add("output_changed", name, "Rendered output is missing or modified.")
    }
  }
  status <- if (!assessed) "unassessed" else if (nrow(findings)) "stale" else "fresh"
  if (strict && status != "fresh") stop("Specification book is ", status, ".", call. = FALSE)
  list(path = root, output = target, status = status,
    fresh = if (!assessed) NA else status == "fresh", findings = findings)
}

spec_book_version <- function() as.character(utils::packageVersion("reproducibleai"))
spec_book_dependencies <- function(packages) {
  missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
  if (length(missing)) stop("Optional specification-book dependencies missing: ", paste(missing, collapse = ", "), call. = FALSE)
}
spec_book_hash <- function(path) {
  con <- file(path, "rb"); on.exit(close(con))
  paste(as.character(openssl::sha256(con)), collapse = "")
}
spec_book_hashes <- function(root, files) {
  stats::setNames(vapply(files, function(p) spec_book_hash(spec_book_within(root, file.path(root,p))), character(1)), files)
}
spec_book_tree <- function(root) {
  files <- list.files(root, all.files = TRUE, recursive = TRUE, full.names = FALSE)
  files[!dir.exists(file.path(root,files))]
}
spec_book_within <- function(root, path) {
  root <- normalizePath(root, winslash = "/", mustWork = TRUE)
  # Resolve existing ancestors too: normalizePath alone need not resolve a
  # symlink/junction above a not-yet-created output directory on Windows.
  tail <- character(); cursor <- path
  while (!file.exists(cursor) && !dir.exists(cursor)) {
    link <- Sys.readlink(cursor)
    if (!is.na(link) && nzchar(link)) stop("Dangling linked path is not permitted: ",path,call.=FALSE)
    parent <- dirname(cursor)
    if (identical(parent, cursor)) stop("Cannot resolve path: ", path, call. = FALSE)
    tail <- c(basename(cursor), tail); cursor <- parent
  }
  resolved <- normalizePath(cursor, winslash = "/", mustWork = TRUE)
  if (length(tail)) resolved <- paste(c(resolved, tail), collapse = "/")
  rel <- substring(resolved, nchar(root)+2L)
  if (!(tolower(resolved) == tolower(root) || startsWith(tolower(resolved), paste0(tolower(root),"/"))))
    stop("Path escapes the specified repository/output: ", path, call. = FALSE)
  if (any(strsplit(rel, "/", fixed = TRUE)[[1]] %in% c(".",".."))) stop("Path traversal is not permitted.", call. = FALSE)
  resolved
}
spec_book_output <- function(root, output) {
  output <- validate_scalar_character(output, "output")
  if (grepl("^([A-Za-z]:|[/\\\\])", output) || any(strsplit(gsub("\\\\","/",output),"/",fixed=TRUE)[[1]] %in% c(".","..")))
    stop("output must be a safe repository-relative directory.", call. = FALSE)
  out <- spec_book_within(root, file.path(root, output))
  rel <- tolower(substring(out,nchar(root)+2L))
  protected <- c("dev","spec-book","r","tests","inst","man","data","data-raw","vignettes",".git","docs")
  if (!nzchar(rel) || rel %in% protected || strsplit(rel,"/",fixed=TRUE)[[1]][1] %in% setdiff(protected,"docs"))
    stop("Refusing a source directory or site root as book output.", call. = FALSE)
  out
}
spec_book_manifest_valid <- function(m, root) {
  is.list(m) && identical(m$tool,"reproducibleai-spec-book") &&
    identical(m$schema_version,1L) && identical(m$project,spec_book_project(root)) &&
    is.list(m$input_hashes) && length(m$input_hashes)>0L &&
    is.list(m$output_hashes) && "index.html" %in% names(m$output_hashes) && is.list(m$inventory)
}
spec_book_owned <- function(target, root) {
  if (!dir.exists(target) && !file.exists(target)) return(invisible(TRUE))
  m <- spec_book_read_manifest(file.path(target,"spec-book-manifest.json"))
  if (!spec_book_manifest_valid(m,root)) stop("Refusing to replace unmanaged or foreign output: ",target,call.=FALSE)
  invisible(TRUE)
}
spec_book_read_manifest <- function(path) {
  if (!file.exists(path) || dir.exists(path)) return(NULL)
  suppressWarnings(tryCatch(jsonlite::read_json(path),error=function(e) NULL))
}
spec_book_project <- function(root) {
  desc <- file.path(root,"DESCRIPTION")
  if (file.exists(desc)) {
    name <- tryCatch(read.dcf(desc,fields="Package")[[1]],error=function(e) NA_character_)
    if (!is.na(name) && nzchar(name)) return(name)
  }
  basename(root)
}
spec_book_git <- function(root, args) {
  if (!nzchar(Sys.which("git"))) return(character())
  diagnostics <- tempfile("spec-book-git-")
  out <- suppressWarnings(system2("git", c("-C",shQuote(root),args),stdout=TRUE,stderr=diagnostics))
  if (!is.null(attr(out,"status"))) character() else out
}
spec_book_config <- function(root) {
  p <- spec_book_within(root,file.path(root,"spec-book","book.json"))
  cfg <- tryCatch(jsonlite::read_json(p),error=function(e) NULL)
  if (!is.list(cfg) || !agentic_supported_version(cfg$schema_version,c(1L,2L,3L)) || !is.list(cfg$parts) || !length(cfg$parts))
    stop("Missing or incompatible spec-book/book.json.",call.=FALSE)
  for (id in names(cfg$parts)) {
    part <- cfg$parts[[id]]
    if (!grepl("^[a-z][a-z0-9-]*$",id) || !is.character(part$title) || !length(part$why) || !is.character(part$review))
      stop("Invalid book reading part: ",id,call.=FALSE)
  }
  if(identical(cfg$schema_version,3L)) spec_book_validate_navigation(cfg)
  spec_book_package_site_config(cfg)
  cfg
}
spec_book_inventory <- function(root, config) {
  all <- sort(unique(c("AGENTS.md",file.path("dev",spec_book_tree(file.path(root,"dev"))))))
  git_files <- spec_book_git(root,c("ls-files","--cached","--others","--exclude-standard","--","AGENTS.md","dev"))
  is_git <- length(spec_book_git(root,c("rev-parse","--show-toplevel")))>0L
  included <- if (is_git) intersect(all,git_files) else all
  ignored <- setdiff(all,included)
  groups <- vapply(strsplit(ignored,"/",fixed=TRUE),function(x)
    if(length(x)>2L) paste0(paste(x[1:2],collapse="/"),"/") else paste(x,collapse="/"),character(1))
  counts <- table(groups)
  excluded <- if (length(counts)) stats::setNames(as.list(paste0("Ignored by repository Git policy (",as.integer(counts)," files)")),names(counts)) else list()
  for (p in names(config$exclude)) {
    if (!is.character(config$exclude[[p]]) || !nzchar(config$exclude[[p]])) stop("Exclusions need a reason.")
    included <- setdiff(included,p); excluded[[p]] <- config$exclude[[p]]
  }
  for (p in included) spec_book_within(root,file.path(root,p))
  list(included=sort(included),excluded=excluded)
}
spec_book_quarto <- function(quarto) {
  if (is.null(quarto)) {
    candidates <- c(Sys.getenv("REPRODUCIBLEAI_QUARTO"),Sys.which("quarto"),Sys.getenv("QUARTO_PATH"))
    if (.Platform$OS.type == "windows") candidates <- c(candidates,
      file.path(Sys.getenv("LOCALAPPDATA"),"Programs/Positron/resources/app/quarto/bin/quarto.exe"),
      file.path(Sys.getenv("ProgramFiles"),"Quarto/bin/quarto.exe"),
      file.path(Sys.getenv("LOCALAPPDATA"),"Programs/Quarto/bin/quarto.exe"))
    candidates <- unique(candidates[nzchar(candidates)])
    candidates <- vapply(candidates,function(x) if(dir.exists(x)) file.path(x,if(.Platform$OS.type=="windows") "quarto.exe" else "quarto") else x,character(1))
    found <- candidates[file.exists(candidates) & !dir.exists(candidates)]
    quarto <- if(length(found)) found[1] else ""
  }
  if (!is.character(quarto) || length(quarto)!=1L || !nzchar(quarto) || !file.exists(quarto))
    stop("Quarto is required for rendering; set quarto or REPRODUCIBLEAI_QUARTO. Nothing was installed.",call.=FALSE)
  quarto
}
spec_book_quarto_version <- function(quarto) {
  value <- system2(quarto,"--version",stdout=TRUE,stderr=TRUE)
  if (!is.null(attr(value,"status"))) stop("Quarto prerequisite check failed.")
  value
}
spec_book_render <- function(stage, quarto) {
  log <- file.path(stage,"render.log")
  status <- system2(quarto,c("render",shQuote(stage),"--to","html","--no-execute"),stdout=log,stderr=log)
  if (status != 0L) stop(paste(readLines(log,warn=FALSE),collapse="\n"),call.=FALSE)
}
spec_book_promote <- function(site, target, root) {
  # Every recursive cleanup target is an explicit validated sibling under this
  # repository, never a source directory, caller-computed root, or foreign tree.
  target <- spec_book_within(root,target); spec_book_owned(target,root)
  dir.create(dirname(target),recursive=TRUE,showWarnings=FALSE)
  candidate <- tempfile(paste0(basename(target),"-next-"),tmpdir=dirname(target))
  backup <- tempfile(paste0(basename(target),"-previous-"),tmpdir=dirname(target))
  spec_book_within(root,candidate); spec_book_within(root,backup)
  dir.create(candidate)
  on.exit({
    if (dir.exists(candidate)) {
      safe <- spec_book_within(root,candidate)
      if (!identical(dirname(safe),dirname(target)) || !startsWith(basename(safe),paste0(basename(target),"-next-")))
        stop("Unsafe candidate cleanup path.")
      unlink(safe,recursive=TRUE)
    }
  },add=TRUE)
  if (!all(file.copy(list.files(site,all.files=TRUE,full.names=TRUE,no..=TRUE),candidate,recursive=TRUE)))
    stop("Could not stage output promotion; prior output preserved.")
  existed <- dir.exists(target)
  if (existed && !file.rename(target,backup)) stop("Could not preserve prior output; promotion stopped.")
  if (!file.rename(candidate,target)) {
    if (existed && !file.rename(backup,target)) stop("Promotion failed; prior output remains at ",backup)
    stop("Promotion failed; prior output restored.")
  }
  if (existed) {
    safe <- spec_book_within(root,backup); spec_book_owned(safe,root)
    unlink(safe,recursive=TRUE)
  }
  invisible(target)
}
