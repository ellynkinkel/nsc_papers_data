# Figure-to-Data Map

This note connects the recovered data/code artifacts to the figures in the papers where that connection can be made from the downloaded files.

The key distinction is:

- `exact` means the recovered archive clearly contains the data object and analysis script used for the figure family
- `strong` means the recovered file is almost certainly the underlying data source, even if the exact plotting step is not isolated
- `partial` means the archive is real and relevant, but the exact figure-generation step is not fully exposed

## Best-Resolved Cases

## Ramirez et al. 2024

Paper:
- [ramirez_2024_non_structural_carbohydrate_concentrations](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/ramirez_2024_non_structural_carbohydrate_concentrations)

Recovered files:
- [ramirez_2024_Traits_NSC_main.zip](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/ramirez_2024_Traits_NSC_main.zip)
- unpacked folder:
  - [unpacked/ramirez_2024](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/unpacked/ramirez_2024)

Core data objects:
- `NSC_trts_fastslow_clean.RData`
- `NSC_trts_fastslow_original.RData`

What is inside:
- `trees_nsc_trts`: 1112 rows x 24 columns
- organ, biome, season, species, height, leaf habit, trait values, and NSC concentration
- `phy`: phylogeny used in the hierarchical models

Most likely figure mapping:

- `Figure 1` PCA of plant functional traits across biomes
  - data source: `NSC_trts_fastslow_clean.RData`
  - script: `01_FullTraits_plusPCA.R`
  - confidence: `exact`

- `Figure 2` estimated NSC concentrations in roots, stems, branches, and leaves across biomes
  - data source: `NSC_trts_fastslow_clean.RData`
  - scripts:
    - `02_NSC_brms_roots_FSbiome.R`
    - `02_NSC_brms_stems_FSbiome.R`
    - `02_NSC_brms_branches_FSbiome.R`
    - `02_NSC_brms_leaves_FSbiome.R`
  - confidence: `exact`

- `Figure 4` influence of fast-slow traits, biomes, and leaf habit on NSC across organs
  - data source: `NSC_trts_fastslow_clean.RData`
  - scripts: same `02_*_FSbiome.R` set
  - confidence: `strong`

- `Figure 5` interactive effects of fast-slow PC1 and biome on leaf NSC
  - data source: `NSC_trts_fastslow_clean.RData`
  - script: `02_NSC_brms_leaves_FSbiome.R`
  - confidence: `strong`

Practical takeaway:
- This is one of the cleanest figure-to-data recoveries in the library.
- The archive includes both the curated analysis dataset and the organ-specific model scripts.

## Guo et al. 2020

Paper:
- [guo_2020_non_structural_carbohydrate_dynamics](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/guo_2020_non_structural_carbohydrate_dynamics)

Recovered files:
- [guo_2020_zenodo_files_archive.zip](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/guo_2020_zenodo_files_archive.zip)
- unpacked folder:
  - [unpacked/guo_2020](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/unpacked/guo_2020)

Core data objects:
- `data_NSC.Rdata`
- `data_predawn.Rdata`
- `data_allometry.Rdata`

What is inside:
- `data_NSC`: 426 rows x 98 columns
  - includes leaf and stem sugar/starch variables, predawn water potential histories, temperature histories, and other covariates
- `data_predawn`: 592 rows x 14 columns
  - predawn water potential time series
- `data_allometry`: 473 rows x 9 columns
  - stem and leaf mass / allometry data

Most likely figure mapping:

- main NSC time-series and model figures
  - data source: `data_NSC.Rdata`
  - script family:
    - `mod_NSC.R`
    - `bugs_NSC.R`
  - confidence: `exact`

- figures involving predawn water potential or gap-filled predawn series
  - data source: `data_predawn.Rdata`
  - script family:
    - `mod_predawn.R`
    - `bugs_predawn.R`
  - confidence: `exact`

- figures or methods involving shrub allometry and biomass scaling
  - data source: `data_allometry.Rdata`
  - script family:
    - `mod_allometry.R`
    - `jags_allometry.R`
  - confidence: `exact`

Practical takeaway:
- This archive contains the actual model inputs behind the paper, not just code.
- Even without isolated plotting scripts, the figure-generating data objects are clearly present.

## Signori-Muller et al. 2021

Paper:
- [signori_muller_2021_non_structural_carbohydrates_mediate](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/signori_muller_2021_non_structural_carbohydrates_mediate)

Recovered files:
- [signori_muller_2021_data.xlsx](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/signori_muller_2021_data.xlsx)

Workbook structure:
- sheet `Citation`
- sheet `Abreviation`
- sheet `Data`

Most likely figure mapping:

- all main empirical figures in the article
  - data source: workbook sheet `Data`
  - supporting metadata: `Citation` and `Abreviation`
  - confidence: `strong`

Practical takeaway:
- This is a publication-linked data package from ForestPlots.NET.
- The `Data` sheet is the most likely source behind the paper’s plots.

