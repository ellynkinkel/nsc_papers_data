# Figure Data Source Inventory

This inventory tracks whether I could find the underlying data behind the papers that currently have extracted figures in the reading system.

The goal was to hunt for the actual figure-generating data in:

- public repositories
- supplementary files
- code archives
- data availability statements
- cited external datasets

When data were recoverable, I downloaded them into:

[figure_data_sources](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources)

## Summary

### Recovered Directly

- Signori-Muller et al. 2021
- Guo et al. 2020
- Ramirez et al. 2024
- Yoshikai et al. 2022
- Zhang et al. 2022

### Located But Not Fully Recovered As A Clean Standalone Dataset

- Ahmed et al. 2023
- Davidson et al. 2021
- He et al. 2020
- Mo et al. 2020
- Peltier et al. 2021

### No Public Figure-Source Dataset Located In This Pass

- Blumstein et al. 2024
- Gersony et al. 2020
- Hartmann and Trumbore 2016
- Tixier et al. 2018

## Paper-by-Paper Notes

## Ahmed et al. 2023

Paper:
- [ahmed_2023_mangrove_tree_growth](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/ahmed_2023_mangrove_tree_growth)

What I found:
- The local PDF says `Data availability: Data is shared with the manuscript`.
- It also says `Supplementary data to this article can be found online at https://doi.org/10.1016/j.foreco.2023.120954`.

Interpretation:
- This strongly suggests there are supplementary materials attached at the publisher page.
- I did not recover a separate machine-readable data file in this pass.

Best current status:
- supplementary-data lead found
- no standalone dataset file recovered locally

## Blumstein et al. 2024

Paper:
- [blumstein_2024_nonstructural_carbohydrate_dynamics](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/blumstein_2024_nonstructural_carbohydrate_dynamics)

What I found:
- The local PDF says: `All data are available in the main text or the Supporting Information.`

Interpretation:
- There may not be a separate repository.
- The figure data are likely embedded in the article and supporting information rather than deposited as a standalone dataset.

Best current status:
- no separate public repository located
- likely recoverable only through article/supporting-information extraction

## Davidson et al. 2021

Paper:
- [davidson_2021_no_time_to](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/davidson_2021_no_time_to)

