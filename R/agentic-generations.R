agentic_supported_version <- function(x, allowed) {
  is.integer(x) && length(x) == 1L && !is.na(x) && x %in% allowed
}

# Static generation data preserves the old render inputs needed for comparison.
# Copier/Cruft provide this pattern; their runtimes and network update behavior
# are unnecessary for the bounded installed-asset, R-native contract here.
agentic_sha256 <- function(bytes) paste(as.character(openssl::sha256(bytes)), collapse = "")

agentic_raw_text <- function(bytes) {
  text <- rawToChar(bytes)
  Encoding(text) <- "UTF-8"
  text
}

agentic_text <- function(bytes) {
  if (any(bytes == as.raw(0))) stop("Scaffold content must be UTF-8 text, not binary.", call. = FALSE)
  text <- agentic_raw_text(bytes)
  if (is.na(iconv(text, from = "UTF-8", to = "UTF-8", sub = NA)))
    stop("Scaffold content must be valid UTF-8.", call. = FALSE)
  gsub("\r\n", "\n", text, fixed = TRUE)
}

agentic_bytes <- function(lines, crlf = FALSE) {
  if (!is.character(lines) || anyNA(lines)) stop("Candidate content must be character text.", call. = FALSE)
  text <- paste(lines, collapse = "\n")
  text <- gsub("\r\n", "\n", text, fixed = TRUE)
  if (nzchar(text) && !endsWith(text, "\n")) text <- paste0(text, "\n")
  if (crlf) text <- gsub("\n", "\r\n", text, fixed = TRUE)
  bytes <- charToRaw(enc2utf8(text)); agentic_text(bytes); bytes
}

agentic_read_bytes <- function(path) readBin(path, "raw", n = file.info(path)$size)

agentic_json <- function(x) as.character(jsonlite::toJSON(x, auto_unbox = TRUE, null = "null", digits = NA))

agentic_catalog_root <- function() {
  path <- system.file("agentic-context", package = "reproducibleai")
  if (!nzchar(path)) stop("Installed scaffold assets are unavailable.", call. = FALSE)
  path
}

agentic_generation_id <- function(payload) paste0("sha256-", agentic_sha256(charToRaw(enc2utf8(agentic_json(payload)))))

agentic_generation_load <- function(id = NULL) {
  root <- agentic_catalog_root()
  if (is.null(id)) id <- readLines(file.path(root, "current-generation"), warn = FALSE)[1]
  if (!is.character(id) || length(id) != 1L || is.na(id) || !grepl("^sha256-[a-f0-9]{64}$", id))
    stop("Invalid scaffold generation identifier.", call. = FALSE)
  path <- file.path(dirname(root), "seeds", paste0(sub("^sha256-", "", id), ".json"))
  if (!file.exists(path)) stop("Scaffold generation is unavailable locally: ", id, call. = FALSE)
  payload <- jsonlite::read_json(path)
  if (!agentic_supported_version(payload$schema_version, c(1L, 2L)) || !identical(payload$rendering_version, 1L) ||
      !is.list(payload$rendering) || !is.character(payload$rendering$base_route) ||
      !is.character(payload$rendering$r_package_route) ||
      !identical(agentic_generation_id(payload), id)) stop("Invalid or altered generation catalog.", call. = FALSE)
  for (path in names(payload$files)) {
    pieces <- strsplit(path, "/", fixed = TRUE)[[1]]
    if (!pieces[1] %in% c("base", "r-package")) stop("Unsupported generation profile.")
    agentic_update_relative(paste(pieces[-1], collapse = "/"))
  }
  agentic_region_catalog_validate(payload)
  list(id = id, payload = payload)
}

agentic_generation_files <- function(generation, profiles, repository) {
  if (!identical(generation$payload$standard_version, agentic_standard_version()))
    stop("Unsupported generation standard.", call. = FALSE)
  result <- list()
  for (profile in profiles) {
    prefix <- paste0(profile, "/")
    files <- names(generation$payload$files)
    for (name in files[startsWith(files, prefix)]) {
      path <- substring(name, nchar(prefix) + 1L)
      if (path %in% names(result)) stop("Generation profiles define conflicting paths.")
      text <- generation$payload$files[[name]]
      lines <- strsplit(text, "\n", fixed = TRUE)[[1]]
      rules <- generation$payload$rendering
      if (!is.list(rules)) stop("Generation rendering rules are unavailable.")
      lines <- gsub("{{REPOSITORY_NAME}}", basename(repository), lines, fixed = TRUE)
      route <- if ("r-package" %in% profiles) rules$r_package_route else rules$base_route
      result[[path]] <- agentic_bytes(gsub("{{PROFILE_ROUTES}}", route, lines, fixed = TRUE))
    }
  }
  if (anyDuplicated(tolower(names(result)))) stop("Case-colliding generation paths are not supported.")
  result
}

