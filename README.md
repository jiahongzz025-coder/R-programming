# County-level analysis of PM₂.₅ exposure and adult asthma prevalence across the United States.

**r, epidemiology, public-health, air-pollution, statistical-analysis, regression**

Did counties with higher fine particulate pollution also have higher adult asthma prevalence? In this reanalysis, the adjusted association was positive in 2019 and 2020. The 2018 estimate was less precise than needed to distinguish it from zero.

[Original research paper (Word)](report/pm25-and-adult-asthma-prevalence.docx) · [Reanalysis summary (PDF)](report/county-asthma.pdf) · [Download estimates](report/estimates.csv) · [Review data sources and corrections](data/README.md)

![Adjusted percentage-point differences per additional microgram per cubic meter of PM2.5, with 95% confidence intervals for each year and both 2020 subgroups](figures/adjusted-estimates.png)

In 2020, an additional 1 µg/m³ of PM₂.₅ was associated with **0.026 percentage points** higher adult asthma prevalence (95% CI 0.011 to 0.042). Each county has equal weight. The results describe counties and cannot establish causation or individual risk.

## Analysis

- **Annual models** adjust for GDP, the overall social vulnerability percentile rank (PVR) and their interaction. Each year has its own linear regression.
- **2020 subgroup models** add population and split counties by 2023 Rural-Urban Continuum Codes. Both estimates are positive. Separate fits do not test whether the slopes differ.
- **Pooled baseline** uses 9,273 county-years with observed exposure and outcome. The unadjusted slope is +0.0677 percentage points per µg/m³ (R² = 0.0159). Counties recur across years, so the pooled fit is descriptive.

The models use complete cases. Conventional confidence intervals assume independent errors and do not account for spatial correlation, multiple comparisons or uncertainty in the interpolated ranks.

## Reproduce the results

Run from the repository root with R 4.4.1 or a compatible R installation with Cairo PNG support. The workflow runs offline with standard R packages and checks county-year uniqueness, sample counts and intervals before generating outputs.

```sh
Rscript --vanilla analysis/run.R
Rscript --vanilla analysis/baseline.R
```

[Prepare data](analysis/01-prepare.R) → [Fit models](analysis/02-models.R) → [Draw chart and report](analysis/03-report.R)

## How the reanalysis differs from the paper

The original workspace lacked the PVR column. I reconstructed it from CDC/ATSDR releases and removed state GDP totals mistakenly matched to four counties. The table compares PM₂.₅ slopes in percentage points per µg/m³, using the paper's results tables where the abstract differs. Exact original model inputs remain unavailable.

| Model | Manuscript tables | Reanalysis | Counties used |
| --- | ---: | ---: | ---: |
| 2018 | −0.0148 | −0.0075 | 3,043 |
| 2019 | +0.0917 | +0.0421 | 3,022 |
| 2020 | +0.0203 | +0.0260 | 2,995 |
| 2020 metro | +0.0294 | +0.0295 | 1,121 |
| 2020 nonmetro | +0.0335 | +0.0325 | 1,869 |

The largest discrepancy is in 2019, the year with interpolated PVR. The available files do not establish the cause of that difference.

## Original research archive

The historical [data preparation](analysis/prepare-data.R) and [exploratory models](analysis/models-and-plots.R) have English comments. The [archive](analysis/archive/) includes English comments in the scripts, session drafts and console history. The [original Chinese comments](https://github.com/jiahongzz025-coder/R-programming/tree/a775ba49f99cac17febb169cc49a9bba9b178e9f/analysis/archive) remain available in Git history. These scripts include machine-specific paths and installation commands. The archived population draft has a syntax error on line 11. Use the workflow above for the corrected estimates.

Original figures predate the corrections. Browse the [exposure histogram](figures/pm25-histogram.png), [scatterplot](figures/asthma-pm25-scatter.png), [unadjusted fit](figures/asthma-pm25-fit.png) and [generalized additive model](figures/gam-effects.png).
