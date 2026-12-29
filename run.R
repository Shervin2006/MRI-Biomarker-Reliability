# Run from the repository root with Rscript run.R
source("R/analysis.R")
x <- read.csv("data/cohorts.csv", stringsAsFactors = FALSE)
validate(x)
dir.create("results", showWarnings = FALSE)
retained <- seq(1, 0.25, by = -0.05)
curve_data <- data.frame(retained = retained,
    frequency = vapply(retained, function(r) frequency(x, r), numeric(1)))
write.csv(curve_data, "results/selection.csv", row.names = FALSE)
write.csv(omit_sites(x), "results/site_influence.csv", row.names = FALSE)
write.csv(as.data.frame(t(reporting_bounds(x))), "results/bounds.csv", row.names = FALSE)
print(reporting_bounds(x))
print(omit_sites(x))
pdf("results/selection.pdf", width = 8, height = 5)
par(mar = c(5, 5, 4, 2), las = 1)
plot(100 * (1 - retained), 100 * curve_data$frequency, type = "o",
     pch = 16, col = "#086B65", lwd = 2, ylim = c(40, 90),
     main = "Selection changes the observed MRI sign frequency",
     xlab = "Negative scans excluded (%)", ylab = "Positive among assessed (%)")
abline(h = 100 * frequency(x), lty = 2, col = "grey50")
mtext("Synthetic counts, all positive scans retained", side = 3, cex = 0.85)
dev.off()
