# Palettes --------------------------------------------------------------------

#' Curated journal-style color palettes
#'
#' Hex values adapted from the widely used \pkg{ggsci} / Tableau palettes, which
#' reproduce the house styles of major journals. They are bundled here so the
#' package has zero hard dependency on \pkg{ggsci}.
#'
#' @noRd
.bv_palettes <- list(
  # Default: colorblind-safe categorical set
  bv = c("#1F77B4", "#FF7F0E", "#2CA02C", "#D62728", "#9467BD",
         "#8C564B", "#E377C2", "#7F7F7F", "#BCBD22", "#17BECF"),
  npg = c("#E64B35", "#4DBBD5", "#00A087", "#3C5488", "#F39B7F",
          "#8491B4", "#91D1C2", "#DC0000", "#7E6148", "#B09C85"),
  nature = c("#E64B35", "#4DBBD5", "#00A087", "#3C5488", "#F39B7F",
             "#8491B4", "#91D1C2", "#DC0000", "#7E6148", "#B09C85"),
  aaas = c("#3B4992", "#EE0000", "#008B45", "#631879", "#008280",
           "#BB0021", "#5F559B", "#A20056", "#808180", "#1B1919"),
  science = c("#3B4992", "#EE0000", "#008B45", "#631879", "#008280",
              "#BB0021", "#5F559B", "#A20056", "#808180", "#1B1919"),
  nejm = c("#BC3C29", "#0072B5", "#E18727", "#20854E", "#7876B1",
           "#6F99AD", "#FFDC91", "#EE4C97"),
  lancet = c("#00468B", "#ED0000", "#42B540", "#0099B4", "#925E9F",
             "#FDAF91", "#AD002A", "#ADB6B6", "#1B1919"),
  jama = c("#374E55", "#DF8F44", "#00A1D5", "#B24745", "#79AF97",
           "#6A6599", "#80796B"),
  cell = c("#D81B60", "#1E88E5", "#00897B", "#7E57C2", "#F4511E",
           "#3949AB", "#43A047", "#FDD835", "#6D4C41", "#546E7A"),
  d3 = c("#1F77B4", "#FF7F0E", "#2CA02C", "#D62728", "#9467BD",
         "#8C564B", "#E377C2", "#7F7F7F", "#BCBD22", "#17BECF"),
  tableau = c("#4E79A7", "#F28E2B", "#E15759", "#76B7B2", "#59A14F",
              "#EDC948", "#B07AA1", "#FF9DA7", "#9C755F", "#BAB0AC"),
  ucscgb = c("#FF0000", "#FF9900", "#FFCC00", "#00CC00", "#6699FF",
             "#CC33FF", "#99991E")
)

# Differential colors for volcano / MA plots
.bv_diff_colors <- c(
  up   = "#D62728",   # up-regulated   (red)
  down = "#1F77B4",   # down-regulated (blue)
  ns   = "#BDBDBD"    # not significant (grey)
)

# Continuous gradients (diverging / sequential)
.bv_continuous <- list(
  redblue  = c("#2166AC", "#67A9CF", "#F7F7F7", "#EF8A62", "#B2182B"),
  rdbu     = c("#2166AC", "#67A9CF", "#F7F7F7", "#8392C4", "#B2182B"),
  viridis  = c("#440154", "#414487", "#2A788E", "#22A884", "#7AD151", "#FDE725"),
  blues    = c("#F7FBFF", "#C6DBEF", "#6BAED6", "#2171B5", "#08306B"),
  reds     = c("#FFF5F0", "#FCBBA1", "#FB6A4A", "#CB181D", "#67000D"),
  spectral = c("#9E0142", "#D53E4F", "#F46D43", "#FDAE61", "#FEE08B",
               "#E6F598", "#ABDDA4", "#66C2A5", "#3288BD", "#5E4FA2")
)

#' List available palette names
#' @noRd
.bv_palette_names <- function() {
  c(names(.bv_palettes), names(.bv_continuous))
}

#' Return a color vector from a named palette
#'
#' @param palette Palette name: one of \code{"bv"}, \code{"npg"} / \code{"nature"},
#'   \code{"aaas"} / \code{"science"}, \code{"nejm"}, \code{"lancet"},
#'   \code{"jama"}, \code{"cell"}, \code{"d3"}, \code{"tableau"}, \code{"ucscgb"},
#'   or a continuous gradient: \code{"redblue"}, \code{"rdbu"}, \code{"viridis"},
#'   \code{"blues"}, \code{"reds"}, \code{"spectral"}.
#' @param n Number of colors to return (interpolated via \code{colorRampPalette}
#'   when larger than the base palette).
#' @return A character vector of hex colors.
#' @export
#' @examples
#' bv_palette("npg", 6)
#' bv_palette("redblue", 100)
bv_palette <- function(palette = "bv", n = NULL) {
  palette <- tolower(palette)
  if (palette %in% names(.bv_palettes)) {
    cols <- .bv_palettes[[palette]]
    if (is.null(n)) return(cols)
    return(grDevices::colorRampPalette(cols)(n))
  }
  if (palette %in% names(.bv_continuous)) {
    cols <- .bv_continuous[[palette]]
    if (is.null(n)) return(cols)
    return(grDevices::colorRampPalette(cols)(n))
  }
  stop("Unknown palette '", palette, "'. Choose from: ",
       paste(.bv_palette_names(), collapse = ", "))
}

#' Discrete color scale (color aesthetic)
#' @inheritParams bv_palette
#' @export
bv_scale_color_d <- function(palette = "bv", ...) {
  cols <- bv_palette(palette)
  ggplot2::scale_color_manual(values = cols, ...)
}

#' Discrete fill scale
#' @inheritParams bv_palette
#' @export
bv_scale_fill_d <- function(palette = "bv", ...) {
  cols <- bv_palette(palette)
  ggplot2::scale_fill_manual(values = cols, ...)
}

#' Continuous color scale (color aesthetic)
#' @inheritParams bv_palette
#' @export
bv_scale_color_c <- function(palette = "viridis", ...) {
  cols <- bv_palette(palette)
  ggplot2::scale_color_gradientn(colours = cols, ...)
}

#' Continuous fill scale
#' @inheritParams bv_palette
#' @export
bv_scale_fill_c <- function(palette = "viridis", ...) {
  cols <- bv_palette(palette)
  ggplot2::scale_fill_gradientn(colours = cols, ...)
}
