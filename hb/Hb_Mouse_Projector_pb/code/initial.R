initial <- list()


################################################################################
# Settings for Feature assay plot 1
################################################################################

initial[["FeatureAssayPlot1"]] <- new(
    "FeatureAssayPlot",
    Assay = "logcounts",
    XAxis = "Column data",
    XAxisColumnData = "Projection_status",
    XAxisFeatureName = "Tox",
    XAxisFeatureSource = "---",
    XAxisFeatureDynamicSource = FALSE,
    YAxisFeatureName = "Tox",
    YAxisFeatureSource = "RowDataTable1",
    YAxisFeatureDynamicSource = TRUE,
    FacetRowBy = "None",
    FacetColumnBy = "Column data",
    FacetRowByColData = "cluster_atlas",
    FacetColumnByColData = "cluster_atlas",
    ColorByColumnData = "cluster_atlas",
    ColorByFeatureNameAssay = "logcounts",
    ColorBySampleNameColor = "#FF0000",
    TooltipColumnData = character(0),
    ShapeBy = "None",
    ShapeByColumnData = "cluster_atlas",
    SizeBy = "Column data",
    SizeByColumnData = "ncells",
    ColorBy = "Column data",
    ColorByDefaultColor = "#000000",
    ColorByFeatureName = "Tox",
    ColorByFeatureSource = "---",
    ColorByFeatureDynamicSource = FALSE,
    ColorBySampleName = "Hb_VTA_C1_M_Pos_BAO",
    ColorBySampleSource = "---",
    ColorBySampleDynamicSource = FALSE,
    SelectionAlpha = 0.1,
    ZoomData = numeric(0),
    BrushData = list(),
    VisualBoxOpen = FALSE,
    VisualChoices = "Color",
    ContourAdd = FALSE,
    ContourColor = "#0000FF",
    PointSize = 2,
    PointAlpha = 1,
    Downsample = FALSE,
    DownsampleResolution = 200,
    CustomLabels = FALSE,
    CustomLabelsText = "Hb_VTA_C1_M_Pos_BAO",
    FontSize = 2,
    LegendPointSize = 3,
    LegendPosition = "Bottom",
    HoverInfo = TRUE,
    LabelCenters = FALSE,
    LabelCentersBy = "cluster_atlas",
    LabelCentersColor = "#000000",
    VersionInfo = list(iSEE = structure(
        list(c(2L, 10L, 0L)),
        class = c("package_version", "numeric_version")
    )),
    PanelId = c(FeatureAssayPlot = 1L),
    PanelHeight = 600L,
    PanelWidth = 8L,
    SelectionBoxOpen = FALSE,
    RowSelectionSource = "---",
    ColumnSelectionSource = "---",
    DataBoxOpen = FALSE,
    RowSelectionDynamicSource = FALSE,
    ColumnSelectionDynamicSource = FALSE,
    RowSelectionRestrict = FALSE,
    ColumnSelectionRestrict = FALSE,
    SelectionHistory = list()
)


################################################################################
# Settings for Row data table 1
################################################################################

initial[["RowDataTable1"]] <- new(
    "RowDataTable",
    Selected = "Tox",
    Search = "",
    SearchColumns = c(
        "",
        "", "", "", "", "", ""
    ),
    HiddenColumns = character(0),
    VersionInfo = list(iSEE = structure(
        list(c(2L, 10L, 0L)),
        class = c(
            "package_version",
            "numeric_version"
        )
    )),
    PanelId = c(RowDataTable = 1L),
    PanelHeight = 600L,
    PanelWidth = 4L,
    SelectionBoxOpen = FALSE,
    RowSelectionSource = "---",
    ColumnSelectionSource = "---",
    DataBoxOpen = FALSE,
    RowSelectionDynamicSource = FALSE,
    ColumnSelectionDynamicSource = FALSE,
    RowSelectionRestrict = FALSE,
    ColumnSelectionRestrict = FALSE,
    SelectionHistory = list()
)


################################################################################
# Settings for Feature assay plot 2
################################################################################

