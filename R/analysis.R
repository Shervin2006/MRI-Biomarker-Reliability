# Counts are invented. Each row represents a separate site.
validate <- function(x) {
  fields <- c("positive", "negative", "unreported")
  stopifnot(all(c("site", fields) %in% names(x)), nrow(x) >= 2,
            !anyNA(x$site), !anyDuplicated(x$site), all(nzchar(x$site)))
  for (v in x[fields]) {
    stopifnot(is.numeric(v), all(is.finite(v)), all(v >= 0), all(v == floor(v)))
  }
  stopifnot(all(x$positive + x$negative > 0))
}

# Retain all positive scans and a specified fraction of negative scans.
# Fractional counts represent expected totals under the sampling rule.
frequency <- function(x, retain = 1) {
  validate(x)
  stopifnot(is.numeric(retain), length(retain) == 1, is.finite(retain),
            retain > 0, retain <= 1)
  pos <- sum(x$positive)
  assessed <- pos + retain * sum(x$negative)
  pos / assessed
}

reporting_bounds <- function(x) {
  validate(x)
  pos <- sum(x$positive)
  unknown <- sum(x$unreported)
  total <- pos + sum(x$negative) + unknown
  c(lower = pos / total, upper = (pos + unknown) / total)
}

omit_sites <- function(x) {
  validate(x)
  stopifnot(nrow(x) >= 3)
  reduced <- vapply(seq_len(nrow(x)), function(i) frequency(x[-i, ]), numeric(1))
  data.frame(omitted = x$site, frequency = reduced,
             change_pp = 100 * (reduced - frequency(x)))
}
