# BioVisAtlas: shared figure-level colour roles. Source from repository root.
bva_palettes <- list(
  atlas = c("#9284BB","#D7AA83","#83B7A4","#769CBD","#AEBB82","#A8AED1","#CD8EB4","#BB9BCB","#D18C85","#BC7889","#7884AF"),
  myeloid = c("#507EAA","#AB649B","#AAA2D0","#8064B0","#739FBD","#494E88"),
  endothelial = c("#D78086","#487E99","#DEC58C","#9185B1","#AD537C"),
  neutrophil = c("#36A89A","#8CAED2","#709E78","#32758A","#A9D4CF","#49576D"),
  shanshui = c("#52777A","#A7B6A1","#789285","#B7A18A","#49646D","#D0C4AB","#887C91","#A27E72"),
  macaron = c("#A89DBB","#87ADA2","#E8B8C5","#E9D0A0","#A3B8D9","#C6B1DA","#BBD2A5","#D9A896"),
  dopamine = c("#EE7E65","#6B9FE5","#F2C34F","#37A98A","#C879BB","#8366CC","#E7A160","#69BCCB"),
  ink = c("#31464C","#55756C","#799B91","#A8B4A3","#B39980","#7C6D85"),
  group_classic = c("#7195C3","#B66C9F"),
  group_jade = c("#A89DBB","#87ADA2"),
  diverging = c("#41649B","#F5F3F5","#A04F91"),
  diverging_deep = c("#244A85","#F5F3F5","#78266F"),
  expression = c("#F5F3F5","#D9C6E3","#AA7DBD","#78266F"),
  expression_z = c("#41649B","#F5F3F5","#864599"),
  modules = c("#8775B8","#B970A3","#C88F98","#526D9D","#79A99F","#6499BC","#AEBB82")
)
bva_colors <- function(name, labels = NULL) {
  if (!name %in% names(bva_palettes)) stop("Unknown palette: ", name)
  x <- bva_palettes[[name]]
  if (is.null(labels)) return(x)
  if (length(labels) > length(x)) stop("Palette has too few colors; choose a larger palette or provide your own.")
  if (anyDuplicated(labels) || anyNA(labels)) stop("Labels must be unique and non-missing.")
  setNames(x[seq_along(labels)], labels)
}
# One style, fixed semantic roles across panels.
bva_styles <- list(
  atlas = list(category="atlas", group="group_classic", diverging="diverging", sequential="expression"),
  shanshui = list(category="shanshui", group=c("#52777A","#A27E72"), diverging=c("#49646D","#F5F2EB","#A27E72"), sequential=c("#F5F2EB","#B7C5B5","#789285","#365C5C")),
  macaron = list(category="macaron", group="group_jade", diverging=c("#638F94","#F8F4F5","#A56C9F"), sequential=c("#F8F4F5","#D9C6E3","#AA7DBD","#78266F")),
  dopamine = list(category="dopamine", group=c("#37A98A","#C879BB"), diverging=c("#208D86","#F8F5F0","#C05B8C"), sequential=c("#FFF5DC","#F2C34F","#E7A160","#B96836"))
)
bva_style <- function(name = "atlas", role, labels = NULL) {
  if (!name %in% names(bva_styles) || !role %in% names(bva_styles[[name]])) stop("Unknown style/role")
  x <- bva_styles[[name]][[role]]
  if (length(x)==1L) x <- bva_colors(x)
  if (!is.null(labels)) {
    if (length(labels)>length(x) || anyDuplicated(labels) || anyNA(labels)) stop("Invalid labels or too few colors")
    x <- setNames(x[seq_along(labels)], labels)
  }
  x
}

# Named maps extracted from the four supplied scripts; keep labels fixed across figures.
bva_named <- list(
  broad_cell = setNames(bva_palettes$atlas,c("Mono/Mac","Neutrophils","Fibroblasts","Endothelial cells","Mural cells","B cells","T cells","DCs","Mast cells","Erythroid cells","Oligodendrocytes")),
  myeloid = setNames(bva_palettes$myeloid,c("Inflammatory monocytes","Inflammatory macrophages","Remodeling macrophages","Lipid-associated macrophages","Resident macrophages","Microglia")),
  endothelial = setNames(bva_palettes$endothelial,c("Angiogenic ECs","Arterial ECs","Capillary ECs","Venous ECs","Lymphatic ECs")),
  neutrophil = setNames(bva_palettes$neutrophil,c("Activated mature neutrophils","Mature neutrophils","Immunometabolic neutrophils","Inflammatory neutrophils","Immature neutrophils","Proliferating neutrophils")),
  demo_cell = setNames(bva_palettes$atlas[1:6],c("Myeloid","Neutrophil","Fibroblast","Endothelial","T cell","B cell")),
  demo_group = setNames(bva_palettes$group_classic,c("Control","Treatment"))
)
# Optional user overrides: set options(bva.cell_levels = c(...), bva.group_levels = c(...))
# once in a figure workflow, or add a fixed named map to this file.
bva_named_colors <- function(name, labels=NULL) {
  if(!name %in% names(bva_named)) stop("Unknown named palette: ",name)
  x <- bva_named[[name]]
  if(is.null(labels)) return(x)
  if(!all(labels %in% names(x))) stop("Palette lacks labels: ",paste(setdiff(labels,names(x)),collapse=", "))
  x[labels]
}