# Maintainer-only asset maintenance: snapshot deterministic templates, never a
# customer's owners. Existing generation files are immutable; only the pointer
# advances. Invoke explicitly after reviewing template changes (see workflow).
agentic_record_generation <- function(path = ".", region_templates = list(), activate = !length(region_templates)) {
  root <- agentic_context_root(path)
  templates <- file.path(root, "inst", "agentic-context", agentic_standard_version())
  if (!dir.exists(templates)) stop("Expected package source templates under inst/agentic-context.")
  files <- sort(list.files(templates, recursive = TRUE))
  files <- files[!dir.exists(file.path(templates, files))]
  contents <- stats::setNames(lapply(files, function(p) agentic_text(agentic_bytes(
    readLines(file.path(templates, p), warn = FALSE, encoding = "UTF-8")))), files)
  payload <- list(schema_version = 1L, standard_version = agentic_standard_version(),
    rendering_version = 1L, rendering = list(
      base_route = render_agentic_template("{{PROFILE_ROUTES}}", "generation", "base"),
      r_package_route = render_agentic_template("{{PROFILE_ROUTES}}", "generation", c("base", "r-package"))),
    files = contents)
  if (length(region_templates)) {
    agentic_update_named(region_templates, names(contents), "region_templates")
    payload$schema_version <- 2L
    payload$region_contract_version <- 1L
    payload$regions <- list()
    for (p in names(region_templates)) {
      payload$files[[p]] <- agentic_text(agentic_bytes(region_templates[[p]]))
      payload$regions[[p]] <- lapply(agentic_region_parse(charToRaw(payload$files[[p]]))$regions, `[[`, "kind")
    }
    agentic_region_catalog_validate(payload)
  }
  activate <- validate_flag(activate, "activate")
  id <- agentic_generation_id(payload)
  folder <- file.path(root, "inst", "seeds")
  dir.create(folder, recursive = TRUE, showWarnings = FALSE)
  destination <- file.path(folder, paste0(sub("^sha256-", "", id), ".json"))
  if (file.exists(destination)) {
    if (!identical(agentic_generation_id(jsonlite::read_json(destination)), id))
      stop("Refusing to overwrite an altered immutable generation.")
  } else jsonlite::write_json(payload, destination, auto_unbox = TRUE, pretty = TRUE)
  if (activate) writeLines(id, file.path(root, "inst", "agentic-context", "current-generation"), useBytes = TRUE)
  invisible(id)
}

agentic_update_relative <- function(path) {
  if (!is.character(path) || length(path) != 1L || is.na(path) ||
      !grepl("^(AGENTS[.]md|dev/[^[:cntrl:]]+)$", path) ||
      grepl("[:\\\\]", path) || any(strsplit(path, "/", fixed = TRUE)[[1]] %in% c("", ".", "..")))
    stop("Unsafe scaffold path: ", paste(path, collapse = ","), call. = FALSE)
  path
}

agentic_update_path <- function(root, path) {
  root <- normalizePath(root, winslash = "/", mustWork = TRUE)
  agentic_update_relative(path)
  literal <- paste0(root, "/", path)
  resolved <- spec_book_within(root, literal)
  if (!identical(tolower(resolved), tolower(literal)))
    stop("Linked scaffold paths are not permitted: ", path, call. = FALSE)
  cursor <- literal
  while (nchar(cursor) > nchar(root)) {
    link <- Sys.readlink(cursor)
    if (!is.na(link) && nzchar(link)) stop("Linked scaffold paths are not permitted: ", path, call. = FALSE)
    cursor <- dirname(cursor)
  }
  if (dir.exists(resolved)) stop("Expected a scaffold file, found a directory: ", path, call. = FALSE)
  resolved
}

