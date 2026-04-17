# NSC Literature Screening Guide

This guide is the readable companion to the screening spreadsheet in [NSC_literature_screening_template.csv](/Users/ellynkinkel/Documents/New%20project/NSC_literature_screening_template.csv).

The spreadsheet is useful for sorting and filtering, but this guide is meant to help you decide what each column is for and how to screen papers consistently.

## Purpose Of The Screening Sheet

The main question behind your screening process is not simply, “Is this an NSC paper?” It is:

**Does this paper help me build, justify, or interpret a model of `f(timestamp, species, tissue, range) -> NSC concentration`?**

That means a paper can be worth keeping for more than one reason. Some studies will be useful because they directly sample within a day. Others will be worth keeping because they document how researchers standardize sampling time, compare organs, or pair NSC with physiological or environmental variables that may improve timestamp-based models.

## How To Use The Main Columns

### `priority_bucket`

Use this to decide how quickly you want to read the paper in full.

- `high`: directly relevant to timestamp or diel modeling
- `medium`: useful for repeated temporal structure, organ differences, or handling time-of-day effects
- `low`: useful background, but not central
- `anchor`: methods or conceptual papers you want in the review regardless of direct relevance
- `adjacent`: salinity, hydraulics, or ecosystem papers that help frame the system but are not core NSC papers

### `relevance_to_timestamp_model`

This is the most important judgment column.

- `direct`: the paper clearly supports timestamp-style reasoning, such as repeated within-day sampling or explicit diel curves
- `indirect-but-useful`: the paper does not fully resolve within-day dynamics, but it helps with temporal structure, tissue contrasts, or handling time of day
- `context-only`: methods, synthesis, or conceptual framing
- `salinity-context`: useful for the environmental framing of your system rather than NSC prediction itself

### `temporal_resolution`

This is where you record the actual time grain of the data.

Examples:

- `hourly`
- `multiple times within one day`
- `predawn/midday`
- `daily`
- `weekly`
- `monthly`
- `seasonal repeated sampling`
- `cross-sectional`

Try to use the most specific description the paper supports.

### `exact_clock_time_recorded`

Mark this as `yes` only if the paper reports actual clock times or tight windows such as `03:30-05:30` or `11:00-14:30`.

This matters because a paper that says “predawn” is useful, but a paper that reports exact clock windows is much more useful for a timestamp-based modeling discussion.

### `time_of_day_handling`

This is where you note how the paper treats diurnal variation.

Examples:

- `explicit diel sampling`
- `sampled before sunrise to minimize diurnal effects`
- `predawn and midday physiology measured`
- `fixed morning sampling`
- `not reported`

This field will help you separate studies that model diurnal variation from studies that deliberately suppress it.

### `day_of_year_handling`

This is where you describe whether the paper captures seasonality by:

- exact date
- month
- season
- phenological phase
- repeated campaigns over one or more years

This will be useful later if you want to compare your current `day of year` approach with a future `timestamp` approach.

### `tissue_types`

Record every tissue the study includes, using the paper’s terminology where possible.

Examples:

- `leaf`
- `twig xylem`
- `twig phloem`
- `branch`
- `stem`
- `sapwood`
- `bark`
- `root`

This matters because one of your main factors is tissue type, and many papers are much stronger on one tissue than another.

### `environmental_gradient`

Use this to note the main environmental axis or condition being studied.

Examples:

- `salinity gradient`
- `drought intensity`
- `elevation`
- `climate`
- `seasonal drought`
- `soil phosphorus`

### `salinity_included`, `water_status_included`, `gas_exchange_included`

These are quick flags that will help later when you want to build subsets of studies that are more mechanistically useful.

- `salinity_included`: whether the paper directly includes salinity, salt stress, tidal environment, or coastal salinity context
- `water_status_included`: whether the paper measures water potential or related hydraulic variables
- `gas_exchange_included`: whether the paper includes photosynthesis, stomatal conductance, or carbon exchange variables

## Suggested Decision Rules

### Include Immediately

Include the paper right away if it:

- studies trees or woody perennials
- measures NSC directly
- includes repeated sampling over time
- reports diel, diurnal, predawn, midday, before sunrise, or hourly sampling
- compares multiple tissues
- pairs NSC with water potential or other physiological variables

### Read Soon But Not First

Keep the paper in your set, but do not treat it as top priority if it:

- is seasonal rather than diel
- compares organs clearly but lacks exact time-of-day detail
- is about woody plants but not trees
- uses environmental gradients that are relevant to your system

### Keep In A Separate Context Folder

Set the paper aside as contextual rather than core if it:

- is a methods paper
- is a broad conceptual review
- is salinity-related but not NSC-focused
- is about stand dynamics, hydraulics, or growth rather than carbohydrate measurements

## A Simple Reading Order

If you want an efficient workflow, I would screen papers in this order:

1. Direct diel or high-resolution temporal papers
2. Papers that explicitly report predawn and midday handling
3. Repeated seasonal multi-tissue studies
4. Salinity-adjacent framing papers
5. Methods and conceptual reviews

That order keeps the most modeling-relevant literature at the center of your reading.

## What A Good Paper Gives You

The best papers for your project will help answer at least one of these questions:

- How strong is within-day NSC variation relative to seasonal variation?
- Do leaves and stems behave differently across the same day?
- How much does time-of-day handling matter for comparing species or sites?
- Which physiological variables make timestamp-level predictions more interpretable?
- Can time be represented as a smooth continuous process instead of a few factor levels?

## Final Tip

Try not to think of the screening sheet as a list of papers you either keep or discard. It is more useful as a map of how each paper contributes. Some papers support the modeling target directly. Others support sampling design, interpretation, or ecological framing. If you label them clearly at the start, the review will be much easier to write later.
