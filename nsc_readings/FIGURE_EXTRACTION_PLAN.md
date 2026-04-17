# Figure Extraction Plan

This document lays out a practical plan for extracting figures from each paper in `nsc_readings/extractions` and saving them into a subfolder called `figures` inside each paper folder.

The goal is not just to pull images out of PDFs blindly, but to end up with usable figure files that are clearly named, organized, and linked back to the paper they came from.

## Desired End State

Each paper folder should look like this:

```text
paper_folder/
  notes.md
  paper_folder.pdf
  figures/
    figure_01.png
    figure_02.png
    figure_03a.png
    figure_03b.png
    figure_manifest.md
```

If a paper has no local PDF, the folder can still contain:

```text
paper_folder/
  notes.md
  figures/
    README.md
```

That `README.md` would simply note that figure extraction is pending because the PDF is not available locally.

## What Counts As A Figure

For this project, figures should include:

- main-text figures
- multi-panel figures
- supplemental figures if they are embedded in the same PDF and clearly labeled
- plots, diagrams, maps, and conceptual schematics

Do not extract as standalone figures:

- journal logos
- cover sheets from repository downloads
- author headshots
- decorative icons
- tables, unless you explicitly decide later that tables should also be saved as images

## Recommended Workflow

Because the local environment currently does **not** have `pdfimages`, `pdftoppm`, or ImageMagick installed, the best plan is a staged workflow.

### Stage 1. Prepare Every Paper Folder

For each paper folder:

1. Check whether there is a local PDF.
2. If yes, create a `figures/` subfolder.
3. If no, create a `figures/README.md` that says figure extraction is pending until the PDF is available.

This gives every paper a consistent structure even before extraction starts.

### Stage 2. Identify Which PDFs Are Easy vs Hard

Not all PDFs behave the same way.

Split them into two types:

- **Image-friendly PDFs**: figures are embedded as discrete image objects and can often be extracted directly.
- **Layout-heavy PDFs**: figures are mixed with text, vector graphics, or multi-panel layouts and will need page rendering plus cropping.

In practice:

- publisher PDFs with clean embedded raster panels are often easier
- scanned repository copies and journal layout PDFs are often harder

### Stage 3. Extract Candidate Figure Assets

There are two main technical paths.

#### Path A. Direct object extraction

Use this when the PDF contains figures as embedded image objects.

Best future tool:

- `pdfimages`

Fallback possibility:

- custom Python using `pypdf` to inspect XObject image streams

Advantages:

- preserves original embedded resolution
- fast
- good for single-panel figures

Limitations:

- often misses full multi-panel figures
- may separate labels or panels in unhelpful ways
- may also extract small logos and decorative assets

#### Path B. Render page and crop figures

Use this when figures are not easily extractable as standalone image objects.

Best future tools:

- `pdftoppm`
- `magick`
- `PyMuPDF` or another renderer if installed later

Advantages:

- better for complete multi-panel figures
- preserves what the reader actually sees on the page
- works even when figures are vector-based or partially text-based

Limitations:

- requires cropping
- can reduce quality if rendered too small
- takes more manual review

## Best Plan For This Workspace

Given the current tool availability, I would recommend this approach:

### Preferred future setup

Install one or both of the following:

- `pdfimages` for direct extraction
- `pdftoppm` or a Python PDF renderer for page-to-image conversion

This would let us automate most of the pipeline cleanly.

### Current fallback

Use the local PDF parser to:

1. confirm which papers have PDFs
2. create `figures/` folders now
3. prepare a per-paper manifest template
4. later add a rendering or cropping step once a renderer is available

In other words, we can fully prepare the structure now and automate the actual figure extraction once the right rendering tools are present.

## Naming Convention

Use simple sequential names:

- `figure_01.png`
- `figure_02.png`
- `figure_03.png`

For subpanels that need to be split:

- `figure_03a.png`
- `figure_03b.png`
- `figure_03c.png`

Avoid long title-based filenames for figures. The folder already provides the paper identity, so short stable names are easier to work with.

## Figure Manifest

Each `figures/` folder should include a small manifest file named `figure_manifest.md`.

That file should contain, for each figure:

- figure filename
- figure number in the paper
- page number
- caption status: extracted, partial, or pending
- notes on whether the figure is full-page, multi-panel, or cropped

Example:

```text
# Figure Manifest

- `figure_01.png`
  Figure number: Figure 1
  Page: 4
  Caption status: pending
  Notes: full-page extraction

- `figure_03a.png`
  Figure number: Figure 3A
  Page: 7
  Caption status: partial
  Notes: split from multi-panel figure
```

## Quality Control Rules

After extraction, check every figure for:

- correct orientation
- readable axis labels
- no severe cropping errors
- no accidental extraction of logos or page decorations
- panel letters preserved when relevant
- enough resolution to read labels

Delete and re-extract any figure that fails those checks.

## Practical Extraction Sequence

I would do the papers in this order:

1. papers with the cleanest publisher PDFs already downloaded
2. papers that are highest priority scientifically
3. repository copies and layout-heavy PDFs last

For your project, that probably means starting with:

1. `gersony_2020_leaf_carbon_export`
2. `tixier_2018_diurnal_variation_in`
3. `signori_muller_2021_non_structural_carbohydrates_mediate`
4. `peltier_2021_temporal_controls_on`
5. `davidson_2021_no_time_to`

## Minimal Automation Plan

Once figure extraction begins, the automation should do this for each paper:

1. detect the PDF in the paper folder
2. create `figures/`
3. extract or render candidate figures
4. save them as `figure_01`, `figure_02`, etc.
5. create `figure_manifest.md`
6. leave ambiguous outputs for manual review

This is better than trying to force perfect figure recognition in one pass.

## Recommended Next Step

The most practical next step is:

1. create a `figures/` subfolder in every paper folder now
2. add placeholder manifest files
3. if you want true extraction next, install a renderer such as `poppler` tools or a Python rendering library

That would put the project in a good state for either manual curation or a later automated pass.
