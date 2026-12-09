# Pair only an explicitly configured same-repository package homepage. A parent
# link is validated against this exact target, never an arbitrary staging escape.
spec_book_package_site_config <- function(config) {
  value <- config$package_site
  if(is.null(value)) return(NULL)
  fail <- function() stop("Invalid package_site; use a same-repository HTML path and optional label in presentation 3.",call.=FALSE)
  if(!identical(config$schema_version,3L) || !is.list(value) ||
     anyDuplicated(names(value)) || !all(names(value) %in% c("path","label"))) fail()
  p <- value$path;label <- value$label
  if(!is.character(p) || length(p)!=1L || is.na(p) || !nzchar(p) ||
     grepl("(^/|[:\\\\?#]|(^|/)[.][.]?(/|$)|//)",p) || !grepl("[.]html?$",p,ignore.case=TRUE)) fail()
  if(is.null(label)) label <- "Package site"
  if(!is.character(label) || length(label)!=1L || is.na(label) || !nzchar(label)) fail()
  list(path=p,label=label)
}

spec_book_package_site <- function(root,config,output) {
  value <- spec_book_package_site_config(config)
  if(is.null(value)) return(NULL)
  p <- value$path;label <- value$label
  target <- spec_book_within(root,file.path(root,p))
  book <- spec_book_output(root,output)
  if(identical(target,book) || startsWith(tolower(target),paste0(tolower(book),"/")))
    stop("package_site must be outside the owned book output.",call.=FALSE)
  if(!file.exists(target) || dir.exists(target))
    stop("Build the configured package site first: ",p,call.=FALSE)
  from <- strsplit(substring(book,nchar(normalizePath(root,winslash="/"))+2L),"/",fixed=TRUE)[[1L]]
  to <- strsplit(p,"/",fixed=TRUE)[[1L]]
  common <- 0L
  while(common<min(length(from),length(to)) && from[common+1L]==to[common+1L]) common <- common+1L
  remaining <- if(common<length(to)) to[seq.int(common+1L,length(to))] else character()
  href <- paste(c(rep("..",length(from)-common),vapply(remaining,utils::URLencode,character(1),reserved=TRUE)),collapse="/")
  list(path=p,label=label,href=href,target=target)
}
