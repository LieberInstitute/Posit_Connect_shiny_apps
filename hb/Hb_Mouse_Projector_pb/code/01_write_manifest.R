library("rsconnect")
library("here")
library("withr")

rsconnect::writeManifest(
    appDir = here::here("hb", "Hb_Mouse_Projector_pb", "code"),
    appFiles = c(
        "app.R"
    )
)