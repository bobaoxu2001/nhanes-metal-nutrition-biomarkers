source("R/cache.R")

check_cache <- function() {
  root <- tempfile("cache-test-")
  dir.create(root)
  on.exit(unlink(root, recursive = TRUE), add = TRUE)
  path <- file.path(root, "sample.rds")
  stopifnot(is.null(read_cached_table(path)))
  writeLines("broken", path)
  stopifnot(is.null(suppressWarnings(read_cached_table(path))))

  valid <- data.frame(SEQN = 1:2)
  publish_cached_table(valid, path)
  for (invalid in list(data.frame(id = 1L), valid[0, ], NULL)) {
    error <- tryCatch(suppressWarnings(publish_cached_table(invalid, path)), error = identity)
    stopifnot(inherits(error, "error"), identical(read_cached_table(path), valid))
    stopifnot(identical(list.files(root, all.files = TRUE, no.. = TRUE), "sample.rds"))
  }
  publish_cached_table(valid[1, , drop = FALSE], path)
  stopifnot(nrow(read_cached_table(path)) == 1L)
}

check_cache()
cat("NHANES cache tests passed\n")
