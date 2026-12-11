#   Serve the MD spatial-domain app and its pseudobulk summaries.

library(spatialLIBD)
library(markdown)
library(qs2)
library(Polychrome)

#   For interactive testing at JHPCE
# setwd(here::here('code', '04_shiny', 'MD_domain'))
setwd('/r_data/lcollado/Posit_Connect_shiny_apps/illumina_MD_domain')

discrete_vars = c('^ManualAnnotation$', '^(cell_types|spatial_domains)_res[0-9_]+$')
continuous_vars = c(
    'sum_umi', 'sum_gene', 'expr_chrM', 'expr_chrM_ratio'
)
main_cluster_var = 'spatial_domains_res0_45'

## spatialLIBD uses golem
options("golem.app.prod" = TRUE)

## You need this to enable shinyapps to install Bioconductor packages
options(repos = BiocManager::repositories())

dataset = open_app_dataset('app_inputs')
spe = dataset$spe
spe_pb = qs_read('spe_pb_domain.qs2')
modeling_results = qs_read('modeling_results_domain.qs2')
sig_genes = qs_read('sig_genes_domain.qs2')

if (!setequal(spe[[main_cluster_var]], spe_pb[[main_cluster_var]])) {
    stop('The cell and pseudobulk datasets have different cluster labels')
}
labels = levels(spe[[main_cluster_var]])
cluster_colors = setNames(glasbey.colors(length(labels) + 1L)[-1L], labels)
spe_pb[[main_cluster_var]] = factor(
    spe_pb[[main_cluster_var]], levels = labels
)

spe_pb[[paste0(main_cluster_var, "_colors")]] = cluster_colors[
    as.character(spe_pb[[main_cluster_var]])
]
spe[[paste0(main_cluster_var, "_colors")]] = cluster_colors[
    as.character(spe[[main_cluster_var]])
]
dataset$spe = spe

## Deploy the website
run_app(
    dataset = dataset,
    sce_layer = spe_pb,
    modeling_results = modeling_results,
    sig_genes = sig_genes,
    title = "Illumina Br8667 MD Spatial Domains",
    spe_discrete_vars = colnames(colData(spe))[
        grepl(paste(discrete_vars, collapse = "|"), colnames(colData(spe)))
    ],
    spe_continuous_vars = continuous_vars,
    default_cluster = main_cluster_var,
    docs_path = 'www',
    is_stitched = TRUE
)
