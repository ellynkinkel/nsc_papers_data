# Figure Variable Crosswalk

This note focuses on the recovered figure-source datasets that are most relevant to your modeling goal:

`f(timestamp, species, tissue, range) -> NSC concentration`

The main question here is:

- which recovered files actually contain `time`
- which contain `species`
- which contain `tissue`
- which contain `environment or salinity context`
- which contain `NSC concentration`
- which contain useful companion covariates like water potential, temperature, or traits

## Highest Relevance To Your Model

## Guo et al. 2020

Recovered source:
- [guo_2020_zenodo_files_archive.zip](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/guo_2020_zenodo_files_archive.zip)
- unpacked folder:
  - [unpacked/guo_2020](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/unpacked/guo_2020)

Most useful file:
- `data_NSC.Rdata`

Why it matters:
- This is the strongest recovered file for timestamp-style modeling because it contains actual observation timing, tissue-specific NSC values, and hydraulic/temperature covariates.

Key variables:
- `dt`
  - timestamp-like datetime
- `date`
  - calendar date
- `ShrubID` and `shrubid`
  - individual identity
- `l_ss`
  - leaf soluble sugars
- `l_st`
  - leaf starch
- `s_ss`
  - stem soluble sugars
- `s_st`
  - stem starch
- `tod.photo`, `tod.cond`
  - time-of-day indicators for photosynthesis and conductance measurements
- `pd_0` to `pd_10`
  - predawn water potential history / antecedent hydraulic state
- `maxT_0` to `maxT_7`
  - temperature history
- `pmaxT_1` to `pmaxT_7`
  - antecedent temperature summaries
- `rwc`, `qy_mean`, `sla.cm.g`
  - physiological covariates

What it can inform for your model:
- continuous time structure
- leaf vs stem tissue contrasts
- coupling between NSC and plant water status
- how antecedent stress shifts current NSC

Best use:
- strongest external template for a timestamp-aware NSC dataset
- especially valuable for priors on tissue-specific timing and covariate interactions

## Ramirez et al. 2024

Recovered source:
- [ramirez_2024_Traits_NSC_main.zip](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/ramirez_2024_Traits_NSC_main.zip)
- unpacked folder:
  - [unpacked/ramirez_2024](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/unpacked/ramirez_2024)

Most useful file:
- `NSC_trts_fastslow_clean.RData`

Contained data object:
- `trees_nsc_trts`

Key variables:
- `Species`
- `Family`
- `Genus`
- `Organ`
  - tissue/organ identity
- `Season`
  - repeated seasonal timing
- `Biome`
  - environmental context
- `Concen`
  - NSC concentration
- `H`
  - tree height
- `Leaf.habit`
  - evergreen vs deciduous
- `FS.1`, `FS.2`
  - fast-slow trait axes
- `leaf_area`, `LT`, `SLA`, `LDMC`, `Amass`, `SD`, `BD`, `LeafN`, `LeafP`, `LeafMg`, `LeafCa`
  - trait covariates

Why it matters:
- This is not a timestamp dataset, but it is excellent for partial pooling structure across organ, species, and environment.

What it can inform for your model:
- species-level variation
- tissue-level offsets
- environmental grouping terms
- trait-informed priors on baseline NSC differences

Best use:
- hierarchical structure and baseline priors
- not direct within-day curve shape

## Signori-Muller et al. 2021

Recovered source:
- [signori_muller_2021_data.xlsx](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/signori_muller_2021_data.xlsx)

Workbook sheets:
- `Citation`
- `Abreviation`
- `Data`

Why it matters:
- This is a paper-linked field dataset from ForestPlots.NET and is likely the source for the paper’s seasonal NSC and water-stress figures.

Expected useful content:
- species identity
- tissue identity
- site/environment context
- NSC measurements
- likely dry vs wet season structure

What it can inform for your model:
- predawn-style baseline thinking
- environmental context for soluble sugars vs starch balance
- tissue-level variation under moisture stress

Best use:
- stress-context priors
- seasonal baseline variation
- checking how field tree datasets organize tissue and site metadata

## Moderate Relevance

## Zhang et al. 2022

Recovered source:
- [zhang_2022_leaf_stem_root_trait_data.tab](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/zhang_2022_leaf_stem_root_trait_data.tab)

Observed variables:
- `Family`
- `Genus`
- `Speciesname`
- `Climate`
- `Treenumber`
- `DBH`
- `Latitude`
- `Longitude`
- `Altitude`

Why it matters:
- This is a useful environmental and species-trait context file, but it is not a timestamp NSC dataset.

What it can inform:
- species identity structure
- climate grouping
- tree-level metadata

Best use:
- context and cross-study comparison
- not direct priors on NSC dynamics

## Yoshikai et al. 2022

Recovered source:
- [yoshikai_2022_SEIB_mangrove_v1.0.0.zip](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/yoshikai_2022_SEIB_mangrove_v1.0.0.zip)

Useful input files:
- `Meteorological_data/jra55_out.csv`
- `parameter_mangrove.txt`
- `tide.txt`
- climate and CO2 input files

Why it matters:
- This is a model package rather than a direct NSC observation table.
- It matters for understanding salinity-linked hydraulic and growth simulation context.

What it can inform:
- environmental forcing structure
- salinity or tidal model context
- how a process model represents mangrove dynamics

Best use:
- conceptual support for dynamic environmental forcing
- not a direct NSC response table

## Lower Direct Relevance But Still Helpful Leads

## Davidson et al. 2021

Lead:
- [davidson_2021_carb_observatory.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/davidson_2021_carb_observatory.html)

Why it matters:
- likely contains interactive tissue-by-time data
- potentially useful if the observatory exposes downloadable values later

## He et al. 2020

Lead:
- [he_2020_geodata_portal.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/he_2020_geodata_portal.html)

Why it matters:
- likely contains organ-level drought-response data
- potentially useful for tissue-by-stress priors once the exact dataset is isolated

## Bottom Line For Your Model

If the question is which recovered sources are most useful for building priors for:

- `timestamp`
- `species`
- `tissue`
- `range`

then the ranking is:

1. `Guo 2020` for actual time-aware NSC plus hydraulic covariates
2. `Ramirez 2024` for species, tissue, and environmental structure
3. `Signori-Muller 2021` for field stress-context structure
4. `Zhang 2022` for species and climate metadata
5. `Yoshikai 2022` for dynamic environmental forcing context

## Practical Prior Translation

These sources suggest:

- use `Guo` to think about how time and stress covariates interact
- use `Ramirez` to think about how species and tissues should partially pool
- use `Signori-Muller` to think about predawn baselines and moisture context
- use `Yoshikai` and `Ahmed` to justify salinity/range as dynamic environmental modifiers
