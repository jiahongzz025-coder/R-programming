# County-level asthma prevalence and PM₂.₅

**Yuanpei 2024 · Statistical analysis in R**

How closely does asthma prevalence track fine particulate pollution across U.S. counties? The unadjusted regression uses **9,285 county-year observations from 2018–2020**. Each additional 1 µg/m³ of PM₂.₅ was associated with about **0.068 percentage points** higher asthma prevalence. PM₂.₅ alone explained only **1.6%** of the variation.

![County observations clustered around a gently rising fitted line, with substantial spread in asthma prevalence at similar PM₂.₅ levels](figures/asthma-pm25-fit.png)

The same counties can appear in multiple years. This pooled model describes an association at the county level. It cannot establish causation or estimate an individual's risk.

## Reproduce the baseline

From the repository root, run the following with base R. The [baseline script](analysis/baseline.R) reads the saved workspace into a separate environment and prints annual counts and the regression summary. It writes no files.

```sh
Rscript --vanilla analysis/baseline.R
```

The merged table contains 21,866 rows spanning 2015–2021. The fit excludes 12,581 rows missing either PM₂.₅ or asthma prevalence. The remaining rows cover 2018 (3,119), 2019 (3,098) and 2020 (3,068). The response is a proportion, so multiply the slope of 0.000676 by 100 to express it in percentage points.

## Explore the analysis

| Research step | Code and figures |
| --- | --- |
| Join county asthma, pollution and GDP records | [Data preparation](analysis/prepare-data.R) |
| Inspect the exposure distribution and outliers | [PM₂.₅ histogram](figures/pm25-histogram.png) · [Scatterplot](figures/asthma-pm25-scatter.png) |
| Explore nonlinear relationships with PM₂.₅, GDP and population | [Generalized additive model effects](figures/gam-effects.png) |
| Compare metro and nonmetro counties, examine interactions and account for repeated observations | [Original models and plots](analysis/models-and-plots.R) |

## Research files and limitations

- [Research workspace](data/research-workspace.RData) contains the merged table, intermediate objects and saved models. The [RStudio viewer snapshot](data/viewer-snapshot.RData) is retained separately for reference.
- The original scripts contain Chinese comments, package installation commands and local file paths. They document an interactive workflow. Rebuilding from raw files requires external inputs such as GDP.csv. Some later models reference PVR and model_time_trend, which the baseline does not require.
- [Session archive](analysis/archive/) preserves the console history and three recovered drafts. The population draft contains a full-width comma on line 11 and does not parse as saved.