agentic_manifest_read <- function(path) {
  if (!file.exists(path) || dir.exists(path)) stop("A scaffold manifest is required; use legacy migration for other layouts.", call. = FALSE)
  x <- yaml::yaml.load(agentic_text(agentic_read_bytes(path)), eval.expr = FALSE)
  if (!is.list(x) || !agentic_supported_version(x$schema_version, c(1L, 2L, 3L)))
    stop("Unsupported manifest schema; no update can be applied.", call. = FALSE)
  if (!is.character(x$standard_version) || length(x$standard_version) != 1L ||
      !is.list(x$seeded_files) || !length(x$seeded_files) || is.null(names(x$seeded_files)) ||
      anyDuplicated(tolower(names(x$seeded_files))) || !identical(x$hash_algorithm, "md5"))
    stop("Invalid scaffold manifest.", call. = FALSE)
  profiles <- unlist(x$profiles, use.names = FALSE)
  if (!identical(normalize_agentic_profiles(profiles), profiles)) stop("Invalid profile order or duplicate profiles.")
  for (name in names(x$seeded_files)) {
    agentic_update_relative(name)
    hash <- x$seeded_files[[name]]
    if (!is.character(hash) || length(hash) != 1L || !grepl("^[a-f0-9]{32}$", hash)) stop("Invalid legacy seed hash.")
  }
  if (x$schema_version %in% c(2L, 3L)) {
    if (!is.list(x$file_states) || anyDuplicated(tolower(names(x$file_states))) || !all(names(x$seeded_files) %in% names(x$file_states)) ||
        !is.character(x$update_status) || length(x$update_status) != 1L || !x$update_status %in% c("current", "partial"))
      stop("Invalid schema-2 generation state.", call. = FALSE)
    for (p in names(x$file_states)) {
      agentic_update_relative(p)
      state <- x$file_states[[p]]
      if (!is.list(state) || !is.character(state$disposition) || length(state$disposition) != 1L ||
          !state$disposition %in% c("adopted", "local_variation", "deferred", "unassessed"))
        stop("Invalid file update disposition.", call. = FALSE)
      if (!is.null(state$baseline_text_sha256) && (!is.character(state$baseline_text_sha256) ||
          length(state$baseline_text_sha256) != 1L || !grepl("^[a-f0-9]{64}$", state$baseline_text_sha256)))
        stop("Invalid baseline content identity.", call. = FALSE)
      if (state$disposition %in% c("adopted", "local_variation") &&
          (!is.character(state$baseline_generation) || length(state$baseline_generation) != 1L ||
           !grepl("^sha256-[a-f0-9]{64}$", state$baseline_generation) ||
           is.null(state$baseline_text_sha256) || !is.character(state$baseline_repository) ||
           length(state$baseline_repository) != 1L || !nzchar(state$baseline_repository)))
        stop("Adopted files require verified generation and rendering provenance.", call. = FALSE)
    }
    deferred <- any(vapply(x$file_states, function(s) s$disposition %in% c("deferred", "unassessed"), logical(1)))
    if (deferred && identical(x$update_status, "current")) stop("Manifest falsely declares a fully current scaffold.")
  }
  has_regions <- any(vapply(x$file_states, function(s) !is.null(s$regions), logical(1)))
  if (has_regions && !identical(x$schema_version, 3L)) stop("Region metadata requires manifest schema 3.")
  if (identical(x$schema_version, 3L)) agentic_region_manifest_validate(x)
  x
}

agentic_manifest_encode <- function(x) {
  # JSON is a YAML subset: one typed, deterministic text representation avoids
  # hand-written YAML parsing/quoting and preserves old schema-1 input support.
  x$profiles <- as.list(unlist(x$profiles, use.names = FALSE))
  x$seeded_files <- x$seeded_files[sort(names(x$seeded_files))]
  if (!is.null(x$file_states)) x$file_states <- x$file_states[sort(names(x$file_states))]
  as.character(jsonlite::toJSON(x, auto_unbox = TRUE, null = "null", pretty = TRUE, digits = NA))
}

agentic_seed_state <- function(bytes, generation, repository, disposition = "adopted", reason = "") {
  list(origin = "framework_seed", baseline_generation = generation,
    baseline_repository = repository, baseline_text_sha256 = agentic_sha256(charToRaw(agentic_text(bytes))),
    disposition = disposition, reason = reason, considered_generation = generation)
}

agentic_new_manifest <- function(expected, profiles) {
  generation <- agentic_generation_load()
  repository <- basename(dirname(expected$absolute[expected$target == "AGENTS.md"]))
  bytes <- agentic_generation_files(generation, profiles, repository)
  if (!setequal(names(bytes), expected$target)) stop("Refresh the generation catalog after changing templates.")
  for (i in seq_len(nrow(expected))) if (!identical(agentic_text(bytes[[expected$target[i]]]),
      agentic_text(agentic_bytes(expected$content[[i]])))) stop("Refresh the generation catalog after changing templates.")
  list(schema_version = 2L, standard_version = agentic_standard_version(),
    installed_by = "reproducibleai", package_version = spec_book_version(), hash_algorithm = "md5",
    generation_id = generation$id, target_generation = generation$id, update_status = "current",
    profiles = as.list(profiles), seeded_files = as.list(stats::setNames(
      vapply(expected$content, hash_text, character(1)), expected$target)),
    file_states = lapply(bytes, agentic_seed_state, generation = generation$id, repository = repository))
}
