# Keep this module free of package, network and filesystem setup.
read_cached_table <- function(path) {
  if (!file.exists(path)) return(NULL)
  value <- tryCatch(readRDS(path), error = function(e) NULL)
  if (!is.data.frame(value) || nrow(value) == 0L || !"SEQN" %in% names(value)) {
    warning("Invalid NHANES cache file: ", basename(path), call. = FALSE)
    return(NULL)
  }
  value
}

publish_cached_table <- function(value, path) {
  pending <- tempfile(pattern = ".pending-", tmpdir = dirname(path))
  on.exit(unlink(pending), add = TRUE)
  saveRDS(value, pending)
  if (is.null(read_cached_table(pending))) {
    stop("Downloaded table failed cache validation: ", basename(path), call. = FALSE)
  }
  if (!file.rename(pending, path)) {
    stop("Failed to publish cache: ", basename(path), call. = FALSE)
  }
  invisible(path)
}
