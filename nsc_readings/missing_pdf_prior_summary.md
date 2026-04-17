# Missing PDF Prior Summary

This note summarizes the papers in the reading set that do not currently have a local PDF copy and explains how each one matters for the project goal:

`f(timestamp, species, tissue, range) -> NSC concentration`

The emphasis here is not just on whether a paper is relevant to NSC generally, but on whether it helps with a timestamp-oriented model of diurnal dynamics across tissues, species, and salinity-related forest position.

## Missing-PDF Papers

- Li et al. 2026. *High-resolution diel dynamics of nonstructural carbohydrates in trees reveal organ-level coordination and trait-environment coupling*
- Lu et al. 2024. *Seasonal patterns of nonstructural carbohydrate storage and mobilization in two tree species with distinct life-history traits*
- Han et al. 2024. *Carbon use strategies in shoot and acorn growth of two evergreen broadleaf trees unraveled by seasonal carbohydrate measurements and carbon isotope analysis*
- Landhäusser et al. 2018. *Standardized protocols and procedures can precisely and accurately quantify non-structural carbohydrates*
- Du et al. 2020. *Non-structural carbohydrate content of trees and its influencing factors at multiple spatial-temporal scales: A review*
- Dickson 1987. *Diurnal changes in leaf chemical constituents and 14C partitioning in cottonwood*

## Highest Value For A Timestamp Model

## Li et al. 2026

This is the highest-priority missing paper for the modeling goal. Based on the title and the metadata already extracted, it appears to be the closest conceptual match to the model you want to build. It explicitly targets high-resolution diel NSC dynamics in trees, with organ-level coordination and environmental coupling.

For your project, this paper is likely to be especially useful for:

- setting priors on leaf vs stem phase differences
- setting priors on within-day amplitude
- deciding whether tissues should share a latent diel structure
- informing species-by-environment interactions over sub-daily time

If the full text matches the framing, it may be the strongest single paper for justifying the move from `time of day` as a coarse factor to `timestamp` as a continuous predictor.

## Dickson 1987

This paper is older than the main post-2018 search window, but it is still highly useful for your modeling problem because it directly examines within-day carbon partitioning in a tree system. Based on the verified abstract, the paper reports that:

- leaf weight increased by about 25% during the light period
- starch and sucrose accumulated during the day
- reducing sugars and organic acids decreased
- export of recently fixed carbon from the source leaf declined strongly through the day
- the ratio of labeled sugar to labeled starch dropped markedly from morning to evening

For your project, this paper is useful for:

- leaf-phase priors
- leaf daytime amplitude priors
- framing daytime repartitioning as dynamic rather than static
- qualitative priors on source-leaf behavior

It is probably better as a shape prior than as a direct numerical prior for mature saline forest trees, but it is still a strong supporting paper for the logic of a timestamp model.

## Useful For Model Structure, But Less For Diel Priors

## Lu et al. 2024

This paper appears to focus on organ-level seasonal storage and mobilization in two species with distinct life-history traits. It is useful for understanding how tissues differ in baseline storage behavior and how species differ in storage strategy, but it does not appear to be centered on within-day variation.

For your project, this paper is most useful for:

- leaf vs stem baseline differences
- species-specific storage strategy
- seasonal envelopes around a diel process

This is more useful for structuring the hierarchical part of the model than for specifying sub-daily priors.

## Han et al. 2024

This paper appears to use seasonal carbohydrate measurements and isotope data to understand shoot and acorn growth in mature evergreen broadleaf trees. That makes it more useful for carbon allocation framing and sink-demand interpretation than for timestamp-scale inference.

For your project, it is helpful for:

- interpreting species differences in carbon use strategy
- thinking about how allocation to growth or reproduction can shape NSC pools
- justifying species-level heterogeneity in temporal behavior

This is not likely to be a direct source of diurnal priors, but it may help explain why species should not be forced into the same temporal template.

## Important Anchors, But Not Direct Prior Papers

## Landhäusser et al. 2018

This is the methodological anchor for modern NSC work. It is not a temporal dynamics paper, but it is essential for evaluating comparability across studies and for defending methodological decisions in your reading and synthesis.

For your project, it is most useful for:

- checking comparability of sampling and extraction methods
- framing the literature review after a methods standardization milestone
- making sure temporal patterns are not interpreted without considering protocol differences

It will not directly inform priors on diurnal dynamics, but it remains foundational for the project.

## Du et al. 2020

This review synthesizes drivers of tree NSC variation across multiple spatial and temporal scales. It is not likely to provide precise numeric priors, but it is useful for framing the logic of a multiscale model.

For your project, it is most useful for:

- literature review framing
- justifying why tissue, species, and environment all belong in the same model
- emphasizing that NSC variation occurs across nested temporal scales rather than a single timescale

This is more of a conceptual support paper than a modeling-prior paper.

## Priority Ranking For Your Project

If the question is specifically “which missing PDFs matter most for my timestamp NSC model?”, the order is:

1. Li et al. 2026
2. Dickson 1987
3. Lu et al. 2024
4. Han et al. 2024
5. Landhäusser et al. 2018
6. Du et al. 2020

## Bottom Line

The missing papers fall into three roles:

- `Li` and `Dickson` are the most useful for within-day curve shape
- `Lu` and `Han` are more useful for species, tissue, and seasonal structure
- `Landhäusser` and `Du` are most useful for methods and conceptual framing

If additional PDF retrieval is possible later, `Li et al. 2026` should be the top target.
