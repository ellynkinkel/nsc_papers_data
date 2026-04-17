# NSC Starter Bibliography

This document is a reader-friendly starting point for the literature search you described. The goal is to help you move from a model that treats `day of year` and `time of day` as separate covariates toward one that can support a function of the form `f(timestamp, species, tissue, range) -> NSC concentration`.

The papers below are organized by how directly they help with that transition. Some papers are genuinely about diel or fine-scale temporal dynamics. Others are still worth reading because they show how tree NSC studies handle time-of-day effects, repeated seasonal sampling, organ-level contrasts, or salinity-related environmental framing.

## What To Look For

For your purposes, the most useful papers will do one or more of the following:

- sample multiple times within a single day
- report exact clock times or well-defined sampling windows
- measure multiple tissues in the same campaign
- pair NSC measurements with predawn and midday physiology
- work in field settings with mature trees rather than only seedlings or greenhouse studies

Many post-2018 tree NSC papers do not fully model within-day variation. Instead, they standardize it away by sampling before sunrise or at a fixed time. Those papers are still useful, because they show how the field currently handles diurnal variation and where the methodological gaps still are.

## Highest-Priority Papers

These are the first papers I would read if the central question is how to support finer temporal resolution in tree NSC work.

### Li et al. 2026
**High-resolution diel dynamics of nonstructural carbohydrates in trees reveal organ-level coordination and trait-environment coupling.** *Plant Physiology.*

This is the closest match I found to the kind of study your project is aiming toward. It is explicitly framed around high-resolution diel NSC dynamics in trees, and it includes leaves and branches across multiple species and sites. That makes it especially valuable for thinking about how to move from coarse temporal factors to timestamp-like prediction.

Use this paper to examine:

- how the authors define and sample diel variation
- whether they record exact sampling times
- how they structure repeated measurements across species and tissues
- what kind of statistical model they use for smooth within-day patterns

