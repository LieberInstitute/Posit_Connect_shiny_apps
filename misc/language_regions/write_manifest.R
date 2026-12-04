local({
    app_dir <- here::here("misc", "language_regions")
    # Keep the prepared dataset on shared storage rather than in the bundle.
    app_files <- c("app.R", "www")
    repos <- c(
        BiocManager::repositories(version = "3.22"),
        BPCells = "https://bnprks.r-universe.dev"
    )

    withr::with_options(
        list(repos = repos),
        rsconnect::writeManifest(appDir = app_dir, appFiles = app_files)
    )
})
