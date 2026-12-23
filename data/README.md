# County data and validation

The starting point is the saved [research workspace](research-workspace.RData), specifically the merged_data table. The [viewer snapshot](viewer-snapshot.RData) remains available for reference. The scripts leave both intact. The original raw exports and the exact vulnerability vector used in the paper were unavailable in the repository.

## Sources

The manuscript identifies the agencies below. These links describe their data products. Only the two CDC/ATSDR vulnerability downloads below are confirmed source files for the reconstruction. The other variables come from the saved workspace, whose original release versions were not recorded here.

| Measure | Source and use |
| --- | --- |
| Adult asthma prevalence | [CDC asthma tracking](https://www.cdc.gov/environmental-health-tracking/php/data-research/asthma.html) · Stored as a proportion |
| Highest annual average PM₂.₅ | [CDC outdoor air quality tracking](https://www.cdc.gov/environmental-health-tracking/php/data-research/air-quality-outdoor.html) · Measured in µg/m³ |
| County GDP | [Bureau of Economic Analysis](https://www.bea.gov/data/gdp/gdp-by-county) · Saved GDP values with the corrections below |
| Population | [Census Bureau county estimates](https://www.census.gov/data/datasets/time-series/demo/popest/2020s-counties-total.html) · Uses `population.y` in the 2020 subgroup fits |
| Rurality | [USDA Rural-Urban Continuum Codes](https://ers.usda.gov/data-products/rural-urban-continuum-codes) · 2023 codes 1–3 for metro and 4–9 for nonmetro |
| Social vulnerability | [CDC/ATSDR national county ranks](#reconstructing-social-vulnerability) · 2018 and 2020 releases with an interpolated 2019 value |

## GDP audit

The local GDP.csv grouped counties under a state total after a blank line. Four state totals carried the same name and state as a county. The [audit file](gdp-audit.csv) records both GDP values and their original line numbers for Iowa (19095), New York (36061), Oklahoma (40109) and Utah (49049) for 2018–2021.

The preparation script requires exactly the audited duplicate keys and checks that the two rows agree everywhere except GDP. It removes the verified state total, retaining the county value. The full table goes from 21,866 to 21,850 rows. Within 2018–2020 the baseline goes from 9,285 to 9,273 observations (3,115, 3,094 and 3,064 by year). The original workspace is never overwritten.

## Reconstructing social vulnerability

Source: [CDC/ATSDR Social Vulnerability Index, U.S. county releases](https://www.atsdr.cdc.gov/place-health/php/svi/svi-data-documentation-download.html). The [small extract](county-svi.csv) stores five-character FIPS, release year and RPL_THEMES, the national overall percentile rank. The source sentinel −999 becomes missing. The 2019 estimate averages 2018 and 2020 only if both ranks exist. Index definitions changed between releases, so this midpoint is an approximation.

Nine study rows lack a valid rank. Rio Arriba has a missing 2018 rank, Valdez-Cordova lacks a 2020 match for interpolation, and the saved Wade Hampton and Shannon codes do not match either release. No geographic crosswalk or zero substitution was applied. Other exclusions reflect missing model variables.

To rebuild the extract, download the [2018 CSV](https://svi2.cdc.gov/webapi/Documents/download?year=2018&type=csv&category=states_counties&name=SVI_2018_US_COUNTY) and [2020 CSV](https://svi2.cdc.gov/webapi/Documents/download?year=2020&type=csv&category=states_counties&name=SVI_2020_US_COUNTY) and pass their paths in that order.

```sh
Rscript --vanilla data/extract-svi.R /path/to/2018.csv /path/to/2020.csv
```

| Release | Source CSV SHA-256 |
| --- | --- |
| 2018 | 1b5cfe7db1559b1928f492ef597dbd2b973ffd5b3c44160f156aea75cac26167 |
| 2020 | 96cad6a67f56fbbed8a1d04731027c6692143e9a086f129e3b4dcd9587b59482 |
