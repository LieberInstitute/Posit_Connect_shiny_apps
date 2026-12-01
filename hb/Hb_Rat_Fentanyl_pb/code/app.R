library("SpatialExperiment")
library("iSEE")
library("shiny")
library("scuttle")
library("here")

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