## Zhang et al. 2022

Paper:
- [zhang_2022_non_structural_carbohydrates_and](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/zhang_2022_non_structural_carbohydrates_and)

Recovered files:
- [zhang_2022_leaf_stem_root_trait_data.tab](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/zhang_2022_leaf_stem_root_trait_data.tab)
- [zhang_2022_leaf_stem_root_trait_data_v1.tab](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/zhang_2022_leaf_stem_root_trait_data_v1.tab)

Observed columns:
- `Family`
- `Genus`
- `Speciesname`
- `Climate`
- `Treenumber`
- `DBH`
- `Latitude`
- `Longitude`
- `Altitude`

Most likely figure mapping:
- trait summaries and the paper’s tabular/descriptive outputs
  - data source: the `.tab` dataset
  - confidence: `strong`

Practical takeaway:
- This is a direct repository dataset tied to the paper.
- The paper has no main figures, but the dataset is clearly the source behind the published trait data.

## Useful But More Indirect

## Yoshikai et al. 2022

Paper:
- [yoshikai_2022_predicting_mangrove_forest](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/yoshikai_2022_predicting_mangrove_forest)

Recovered files:
- [yoshikai_2022_SEIB_mangrove_v1.0.0.zip](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/yoshikai_2022_SEIB_mangrove_v1.0.0.zip)
- unpacked folder:
  - [unpacked/yoshikai_2022](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/unpacked/yoshikai_2022)

What is inside:
- model source code
- `Model_description_150603.pdf`
- parameter files
- meteorological inputs
- tide and climate inputs
- example/model input datasets such as:
  - `Meteorological_data/jra55_out.csv`
  - `climate_pasoh(1901_2013).txt`
  - `parameter_mangrove.txt`
  - `tide.txt`

Most likely figure mapping:
- simulation-based figures in the paper
  - data source: model inputs plus generated outputs from this code base
  - confidence: `partial`

Practical takeaway:
- This is the real publication-linked code archive.
- It is enough to reproduce the model workflow, but not all figure-ready output tables are pre-packaged as simple CSVs.

## Partial Or Lead-Only Cases

## Davidson et al. 2021

Paper:
- [davidson_2021_no_time_to](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/davidson_2021_no_time_to)

Lead found:
- [davidson_2021_carb_observatory.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/davidson_2021_carb_observatory.html)

Interpretation:
- The carbohydrate observatory site is a strong lead to figure-source data.
- I did not recover a downloadable table bundle in this pass.

Confidence:
- `partial`

## He et al. 2020

Paper:
- [he_2020_patterns_in_nonstructural](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/he_2020_patterns_in_nonstructural)

Lead found:
- [he_2020_geodata_portal.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/he_2020_geodata_portal.html)

Interpretation:
- The paper points to a real data portal, but the specific paper dataset was not isolated from the portal in this pass.

Confidence:
- `partial`

## Ahmed et al. 2023

Paper:
- [ahmed_2023_mangrove_tree_growth](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/ahmed_2023_mangrove_tree_growth)

Interpretation:
- The paper says data are shared with the manuscript and that supplementary data exist online at the article DOI.
- I did not recover a machine-readable standalone data file here.

Confidence:
- `partial`

## Mo et al. 2020

Paper:
- [mo_2020_leaf_nonstructural_carbohydrate](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/mo_2020_leaf_nonstructural_carbohydrate)

Lead found:
- [mo_2020_dryad_landing.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/mo_2020_dryad_landing.html)

Interpretation:
- There is strong evidence the paper has archived data and an appendix data file.
- I did not resolve the archive to a clean downloadable file in this pass.

Confidence:
- `partial`

## Peltier et al. 2021

Paper:
- [peltier_2021_temporal_controls_on](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/peltier_2021_temporal_controls_on)

Interpretation:
- The paper clearly exposes supplementary tables and model code through Tree Physiology Online.
- I did not recover a standalone raw-data bundle in this pass.

Confidence:
- `partial`

## No Public Figure-Source Archive Found

- [gersony_2020_leaf_carbon_export](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/gersony_2020_leaf_carbon_export)
- [tixier_2018_diurnal_variation_in](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/tixier_2018_diurnal_variation_in)
- [blumstein_2024_nonstructural_carbohydrate_dynamics](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/blumstein_2024_nonstructural_carbohydrate_dynamics)
- [hartmann_2016_understanding_the_roles](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/hartmann_2016_understanding_the_roles)

## Highest-Reuse Targets

If you want to rebuild figures or reuse variables for modeling, the best recovered sources are:

1. `Ramirez 2024`
2. `Guo 2020`
3. `Signori-Muller 2021`
4. `Zhang 2022`
5. `Yoshikai 2022`

## Best Next Step

The next high-value step would be to create a second file that maps:

- `paper figure`
- `likely source file`
- `key variables`
- `relevance to your NSC timestamp model`

For `Ramirez` and `Guo`, that can be done pretty concretely from the recovered archives.
