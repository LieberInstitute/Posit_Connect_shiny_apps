library(spatialLIBD)

# For testing on JHPCE
# setwd(here::here("code", "02_build_app"))
setwd('/r_data/lcollado/Posit_Connect_shiny_apps/misc/language_regions')

dataset = open_app_dataset("app_inputs")

qc_colors = c(
    `TRUE` = '#F4D35E',
    `FALSE` = '#0C5BB0'
)
dataset$spe$qc_would_drop_colors = qc_colors[
    as.character(dataset$spe$qc_would_drop)
]
dataset$spe$qc_would_drop_umi_colors = qc_colors[
    as.character(dataset$spe$qc_would_drop_umi)
]
dataset$spe$qc_would_drop_mito_colors = qc_colors[
    as.character(dataset$spe$qc_would_drop_mito)
]

run_app(
    dataset = dataset,
    sce_layer = NULL,
    modeling_results = NULL,
    sig_genes = NULL,
    docs_path = "www",
    title = "Fisher collab",
    spe_discrete_vars = c(
        "qc_would_drop", "qc_would_drop_umi", "qc_would_drop_mito",
        "domains_banksy_res0_1", "domains_banksy_res0_15",
        "domains_banksy_res0_2", "domains_banksy_res0_25",
        "domains_banksy_res0_3"
    ),
    spe_continuous_vars = c(
        "sum_umi", "sum_gene", "expr_chrM", "expr_chrM_ratio",
        "degradation_time_min"
    ),
    default_cluster = "domains_banksy_res0_2",
    auto_crop_default = FALSE
)
