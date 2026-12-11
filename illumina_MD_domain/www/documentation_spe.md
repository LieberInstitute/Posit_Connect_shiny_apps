## Cell-level data

**Raw summary** describes the [`SpatialExperiment`](https://bioconductor.org/packages/SpatialExperiment)
for mediodorsal thalamus (MD) cells from Br8667. Use **Interactive** to examine
gene expression and cell labels together, or **Static grid** to make a static
plot. These replace the separate gene and cluster views in older versions of
[spatialLIBD](https://lieberinstitute.github.io/spatialLIBD/).

## Shared controls

- **Sample** selects the donor in **Interactive**. **Static grid** has its own
  **Samples** selector. Br8667 is the only donor in this app.
- **Histology image** selects the background or hides it with **None**.
  **Interactive** supports tiled full-resolution histology; **Static grid** and
  **Edit image** use low-resolution images.
- **Discrete variable** selects the labels to display. Use **Clusters to show**
  to restrict which labels are visible. Available columns include:
  - `ManualAnnotation`: labels added during the session or imported from a CSV.
  - `cell_types_res<token>` and `spatial_domains_res<token>`: 24 BANKSY label
    columns, from two runs at 12 Leiden resolutions each. Cell typing uses
    lambda 0.2 and k = 15; domains use lambda 0.9 and k = 25. Both runs use
    3,000 MD spatially variable genes. Resolution tokens replace the decimal
    point with an underscore (for example, `0_45` for 0.45). This app defaults to
    `spatial_domains_res0_45`, also used for its pseudobulk data.
- **Continuous feature(s)** accepts genes by symbol or Ensembl ID and the QC
  columns below. **Assay** is `logcounts` in this dataset; raw counts are not
  included. When selecting multiple features, use **Combine features** to choose
  **Mean Z-score**, **PC1**, or **Proportion nonzero**.

  | Column | Meaning |
  | --- | --- |
  | `sum_umi` | Total UMIs per cell |
  | `sum_gene` | Genes with nonzero counts per cell |
  | `expr_chrM` | Mitochondrial UMIs per cell |
  | `expr_chrM_ratio` | Fraction of UMIs from mitochondrial genes |

- **Show values greater than** filters by the continuous value; **Maximum
  percentile (0–1)** caps values used for coloring.
- **Embedding** selects PCA, UMAP, or **None** to hide the embedding panels.

Under **Appearance**, use **Show settings** to adjust the cell boundary style,
palettes, image and cell opacity, and point sizes. Changes apply immediately in
**Interactive**; click **Update grid** to apply them in **Static grid**.

## Interactive

The spatial panels show the same cells colored by the selected continuous
feature and discrete label. The optional embedding panels show the same
colorings in PCA or UMAP space. Hover over a cell for details. Use **Pan**, the
zoom buttons, or **Reset view** to navigate. Zoom in on the histology to see the
vendor's expanded 5 µm contours. These outlines are not independently validated
cell membranes.

Use **Select** to pick individual cells or **Lasso** to select a group. Selections
are linked across panels. Hold **Shift** to add to a selection or **Alt** to
remove from it. To annotate, enter a **Manual annotation label** and click
**Label selected units**, or enable **Annotate individual units on click**.
**Undo last annotation** reverses the latest labeling action or import. Choose
`ManualAnnotation` as the **Discrete variable** to see your labels.

## Static grid

Use **Color by** to choose **Continuous** or **Discrete**, select Br8667 under
**Samples**, and set **Rows** and **Columns**. Use **Show histology** to display
the image behind the cells, or **Image beside features** to compare them side by
side. **Point size (mm)** controls the size of the cell markers. The grid draws
points, not outlines; use **Interactive** for detailed inspection.

Click **Update grid** after changing settings. **Download plot** exports the
last updated grid as PDF when fewer than 50,000 cells are displayed per sample
on average, or as a 300 dpi PNG otherwise.

## Edit image

Adjust the thumbnail appearance and click **Update custom image**, then select
`edited_imaged` under **Histology image**. Edits apply to the low-resolution
thumbnail and do not modify the full-resolution pyramid.

## Save and restore annotations

Annotations are session-specific. Click **Download annotations** before closing
the app. **Omit unlabeled units from CSV** is selected by default. To restore
labels, use **Import annotations** with a CSV containing `sample_id`, `spot_name`
(the exported cell identifier), and `ManualAnnotation`. Later imports replace
labels for matching cells.