initial[["FeatureAssayPlot2"]] <- new(
    "FeatureAssayPlot",
    Assay = "logcounts",
    XAxis = "Column data",
    XAxisColumnData = "cluster_atlas",
    XAxisFeatureName = "Tox",
    XAxisFeatureSource = "---",
    XAxisFeatureDynamicSource = FALSE,
    YAxisFeatureName = "Tox",
    YAxisFeatureSource = "RowDataTable1",
    YAxisFeatureDynamicSource = TRUE,
    FacetRowBy = "None",
    FacetColumnBy = "None",
    FacetRowByColData = "cluster_atlas",
    FacetColumnByColData = "cluster_atlas",
    ColorBy = "Column data",
    ColorByColumnData = "cluster_atlas",
    ColorByFeatureNameAssay = "logcounts",
    ColorBySampleNameColor = "#FF0000",
    TooltipColumnData = character(0),
    ShapeBy = "Column data",
    ShapeByColumnData = "Projection_status",
    SizeBy = "Column data",
    SizeByColumnData = "MitoRatio",
    ColorByDefaultColor = "#000000",
    ColorByFeatureName = "Tox",
    ColorByFeatureSource = "---",
    ColorByFeatureDynamicSource = FALSE,
    ColorBySampleName = "Hb_VTA_C1_M_Pos_BAO",
    ColorBySampleSource = "---",
    ColorBySampleDynamicSource = FALSE,
    SelectionAlpha = 0.1,
    ZoomData = numeric(0),
    BrushData = list(),
    VisualBoxOpen = FALSE,
    VisualChoices = "Color",
    ContourAdd = FALSE,
    ContourColor = "#0000FF",
    PointSize = 3,
    PointAlpha = 1,
    Downsample = FALSE,
    DownsampleResolution = 200,
    CustomLabels = FALSE,
    CustomLabelsText = "Hb_VTA_C1_M_Pos_BAO",
    FontSize = 2,
    LegendPointSize = 3,
    LegendPosition = "Bottom",
    HoverInfo = TRUE,
    LabelCenters = FALSE,
    LabelCentersBy = "cluster_atlas",
    LabelCentersColor = "#000000",
    VersionInfo = list(iSEE = structure(
        list(c(2L, 10L, 0L)),
        class = c("package_version", "numeric_version")
    )),
    PanelId = c(FeatureAssayPlot = 2L),
    PanelHeight = 600L,
    PanelWidth = 6L,
    SelectionBoxOpen = FALSE,
    RowSelectionSource = "---",
    ColumnSelectionSource = "---",
    DataBoxOpen = FALSE,
    RowSelectionDynamicSource = FALSE,
    ColumnSelectionDynamicSource = FALSE,
    RowSelectionRestrict = FALSE,
    ColumnSelectionRestrict = FALSE,
    SelectionHistory = list()
)

################################################################################
# Settings for Feature assay plot 3
################################################################################

initial[["FeatureAssayPlot3"]] <- new(
    "FeatureAssayPlot",
    Assay = "logcounts",
    XAxis = "Column data",
    XAxisColumnData = "Projection_status",
    XAxisFeatureName = "Tox",
    XAxisFeatureSource = "---",
    XAxisFeatureDynamicSource = FALSE,
    YAxisFeatureName = "Tox",
    YAxisFeatureSource = "RowDataTable1",
    YAxisFeatureDynamicSource = TRUE,
    FacetRowBy = "None",
    FacetColumnBy = "None",
    FacetRowByColData = "cluster_atlas",
    FacetColumnByColData = "cluster_atlas",
    ColorByColumnData = "cluster_atlas",
    ColorByFeatureNameAssay = "logcounts",
    ColorBySampleNameColor = "#FF0000",
    ShapeByColumnData = "cluster_atlas",
    SizeByColumnData = "age",
    TooltipColumnData = character(0),
    ShapeBy = "None",
    SizeBy = "None",
    ColorBy = "Column data",
    ColorByDefaultColor = "#000000",
    ColorByFeatureName = "Tox",
    ColorByFeatureSource = "---",
    ColorByFeatureDynamicSource = FALSE,
    ColorBySampleName = "Hb_VTA_C1_M_Pos_BAO",
    ColorBySampleSource = "---",
    ColorBySampleDynamicSource = FALSE,
    SelectionAlpha = 0.1,
    ZoomData = numeric(0),
    BrushData = list(),
    VisualBoxOpen = FALSE,
    VisualChoices = "Color",
    ContourAdd = FALSE,
    ContourColor = "#0000FF",
    PointSize = 2,
    PointAlpha = 1,
    Downsample = FALSE,
    DownsampleResolution = 200,
    CustomLabels = FALSE,
    CustomLabelsText = "Hb_VTA_C1_M_Pos_BAO",
    FontSize = 2,
    LegendPointSize = 2,
    LegendPosition = "Bottom",
    HoverInfo = TRUE,
    LabelCenters = FALSE,
    LabelCentersBy = "cluster_atlas",
    LabelCentersColor = "#000000",
    VersionInfo = list(iSEE = structure(
        list(c(2L, 10L, 0L)),
        class = c("package_version", "numeric_version")
    )),
    PanelId = c(FeatureAssayPlot = 3L),
    PanelHeight = 600L,
    PanelWidth = 6L,
    SelectionBoxOpen = FALSE,
    RowSelectionSource = "---",
    ColumnSelectionSource = "---",
    DataBoxOpen = FALSE,
    RowSelectionDynamicSource = FALSE,
    ColumnSelectionDynamicSource = FALSE,
    RowSelectionRestrict = FALSE,
    ColumnSelectionRestrict = FALSE,
    SelectionHistory = list()
)

