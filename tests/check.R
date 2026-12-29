source("R/analysis.R")
x <- read.csv("data/cohorts.csv", stringsAsFactors = FALSE)
same <- function(a, b) isTRUE(all.equal(as.numeric(a), as.numeric(b)))
stopifnot(same(frequency(x), 0.5), same(frequency(x, 0.5), 2/3),
          same(reporting_bounds(x), c(0.4, 0.6)),
          same(omit_sites(x)$frequency, c(136, 112, 128, 104) / 240))
# Reporting gaps affect the bounds but never the assessed denominator.
complete <- transform(x, unreported = 0)
stopifnot(same(reporting_bounds(complete), c(0.5, 0.5)))
fails <- function(expr) inherits(try(expr, silent = TRUE), "try-error")
stopifnot(fails(frequency(x, 0)), fails(frequency(x, 1.1)),
          fails(validate(transform(x, negative = -1))),
          fails(validate(transform(x, positive = NA_real_))),
          fails(validate(rbind(x, x[1, ]))))
cat("All checks passed.\n")
