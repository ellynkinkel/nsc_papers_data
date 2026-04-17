# NSC Timestamp Prior Table

This table translates the current reading set into modeling guidance for a function of the form:

`f(timestamp, species, tissue, range) -> NSC concentration`

The goal here is not to claim that these papers provide plug-and-play priors for your exact system. Instead, the goal is to identify which papers and which figures help constrain:

- diurnal amplitude
- diurnal phase
- tissue-specific lag
- stress or salinity modulation
- baseline differences across species or forest position

## How To Use This Table

- Treat `direct` papers as the best sources for priors on within-day curve shape.
- Treat `indirect` papers as useful for priors on offsets, effect modification, or sampling design.
- Treat `context` papers as useful for framing and for choosing covariates, but not for time-of-day priors.
- If a paper is marked `digitize next`, it is worth extracting approximate values from the figures before fitting your final model.

## Recommended Prior Targets

For your project, the most useful prior targets are:

- `leaf amplitude`: how much leaf NSC changes over a day
- `stem amplitude`: how much stem NSC changes over a day
- `leaf phase`: when leaf sugar or starch peaks and troughs
- `stem lag`: how much later stem dynamics occur relative to leaves
- `stress modulation`: whether low- vs high-salinity forest should mainly shift curve height, curve amplitude, or curve timing
- `species pooling`: whether species should share a common diel template with species-level deviations

## Paper-to-Prior Map

| Paper | Use Type | Tissue(s) Informed | What In The Figures Is Useful | What Prior It Can Inform | Suggested Modeling Use | Priority |
| --- | --- | --- | --- | --- | --- | --- |
| Tixier et al. 2018 | direct | leaves, twig, branch, trunk, roots, xylem sap | Figures 1 to 4 show tissue-specific diel curves sampled every 4 h; leaf starch can be depleted overnight; woody starch can vary strongly over a day; root and trunk curves are smoother; mixed-effects fits shown in red | amplitude, phase, tissue lag, smoothness | Use as the main prior source for a hierarchical diel kernel where leaf curves are highest-amplitude and earliest-phase, and woody tissues are lagged and smoother | highest |
| Gersony et al. 2020 | direct | leaves | Figure 3 gives leaf sugars and starch over the day; Figures 5 to 7 connect sugars to osmolality, solute potential, and turgor; paper reports about 40% of diurnal solute-potential change explained by sugars | leaf amplitude, leaf phase, mechanistic coupling to water stress | Use to justify priors where leaf soluble sugars peak from midday to afternoon and where stress changes amplitude and osmotic relevance, not just mean level | highest |
| Li et al. 2026 | direct | leaves, branches | High-resolution diel framing across four sites; organ-level coordination is explicit in the title and summary | amplitude, phase, organ coordination, species-by-environment interaction | Treat as the top acquisition target; likely best paper for precise numeric priors once PDF is obtained | highest, missing PDF |
| Signori-Muller et al. 2021 | indirect | leaves, branches | Seasonal figures plus standardized before-sunrise NSC sampling; predawn and midday water potential included | baseline control, stress modulation, measurement timing | Use to justify separating diel dynamics from seasonal moisture context and to anchor predawn as a biologically meaningful baseline | high |
| Peltier et al. 2021 | indirect | crown tissues | Temporal framing across short-, seasonal-, and annual-scale controls tied to predawn water potential | stress modulation, multiscale structure | Use to support a model where timestamp dynamics sit inside a larger seasonal process rather than replacing it | medium-high |
| Guo et al. 2020 | indirect | leaves, stems | Weekly to monthly NSC tied to antecedent stem water potential and temperature | stress-memory effects, offset priors | Use for priors that allow NSC level at time `t` to depend partly on recent hydraulic history, not only current timestamp | medium |
| Davidson et al. 2021 | indirect | twig xylem and phloem | Repeated multi-year tissue-resolved NSC observations | baseline tissue differences, long-timescale variation | Useful for hierarchical intercepts and tissue-specific variance terms, not diel shape | medium |
| Lu et al. 2024 | indirect | multiple organs | Seasonal organ-specific storage and mobilization patterns | organ-level offsets and seasonal envelopes | Use as support for different baseline pools in leaves vs stems | medium |
| Ramirez et al. 2024 | indirect | multiple organs | Organ and species differences across biomes | organ and species offsets | Useful for species and tissue partial pooling structure | medium |
| He et al. 2020 | indirect | organ-level NSC | Organ-specific drought responses | stress modulation by tissue | Supports tissue-by-stress interaction terms | medium |
| Blumstein et al. 2024 | indirect | leaves during development | Developmental shifts in NSC under varying environments | developmental phase effects | Use only if leaf phenology is important in your sampling window | low-medium |
| Ahmed et al. 2023 | context | none directly for NSC | Salinity-gradient growth figures identify strong system-level differences across forest positions | range/salinity contextual priors | Use to justify that low vs high forest likely changes baseline physiology and effect size, even if it does not set a diel prior directly | medium |
| Yoshikai et al. 2022 | context | model-level | Salinity-linked hydraulics and biomass allocation | salinity-mechanism framing | Use to support salinity as a modifier of hydraulic and carbon dynamics in your interpretation section | medium |
| Dickson 1987 | supplemental direct | leaves | Verified abstract reports strong daytime repartitioning: starch and sucrose accumulate, export fraction drops, labeled sugar-to-starch ratio declines across the day | leaf daytime phase and repartitioning | Good qualitative prior for leaf source behavior; more useful as shape guidance than as a direct numerical prior for mature trees | medium-high, missing PDF |

## Best Figure Targets To Digitize

If you only digitize a few figures, start here:

1. [tixier_2018_diurnal_variation_in/figures/figure_1.jpg](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/tixier_2018_diurnal_variation_in/figures/figure_1.jpg)
2. [tixier_2018_diurnal_variation_in/figures/figure_2.jpg](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/tixier_2018_diurnal_variation_in/figures/figure_2.jpg)
3. [tixier_2018_diurnal_variation_in/figures/figure_3.jpg](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/tixier_2018_diurnal_variation_in/figures/figure_3.jpg)
4. [gersony_2020_leaf_carbon_export/figures/figure_3.jpg](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/gersony_2020_leaf_carbon_export/figures/figure_3.jpg)
5. [gersony_2020_leaf_carbon_export/figures/figure_6.jpg](/Users/ellynkinkel/Documents/New%20project/nsc_readings/extractions/gersony_2020_leaf_carbon_export/figures/figure_6.jpg)

These are the best candidates for extracting approximate:

- peak time
- trough time
- peak-to-trough amplitude
- leaf vs woody lag
- whether sugar and starch should share a latent time kernel

## What This Suggests For Your Model

A good starting prior structure would be:

- one shared latent diel basis function for all observations
- a tissue-specific amplitude multiplier
- a tissue-specific phase shift
- a species-level deviation around the tissue curve
- a range-level effect that mostly shifts baseline and amplitude
- a seasonal or day-of-year envelope that modulates the diel curve rather than replacing it

In plain terms:

- leaves should be allowed to move faster and farther over the day
- stems should be smoother and likely lag behind leaves
- predawn should be treated as an informative biological state, not just one category level
- high-salinity forest should probably be allowed to change both mean NSC and the amplitude of within-day movement

## Immediate Next Step

The cleanest next step is to digitize the five figures listed above and use them to write weakly informative priors for:

- `leaf_phase`
- `stem_phase_lag`
- `leaf_amplitude`
- `stem_amplitude`
- `range_amplitude_modifier`
- `species_sd_on_phase`
- `species_sd_on_amplitude`