What I found:
- Search results point to a dedicated interactive site: [CA Carbohydrate Observatory](https://zlab-carb-observatory.herokuapp.com/).
- I saved the site landing page locally:
  - [davidson_2021_carb_observatory.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/davidson_2021_carb_observatory.html)

Interpretation:
- This is a strong lead for figure-source data.
- In this pass I did not extract a packaged CSV or xlsx from the app itself.

Best current status:
- interactive data site located
- no bulk download recovered yet

## Gersony et al. 2020

Paper:
- [gersony_2020_leaf_carbon_export](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/gersony_2020_leaf_carbon_export)

What I found:
- The local PDF lists only supplemental materials:
  - `Supplemental Figure S1`
  - `Supplemental Table S1`
  - `Supplemental Materials and Methods`

Interpretation:
- I did not find a public repository or downloadable raw dataset.
- The paper appears to provide supplemental support materials, but not a standalone figure-data archive.

Best current status:
- supplement-only lead
- no public raw data located

## Guo et al. 2020

Paper:
- [guo_2020_non_structural_carbohydrate_dynamics](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/guo_2020_non_structural_carbohydrate_dynamics)

What I found:
- The local PDF explicitly states: `The model code and associated data are hosted on Zenodo (https://doi.org/10.5281/zenodo.3647619).`
- I saved the Zenodo landing page locally:
  - [guo_2020_zenodo_landing.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/guo_2020_zenodo_landing.html)
- I downloaded the full archive:
  - [guo_2020_zenodo_files_archive.zip](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/guo_2020_zenodo_files_archive.zip)

What is in the archive:
- `data_NSC.Rdata`
- `data_predawn.Rdata`
- `data_allometry.Rdata`
- model scripts such as `mod_NSC.R`, `bugs_NSC.R`

Interpretation:
- This is one of the best recovered figure-data sources in the library.
- It likely contains the actual data objects used for the NSC modeling and figure generation.

Best current status:
- direct dataset recovered
- figure-source inputs likely available in archive

## Hartmann and Trumbore 2016

Paper:
- [hartmann_2016_understanding_the_roles](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/hartmann_2016_understanding_the_roles)

What I found:
- No public dataset clue in the local PDF.
- This is a review, so many figures are conceptual or synthesis-based rather than tied to a single original dataset.

Best current status:
- no underlying figure dataset expected in the usual sense

## He et al. 2020

Paper:
- [he_2020_patterns_in_nonstructural](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/he_2020_patterns_in_nonstructural)

What I found:
- The local PDF says: `All data can be accessed at http://geodata.pku.edu.cn/ or by contacting the corresponding author.`
- I saved the portal landing page locally:
  - [he_2020_geodata_portal.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/he_2020_geodata_portal.html)

Interpretation:
- The paper points to a real data portal, but I did not recover a specific dataset record or file package for this paper in this pass.

Best current status:
- portal-level data lead found
- direct dataset file not yet isolated

## Mo et al. 2020

Paper:
- [mo_2020_leaf_nonstructural_carbohydrate](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/mo_2020_leaf_nonstructural_carbohydrate)

What I found:
- Search results for the article state:
  - `The raw data supporting the conclusions of this article will be made publicly available by the authors...`
  - `Data are publicly archived in Dryad`
  - `Appendix S1. Additional data file.docx`
- I saved a DOI landing attempt locally:
  - [mo_2020_dryad_landing.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/mo_2020_dryad_landing.html)

Interpretation:
- This paper almost certainly has an external archived dataset plus an appendix file.
- The Dryad DOI I tested did not resolve cleanly in this environment, so I could not pull the archive directly.

Best current status:
- archived-data claim located
- direct archive download still unresolved

## Peltier et al. 2021

Paper:
- [peltier_2021_temporal_controls_on](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/peltier_2021_temporal_controls_on)

What I found:
- The local PDF points to:
  - `Table S1 available as Supplementary Data at Tree Physiology Online`
  - `Model code is provided in Supplementary Material A1 available as Supplementary Data at Tree Physiology Online`

Interpretation:
- The study definitely exposes code and supplementary tables.
- I did not locate a standalone public raw-data repository in this pass.

Best current status:
- supplementary code and tables exist
- no separate public raw dataset recovered

## Ramirez et al. 2024

Paper:
- [ramirez_2024_non_structural_carbohydrate_concentrations](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/ramirez_2024_non_structural_carbohydrate_concentrations)

What I found:
- The article HTML states: `All data and code used in this article is available in Github: https://github.com/dylancraven/Traits_NSC/tree/main`
- I saved the article HTML locally:
  - [ramirez_2024_frontiers_full.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/ramirez_2024_frontiers_full.html)
- I downloaded the GitHub archive:
  - [ramirez_2024_Traits_NSC_main.zip](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/ramirez_2024_Traits_NSC_main.zip)

What is in the archive:
- `NSC_trts_fastslow_clean.RData`
- `NSC_trts_fastslow_original.RData`
- figure/model scripts for leaves, roots, stems, and branches
- metadata and README files

Interpretation:
- This is a very strong recovery.
- The archive appears to contain the working data objects and code used for the published analyses.

Best current status:
- direct dataset recovered
- figure-source scripts and data recovered

## Signori-Muller et al. 2021

Paper:
- [signori_muller_2021_non_structural_carbohydrates_mediate](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/signori_muller_2021_non_structural_carbohydrates_mediate)

What I found:
- Search results identified a ForestPlots.NET data package for the paper: [ForestPlots data package](https://forestplots.net/data-packages/signori-muller-et-al-2021)
- The data-package page exposes a direct xlsx download.
- I downloaded:
  - [signori_muller_2021_data.xlsx](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/signori_muller_2021_data.xlsx)
- I also saved the landing page:
  - [signori_muller_2021_forestplots_landing.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/signori_muller_2021_forestplots_landing.html)

Interpretation:
- This is a direct, article-linked data package and is very likely the source behind at least some of the paper’s figures and analyses.

Best current status:
- direct dataset recovered

## Tixier et al. 2018

Paper:
- [tixier_2018_diurnal_variation_in](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/tixier_2018_diurnal_variation_in)

What I found:
- The local PDF lists supplemental figures:
  - bark NSC
  - total NSC content in the tree
  - isotope dynamics
  - seasonal/environmental support figures

Interpretation:
- I did not find a public raw-data repository or downloadable data package in this pass.

Best current status:
- supplement-only lead
- no public raw dataset located

## Yoshikai et al. 2022

Paper:
- [yoshikai_2022_predicting_mangrove_forest](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/yoshikai_2022_predicting_mangrove_forest)

What I found:
- Search results identified a Zenodo software record: [Zenodo record](https://doi.org/10.5281/zenodo.6388269)
- The record is linked to the GitHub release for the model code.
- I saved the landing page:
  - [yoshikai_2022_zenodo_landing.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/yoshikai_2022_zenodo_landing.html)
- I downloaded the code archive:
  - [yoshikai_2022_SEIB_mangrove_v1.0.0.zip](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/yoshikai_2022_SEIB_mangrove_v1.0.0.zip)

What is in the archive:
- source code
- model description PDF
- viewer/help materials

Interpretation:
- This is a successful recovery for the model/code side of the paper.
- It is not the same thing as a field-measurement table for every figure, but it is the actual software artifact tied to the publication.

Best current status:
- direct code archive recovered
- empirical figure-source tables not separately recovered in this pass

## Zhang et al. 2022

Paper:
- [zhang_2022_non_structural_carbohydrates_and](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/zhang_2022_non_structural_carbohydrates_and)

What I found:
- The article points to a Recherche Data Gouv / INRAE dataset DOI: `10.15454/MU0HXX`
- I saved the landing page:
  - [zhang_2022_inrae_dataset_landing.html](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/zhang_2022_inrae_dataset_landing.html)
- The landing page exposes direct API download links.
- I downloaded:
  - [zhang_2022_leaf_stem_root_trait_data.tab](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/zhang_2022_leaf_stem_root_trait_data.tab)
  - [zhang_2022_leaf_stem_root_trait_data_v1.tab](/Users/ellynkinkel/Documents/New%20project/nsc_readings/figure_data_sources/zhang_2022_leaf_stem_root_trait_data_v1.tab)

Interpretation:
- This is a direct recovery of the paper’s associated trait dataset.
- It appears to be the underlying tabular data behind the article’s table and trait-related analyses.

Best current status:
- direct dataset recovered

## Recommended Next Step

The highest-value next actions would be:

1. unpack and inspect the recovered archives for `Guo`, `Ramirez`, and `Yoshikai`
2. check whether `Signori-Muller` and `Zhang` contain the exact variables needed to rebuild the published figures
3. do one more targeted pass on `Ahmed`, `Mo`, and `He`, since those appear to have data but not yet in a clean downloaded form
