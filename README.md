# PTK6 and SRMS kinome profiling in HaCaT keratinocytes

Interactive viewer for PamGene kinase activity profiling (PTK and STK PamChip arrays) of HaCaT keratinocytes after siRNA knockdown of PTK6 or SRMS, with an independent reanalysis of the exported signal values and a comparison with the PamGene report (March 13, 2026).

## Viewing

The viewer is available at https://khaichung2807.github.io/kinomics/. It is a single HTML file with the data embedded, so it can also be downloaded and opened locally in a web browser.

## Design

- Groups: non-treated control, scrambled siRNA, siPTK6, siSRMS; n = 3 per group across three chips (barcodes).
- Comparisons: scrambled vs control, siPTK6 vs scrambled, siSRMS vs scrambled.

## Viewer contents

- Overview of findings and agreement with PamGene peptide statistics
- Volcano plots, concordance plots, PCA and heatmap from the reanalysis
- Kinome dot plot with adjustable specificity, final score and kinase statistic filters
- Kinome tree (PamGene CORAL output, gray recolored for print)
- Upstream kinase analysis (PamGene csUKA output)
- PTK6 and SRMS substrate set tests
- Searchable peptide table and methods

## Methods summary

Signals were log2 transformed and modeled per peptide with condition and chip as fixed effects, followed by empirical Bayes variance moderation and Benjamini and Hochberg adjustment. Upstream kinase scores are PamGene's csUKA output and were not recomputed.

## Data source

PamGene report 180-388 (X4 signal exports, ETS100; csUKA and limma outputs). Ang Lab, Department of Pathology and Laboratory Medicine, Penn State College of Medicine.
