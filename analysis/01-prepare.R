workspace <- new.env(parent = emptyenv())
load("data/research-workspace.RData", envir = workspace)
raw <- workspace$merged_data
key <- function(d) paste(d$CountyFIPS, d$Year, sep = "-")
audit <- read.csv("data/gdp-audit.csv", colClasses = c(CountyFIPS = "character"))
id <- key(raw)
stopifnot(all(grepl("^[0-9]{5}$", raw$CountyFIPS)), !anyNA(raw$Year),
          !anyDuplicated(key(audit)), nrow(audit) == 16,
          setequal(id[duplicated(id)], key(audit)))
# Only remove a state total if both GDP values and all other fields match the audit.
drop <- vapply(seq_len(nrow(audit)), function(i) {
  pair <- which(id == key(audit)[i])
  other <- setdiff(names(raw), "GDP")
  stopifnot(length(pair) == 2, nrow(unique(raw[pair, other])) == 1,
            setequal(raw$GDP[pair], c(audit$state_GDP[i], audit$county_GDP[i])))
  pair[raw$GDP[pair] == audit$state_GDP[i]]
}, integer(1))
clean <- raw[-drop, ]
stopifnot(!anyDuplicated(key(clean)), nrow(clean) == 21850)
svi <- read.csv("data/county-svi.csv", colClasses = c(CountyFIPS = "character"))
stopifnot(!anyDuplicated(key(svi)), all(svi$Year %in% c(2018, 2020)),
          all(is.na(svi$PVR) | (svi$PVR >= 0 & svi$PVR <= 1)))
study <- subset(clean, Year %in% 2018:2020)
rank_at <- function(y) svi$PVR[match(paste(study$CountyFIPS, y, sep = "-"), key(svi))]
study$PVR <- rank_at(study$Year)
mid <- study$Year == 2019
study$PVR[mid] <- ((rank_at(2018) + rank_at(2020)) / 2)[mid]
study$population <- as.numeric(gsub(",", "", study$population.y))
study$rucc <- study$Rural_Urban_Continuum_Code_2023