Link: [Oxford Academic](https://academic.oup.com/plphys/article/doi/10.1093/plphys/kiag123/8508629)

### Gersony et al. 2020
**Leaf Carbon Export and Nonstructural Carbohydrates in Relation to Diurnal Water Dynamics in Mature Oak Trees.** *Plant Physiology* 183(4):1612-1621.

This is one of the strongest post-2018 papers for your purposes because it directly links leaf NSC dynamics to within-day water relations in mature oak trees. According to the abstract, it measured diurnal and seasonal patterns of leaf NSC alongside photosynthesis, water potential, and solute potential. That combination makes it especially useful if your long-term aim is not just prediction but mechanistic interpretation.

This paper will likely help you think about:

- whether within-day variation differs by tissue or function
- how much physiological context is needed to interpret timestamp-level NSC variation
- how to combine environmental drivers with carbohydrate measurements

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/32471810/), [DOI](https://doi.org/10.1104/pp.20.00426)

### Tixier et al. 2018
**Diurnal Variation in Nonstructural Carbohydrate Storage in Trees: Remobilization and Vertical Mixing.** *Plant Physiology* 178(4):1602-1613.

This is the key boundary paper for your question. It was published on **October 29, 2018**, one day before the Landhäusser et al. methods paper on **October 30, 2018**. It is technically just outside the post-Landhäusser window you requested, but it is too relevant to ignore because it deals directly with diurnal NSC storage in trees.

If you use this paper, I would treat it as a conceptual bridge rather than part of the formal post-2018 review set.

Links: [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC6288742/), [DOI](https://doi.org/10.1104/pp.18.00923)

## Papers That Handle Time Of Day Indirectly

These are not timestamp papers in the strict sense, but they are still highly useful because they show how strong tree NSC studies account for diurnal variation.

### Signori-Müller et al. 2021
**Non-structural carbohydrates mediate seasonal water stress across Amazon forests.** *Nature Communications* 12:2310.

This paper is especially valuable because it makes time-of-day handling explicit. The authors sampled before sunrise to minimize diurnal effects and also measured predawn and midday water potential within clearly reported time windows. That makes it a very good example of how NSC studies currently treat time of sampling as an important source of variation even when they are not trying to model full diel trajectories.

For your project, this paper is useful as a design model for:

- documenting sampling windows clearly
- pairing NSC with water-status metrics
- handling time-of-day as a controlled variable when fine-scale resolution is not available

Links: [Nature](https://www.nature.com/articles/s41467-021-22378-8), [DOI](https://doi.org/10.1038/s41467-021-22378-8)

### Guo et al. 2020
**Non-structural carbohydrate dynamics associated with antecedent stem water potential and air temperature in a dominant desert shrub.** *Plant, Cell & Environment* 43(6):1467-1483.

This is not a tree paper, so it should not be central in your review. Still, it is useful methodologically because it links repeated NSC measurements to continuous environmental records, especially stem water potential and temperature. If you are thinking ahead to models that use timestamp-level environmental context, this paper may help with how to connect sparse biological sampling to higher-frequency covariates.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/32112440/), [DOI](https://doi.org/10.1111/pce.13749)

### Peltier et al. 2021
**Temporal controls on crown nonstructural carbohydrates in southwestern US tree species.** *Tree Physiology* 41(3):388-404.

This paper looks highly relevant based on its title and citation metadata, because it appears to focus directly on temporal controls over crown NSC in trees. I confirmed that the article exists and that the citation is correct, but I was not able to retrieve the abstract cleanly because Oxford returned a validation page during browsing. I would still screen it early because it is likely to be useful.

Link: [Oxford Academic](https://academic.oup.com/treephys/article/41/3/388/5955910)

## Seasonal And Organ-Level Papers That Help Build Structure

These papers are less useful for exact timestamp modeling, but they are still important because they help define expected temporal smoothness, tissue contrasts, and species-level differences.

### Davidson et al. 2021
**No time to rest: seasonal dynamics of non-structural carbohydrates in twigs of three Mediterranean tree species suggest year-round activity.** *Scientific Reports* 11:5181.

This is a strong repeated-sampling study of twig xylem and phloem over time. It is particularly helpful if you want to think carefully about tissue-specific dynamics and seasonal baselines before fitting a finer temporal model.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/33664332/), [DOI](https://doi.org/10.1038/s41598-021-83935-1)

### Lu et al. 2024
**Seasonal patterns of nonstructural carbohydrate storage and mobilization in two tree species with distinct life-history traits.** *Tree Physiology* 44(7):tpae042.

This paper repeatedly sampled leaves, branches, stems, and roots across seasons. It is especially useful for identifying which organs show the strongest seasonal dynamics and how that varies across species.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/38602710/), [DOI](https://doi.org/10.1093/treephys/tpae042)

### Han et al. 2024
**Carbon use strategies in shoot and acorn growth of two evergreen broadleaf trees unraveled by seasonal carbohydrate measurements and carbon isotope analysis.** *Tree Physiology* 44(13):221-231.

This paper is useful if you want to connect NSC dynamics to carbon allocation and life-history strategy in mature trees, especially when strong sink demands are present.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/37209131/), [DOI](https://doi.org/10.1093/treephys/tpad072)

### Blumstein et al. 2024
**Nonstructural carbohydrate dynamics' relationship to leaf development under varying environments.** *New Phytologist* 241(1):102-113.

This paper looks valuable for connecting NSC dynamics to leaf development and phenology. I confirmed the citation metadata but could not recover the full abstract cleanly during browsing, so I would keep it in your review set but verify the details during screening.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/37882355/), [DOI](https://doi.org/10.1111/nph.19333)

### He et al. 2020
**Patterns in nonstructural carbohydrate contents at the tree organ level in response to drought duration.** *Global Change Biology* 26(6):3627-3638.

This is useful for organ-specific NSC responses under stress and may help you think about how different tissues respond on different timescales.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/32162388/), [DOI](https://doi.org/10.1111/gcb.15078)

### Zhang et al. 2022
**Non-structural carbohydrates and morphological traits of leaves, stems and roots from tree species in different climates.** *BMC Research Notes* 15:251.

This paper is not a temporal study, but it is helpful for tissue contrasts across climates and may be useful for building intuition about organ-level baselines.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/35840995/), [DOI](https://doi.org/10.1186/s13104-022-06136-7)

### Mo et al. 2020
**Leaf nonstructural carbohydrate concentrations of understory woody species regulated by soil phosphorus availability in a tropical forest.** *Ecology and Evolution* 10(15):8429-8438.

This one is less central, but it can still be useful if you want comparative context for leaf NSC variability in woody tropical systems.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/32788991/), [DOI](https://doi.org/10.1002/ece3.6549)

### Ramirez et al. 2024
**Non-structural carbohydrate concentrations in tree organs vary across biomes and leaf habits, but are independent of the fast-slow plant economic spectrum.** *Frontiers in Plant Science* 15:1375958.

This paper looks useful for broad comparative context across species, organs, and biomes. It is not a fine-temporal paper, but it can help frame how large organ and trait effects may be relative to temporal effects.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/38766471/), [DOI](https://doi.org/10.3389/fpls.2024.1375958)

### Zhang et al. 2022
**Parenchyma fractions drive the storage capacity of nonstructural carbohydrates across a broad range of tree species.** *American Journal of Botany* 109(4):535-549.

This paper is worth keeping if you want to connect tissue anatomy to NSC storage capacity. It is not central for timestamp modeling, but it may help explain why some tissues behave differently over time.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/35266560/), [DOI](https://doi.org/10.1002/ajb2.1838)

## Methods And Concept Papers To Keep In View

### Landhäusser et al. 2018
**Standardized protocols and procedures can precisely and accurately quantify non-structural carbohydrates.** *Tree Physiology* 38(12):1764-1778.

This is the methodological anchor for your search. Even though it is not a temporal paper, it is the right benchmark for your post-2018 scope and for evaluating whether later studies used comparable methods.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/30376128/), [DOI](https://doi.org/10.1093/treephys/tpy118)

### Du et al. 2020
**Non-structural carbohydrate content of trees and its influencing factors at multiple spatial-temporal scales: A review.**

This review is useful for framing the broader temporal and environmental dimensions of tree NSC work. PubMed notes that the article is in Chinese, but the abstract is available in English.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/32530214/), [DOI](https://doi.org/10.13287/j.1001-9332.202004.001)

### Hartmann and Trumbore 2016
**Understanding the roles of nonstructural carbohydrates in forest trees - from what we can measure to what we want to know.** *New Phytologist* 211(2):386-403.

This is older than your target window, but it remains one of the most useful papers for thinking carefully about what NSC measurements do and do not tell us.

Links: [PubMed](https://pubmed.ncbi.nlm.nih.gov/27061438/), [DOI](https://doi.org/10.1111/nph.13955)

## Salinity-Adjacent Papers

These are not core NSC timestamp papers, but they may help you connect the carbohydrate work to your broader salinity-gradient framing.

### Ahmed et al. 2023
**Mangrove tree growth is size-dependent across a large-scale salinity gradient.** *Forest Ecology and Management* 537:120954.

This paper is useful for thinking about tree performance and stand structure along salinity gradients, even though it is not itself an NSC study.

Links: [Record page](https://portal.fis.tum.de/en/publications/mangrove-tree-growth-is-size-dependent-across-a-large-scale-salin/), [DOI](https://doi.org/10.1016/j.foreco.2023.120954)

### Yoshikai et al. 2022
**Predicting mangrove forest dynamics across a soil salinity gradient using an individual-based vegetation model linked with plant hydraulics.** *Biogeosciences* 19:1813-1840.

This is useful as a framing paper for “trees as dynamic actors in their environments,” especially if you want to connect NSC dynamics to larger ecosystem and hydraulic processes.

Links: [Biogeosciences](https://bg.copernicus.org/articles/19/1813/2022/), [DOI](https://doi.org/10.5194/bg-19-1813-2022)

## Practical Screening Advice

When you continue the search, I would give highest priority to papers that:

- report exact sampling times
- sample more than once in a day
- include more than one tissue
- work on field-grown mature trees
- pair NSC with predawn and midday physiology

I would keep a second tier for papers that:

- repeatedly sample across seasons
- clearly standardize the time of sampling
- compare leaves, stems, branches, or roots
- include strong environmental covariates such as water potential or salinity

I would label separately, rather than exclude outright:

- greenhouse salt-stress papers
- seedling studies
- shrub studies
- papers with only one tissue
- papers that mention diurnal effects only as a reason to standardize sampling

## Main Takeaway

The biggest gap in the post-2018 literature is that truly sub-daily tree NSC studies are still relatively uncommon. Many strong papers recognize that time of day matters, but they handle it as something to control rather than something to model directly. That is exactly why papers like Li et al. 2026 and Gersony et al. 2020 are so important for your project: they come closest to the kind of temporal framing you want.
