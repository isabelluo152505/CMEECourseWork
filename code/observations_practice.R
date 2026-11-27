read_observations <- function(path) {
  observations <- read.csv(
    path,
    colClasses = "character", na.strings = "", check.names = FALSE
  )

  if (length(names(observations)) != 3) {
    stop(paste(path, "must have exactly three columns"))
  }

  if (!all(names(observations) == c("site", "date", "count"))) {
    stop(paste(path, "must have columns site,date,count in that order"))
  }

  for (site in observations$site) {
    if (is.na(site)) {
      stop(paste(path, "contains a missing site"))
    }
  }

  for (date in observations$date) {
    if (is.na(date)) {
      stop(paste(path, "contains a missing date"))
    }
  }

  for (count in observations$count) {
    if (is.na(count)) {
      next
    }

    if (!grepl("^(0|[1-9][0-9]*)$", count)) {
      stop(paste(path,
                 "count must be empty or a non-negative integer; found",
                 count))
    }
  }

  observations$count <- as.integer(observations$count)

  return(observations)
}


summarise_observations <- function(data) {
  data <- unique(data)

  totals <- numeric(0)
  missing_counts <- numeric(0)

  for (site in unique(data$site)) {
    counts <- data$count[data$site == site]

    if (all(is.na(counts))) {
      total_known <- NA
    } else {
      total_known <- sum(counts, na.rm = TRUE)
    }

    missing_count <- sum(is.na(counts))

    totals <- c(totals, total_known)
    missing_counts <- c(missing_counts, missing_count)
  }

  result <- data.frame(
    site = unique(data$site),
    total_known = totals,
    missing_count = missing_counts
  )

  return(result)
}


observations <- read_observations("data/bootcamp_observations.csv")

str(observations)
print(observations)

site_summary <- summarise_observations(observations)
print(site_summary)


boundary_observations <- read_observations(
  "data/bootcamp_observations_boundary.csv"
)

boundary_summary <- summarise_observations(boundary_observations)
print(boundary_summary)


A <- site_summary[site_summary$site == "A", ]

stopifnot(
  nrow(A) == 1,
  A$total_known == 2,
  A$missing_count == 1
)


B <- site_summary[site_summary$site == "B", ]

stopifnot(
  nrow(B) == 1,
  B$total_known == 0,
  B$missing_count == 0
)


C <- boundary_summary[boundary_summary$site == "C", ]

stopifnot(
  nrow(C) == 1,
  is.na(C$total_known),
  C$missing_count == 2
)


D <- boundary_summary[boundary_summary$site == "D", ]

stopifnot(
  nrow(D) == 1,
  D$total_known == 0,
  D$missing_count == 0
)


plot_sites <- c(
  site_summary$site,
  boundary_summary$site
)

plot_totals <- c(
  site_summary$total_known,
  boundary_summary$total_known
)

dir.create("results", showWarnings = FALSE)

png(
  "results/observations_known_totals.png",
  width = 900,
  height = 600
)

barplot(
  plot_totals,
  names.arg = plot_sites,
  xlab = "Site",
  ylab = "Total known count",
  sub = "C: NA (2 records with missing counts)"
)

dev.off()
