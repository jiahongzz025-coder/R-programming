# Optional refresh from the two CDC national county CSVs, in chronological order.
paths <- commandArgs(trailingOnly = TRUE)
stopifnot(length(paths) == 2)
ranks <- Map(function(path, year) {
  source <- read.csv(path, colClasses = "character", fileEncoding = "latin1")
  rank <- as.numeric(source$RPL_THEMES)
  rank[rank == -999] <- NA_real_
  stopifnot(all(grepl("^[0-9]{5}$", source$FIPS)), !anyDuplicated(source$FIPS),
            all(is.na(rank) | (rank >= 0 & rank <= 1)))
  data.frame(CountyFIPS = source$FIPS, Year = year, PVR = rank)
}, paths, c(2018, 2020))
write.csv(do.call(rbind, ranks), "data/county-svi.csv", row.names = FALSE)