################################################################################
# Settings for Reduced dimension plot 1
################################################################################

initial[["ReducedDimensionPlot1"]] <- new(
    "ReducedDimensionPlot",
    Type = "PCA",
    XAxis = 1L,
    YAxis = 2L,
    ColorBy = "Column data",
    ColorByColumnData = "cluster_atlas",
    ColorByFeatureNameAssay = "logcounts",
    ColorBySampleNameColor = "#FF0000",
    FacetRowBy = "None",
    FacetColumnBy = "None",
    FacetRowByColData = "cluster_atlas",
    FacetColumnByColData = "cluster_atlas",
    ShapeBy = "None",
    SizeBy = "None",
    ShapeByColumnData = "cluster_atlas",
    SizeByColumnData = "age",
    TooltipColumnData = character(0),
    ColorByDefaultColor = "#000000",
    ColorByFeatureName = "Tox",
    ColorByFeatureSource = "---",
    ColorByFeatureDynamicSource = FALSE,
    ColorBySampleName = "Hb_VTA_C1_M_Pos_BAO",
    ColorBySampleSource = "---",
    ColorBySampleDynamicSource = FALSE,
    SelectionAlpha = 0.1,
    ZoomData = numeric(0),
    BrushData = list(),
    VisualBoxOpen = FALSE,
    VisualChoices = "Color",
    ContourAdd = FALSE,
    ContourColor = "#0000FF",
    PointSize = 3,
    PointAlpha = 1,
    Downsample = FALSE,
    DownsampleResolution = 200,
    CustomLabels = FALSE,
    CustomLabelsText = "Hb_VTA_C1_M_Pos_BAO",
    FontSize = 1.8,
    LegendPointSize = 3,
    LegendPosition = "Bottom",
    HoverInfo = TRUE,
    LabelCenters = FALSE,
    LabelCentersBy = "cluster_atlas",
    LabelCentersColor = "#000000",
    VersionInfo = list(iSEE = structure(
        list(c(2L, 10L, 0L)),
        class = c(
            "package_version",
            "numeric_version"
        )
    )),
    PanelId = c(ReducedDimensionPlot = 1L),
    PanelHeight = 600L,
    PanelWidth = 5L,
    SelectionBoxOpen = FALSE,
    RowSelectionSource = "---",
    ColumnSelectionSource = "---",
    DataBoxOpen = FALSE,
    RowSelectionDynamicSource = FALSE,
    ColumnSelectionDynamicSource = FALSE,
    RowSelectionRestrict = FALSE,
    ColumnSelectionRestrict = FALSE,
    SelectionHistory = list()
)

################################################################################
# Settings for Complex heatmap 1
################################################################################

initial[["ComplexHeatmapPlot1"]] <- new(
    "ComplexHeatmapPlot",
    Assay = "logcounts",
    CustomRows = TRUE,
    CustomRowsText = "Kcng4\nWif1\nTac1\nChrna3\nSlc5a7\nChat\nGpr151\nHtr2c\nLpar1\nKcnh8\nCntnap4\nRai14\nSyt2\nNova1\nCCdc82\nUnc5d\nKcng4\nAnxa11\nJph1\nNeurod2\nIgfbpl1\nDlx6os1\nMyo5b\nEbf2\nSamd3\nCorin\nSynpo2\nOtx2os1\nKit",
    ClusterRows = FALSE,
    ClusterRowsDistance = "spearman",
    ClusterRowsMethod = "ward.D2",
    DataBoxOpen = FALSE,
    VisualChoices = "Annotations",
    ColumnData = c(
        "cluster_atlas",
        "subject"
    ),
    RowData = character(0),
    CustomBounds = FALSE,
    LowerBound = NA_real_,
    UpperBound = NA_real_,
    AssayCenterRows = TRUE,
    AssayScaleRows = TRUE,
    DivergentColormap = "blue < white < orange",
    ShowDimNames = "Rows",
    LegendPosition = "Right",
    LegendDirection = "Vertical",
    VisualBoxOpen = FALSE,
    NamesRowFontSize = 12,
    NamesColumnFontSize = 12,
    ShowColumnSelection = TRUE,
    OrderColumnSelection = TRUE,
    VersionInfo = list(iSEE = structure(
        list(c(2L, 10L, 0L)),
        class = c(
            "package_version",
            "numeric_version"
        )
    )),
    PanelId = c(ComplexHeatmapPlot = 1L),
    PanelHeight = 600L,
    PanelWidth = 7L,
    SelectionBoxOpen = FALSE,
    RowSelectionSource = "---",
    ColumnSelectionSource = "---",
    RowSelectionDynamicSource = FALSE,
    ColumnSelectionDynamicSource = FALSE,
    RowSelectionRestrict = FALSE,
    ColumnSelectionRestrict = FALSE,
    SelectionHistory = list()
)


