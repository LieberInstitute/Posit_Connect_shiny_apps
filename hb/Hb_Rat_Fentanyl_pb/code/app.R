library("SpatialExperiment")
library("iSEE")
library("shiny")
library("scuttle")
library("here")
library("ggplot2")

## Load the pseudobulked object sce_pseudo
# sce_pseudo <- readRDS("pseudobulk_cluster_atlas.rds")

posit_connect_file <- "/r_data/lcollado/Posit_Connect_shiny_apps/hb/Hb_Rat_Fentanyl_pb/sce_pseudobulk_iSEE.rds"
## Load the pseudobulked object sce_pseudo
if (file.exists(posit_connect_file)) {
    ## Location for the https://conn1.libd.org/ server
    sce_pseudo <- readRDS(posit_connect_file)
} else {
    sce_pseudo <- readRDS(here::here("hb", "Hb_Rat_Fentanyl_pb", "processed-data", "sce_pseudobulk_iSEE.rds"))
}

# Make unique gene names ## these are ensemble ids
# rownames(sce_pseudo) <-
#     scuttle::uniquifyFeatureNames(rowData(sce_pseudo)$gene_id, rowData(sce_pseudo)$gene_name)
rownames(sce_pseudo) <- rowData(sce_pseudo)$gene_name
anyDuplicated(rowData(sce_pseudo)$gene_name)
## Don't run this on app.R since we don't want to run this every single time
# lobstr::obj_size(sce_pseudo)

sce_pseudo$Substance <- factor(
    sce_pseudo$Substance,
    levels = c("Saline", "Fentanyl")
)

#source("initial.R", echo = TRUE, max.deparse.length = 500)
source("https://github.com/LieberInstitute/Posit_Connect_shiny_apps/blob/devel/hb/Hb_Rat_Fentanyl_pb/code/initial.R?raw=TRUE", print.eval = TRUE)


## From https://github.com/LieberInstitute/10xPilot_snRNAseq-human/blob/810b47364af4c8afe426bd2a6b559bd6a9f1cc98/shiny_apps/tran2021_AMY/app.R#L10-L14
## Related to https://github.com/iSEE/iSEE/issues/568
colData(sce_pseudo) <- cbind(
    colData(sce_pseudo)[, !colnames(colData(sce_pseudo)) %in% c("chromium_id", "cluster_atlas")],
    colData(sce_pseudo)[, c("cluster_atlas", "chromium_id")]
)

sce_pseudo$chromium_id <- as.factor(sce_pseudo$chromium_id)

# sce_pseudo <-
#     registerAppOptions(sce_pseudo, color.maxlevels = length(colData(sce_pseudo)$BayesSpace_colors)) ## tyhese is SpD_colors

names(sce_pseudo$cluster_cols) <- sce_pseudo$cluster_atlas

###############################################
###### edit feature assay plots with ggplot2
###############################################

# ============================================================
# 1. Enable independent Y-axis scales for column facets
# ============================================================

original_addFacets <- iSEE:::.addFacets

modified_addFacets <- function(x) {
    row_facet <- slot(x, .facetRow) != .facetByNothingTitle
    col_facet <- slot(x, .facetColumn) != .facetByNothingTitle

    if (is(x, "FeatureAssayPlot") &&
        !row_facet && col_facet) {
        return(
            'facet_wrap(~ FacetColumn, scales = "free_y", nrow = 1)'
        )
    }

    original_addFacets(x)
}

environment(modified_addFacets) <- new.env(
    parent = asNamespace("iSEE")
)

environment(modified_addFacets)$original_addFacets <-
    original_addFacets

assignInNamespace(
    ".addFacets",
    modified_addFacets,
    ns = "iSEE"
)


# ============================================================
# 2. Remove global Y-axis limits for independently scaled facets
# ============================================================

original_violin_plot <- iSEE:::.violin_plot

modified_violin_plot <- function(
    plot_data, param_choices, x_lab, y_lab, color_lab,
    shape_lab, size_lab, title, by_row = FALSE,
    is_subsetted = FALSE, is_downsampled = FALSE,
    horizontal = FALSE
) {
    plot_cmds <- original_violin_plot(
        plot_data = plot_data,
        param_choices = param_choices,
        x_lab = x_lab,
        y_lab = y_lab,
        color_lab = color_lab,
        shape_lab = shape_lab,
        size_lab = size_lab,
        title = title,
        by_row = by_row,
        is_subsetted = is_subsetted,
        is_downsampled = is_downsampled,
        horizontal = horizontal
    )

    free_y <- is(param_choices, "FeatureAssayPlot") &&
        slot(param_choices, .facetRow) == .facetByNothingTitle &&
        slot(param_choices, .facetColumn) != .facetByNothingTitle &&
        !horizontal

    # Remove global limits when no zoom is applied
    if (free_y && !length(slot(param_choices, .zoomData))) {
        plot_cmds["coord"] <- "coord_cartesian(expand=TRUE) +"
    }

    # Customize Y-axis tick label size
    if (is(param_choices, "FeatureAssayPlot")) {
        plot_cmds["theme_custom"] <- paste0(plot_cmds["theme_custom"], " + theme(axis.text.y = element_text(size = 12))")
    }

    return(plot_cmds)
}

environment(modified_violin_plot) <- new.env(
    parent = asNamespace("iSEE")
)

environment(modified_violin_plot)$original_violin_plot <-
    original_violin_plot

assignInNamespace(
    ".violin_plot",
    modified_violin_plot,
    ns = "iSEE"
)


# ============================================================
# 3. Customize panel titles
# ============================================================

panel_titles <- c(
    FeatureAssayPlot1 = "Gene Expression by Substance within Clusters",
    FeatureAssayPlot2 = "Gene Expression across Clusters",
    FeatureAssayPlot3 = "Gene Expression across Substance Groups",
    ComplexHeatmapPlot1 = "Marker Gene Expression across Clusters",
    RowDataTable1 = "Gene Search (Case-sensitive)"
)

original_getFullName <- iSEE:::.getFullName

modified_getFullName <- function(x) {
    panel_id <- iSEE:::.getEncodedName(x)

    if (panel_id %in% names(panel_titles)) {
        return(unname(panel_titles[panel_id]))
    }

    original_getFullName(x)
}

environment(modified_getFullName) <- new.env(
    parent = asNamespace("iSEE")
)

environment(modified_getFullName)$panel_titles <-
    panel_titles

environment(modified_getFullName)$original_getFullName <-
    original_getFullName

assignInNamespace(
    ".getFullName",
    modified_getFullName,
    ns = "iSEE"
)


###############
### run app
##############
iSEE(
    sce_pseudo,
    appTitle = "Hb_Rat_Fentanyl, snRNA-seq, pseudobulked",
    initial = initial,
   colormap = ExperimentColorMap(colData = list(
        cluster_atlas = function(n) {
            return(colData(sce_pseudo)$cluster_cols)
        }
    ))
)