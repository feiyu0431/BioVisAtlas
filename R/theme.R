# Unified publication theme --------------------------------------------------

#' A consistent publication-ready ggplot2 theme
#'
#' A clean theme built on \code{theme_classic()} that strips chart junk, keeps
#' subtle grid lines where useful, and standardizes font sizes for figure panels.
#' Apply it last so it overrides any earlier theme layers.
#'
#' @param base_size Base font size in points (default 11).
#' @param base_family Font family (default \code{""} = system default).
#' @param grid Grid lines to keep: \code{"y"} (default, major y only),
#'   \code{"both"}, or \code{"none"}.
#' @param legend.position Legend position, passed to \code{theme()}
#'   (default \code{"right"}).
#' @param aspect.ratio Optional fixed aspect ratio (e.g. \code{1} for square).
#' @return A \code{theme} object.
#' @export
#' @examples
#' library(ggplot2)
#' ggplot(mtcars, aes(wt, mpg)) + geom_point() + bv_theme()
bv_theme <- function(base_size = 11, base_family = "", grid = c("y", "both", "none"),
                     legend.position = "right", aspect.ratio = NULL) {
  grid <- match.arg(grid)
  th <- ggplot2::theme_classic(base_size = base_size, base_family = base_family) +
    ggplot2::theme(
      text = ggplot2::element_text(family = base_family, colour = "black"),
      axis.text = ggplot2::element_text(colour = "black", size = base_size),
      axis.title = ggplot2::element_text(colour = "black", size = base_size + 0.5),
      axis.line = ggplot2::element_line(colour = "black", linewidth = 0.5),
      axis.ticks = ggplot2::element_line(colour = "black", linewidth = 0.5),
      legend.text = ggplot2::element_text(size = base_size - 0.5),
      legend.title = ggplot2::element_text(size = base_size),
      legend.position = legend.position,
      plot.title = ggplot2::element_text(size = base_size + 3, face = "bold",
                                         hjust = 0.5),
      plot.subtitle = ggplot2::element_text(hjust = 0.5),
      strip.background = ggplot2::element_blank(),
      strip.text = ggplot2::element_text(size = base_size, face = "bold"),
      panel.spacing = ggplot2::unit(1, "lines")
    )

  if (grid == "y") {
    th <- th + ggplot2::theme(
      panel.grid.major.y = ggplot2::element_line(colour = "grey90", linewidth = 0.4),
      panel.grid.minor = ggplot2::element_blank(),
      panel.grid.major.x = ggplot2::element_blank()
    )
  } else if (grid == "both") {
    th <- th + ggplot2::theme(
      panel.grid.major = ggplot2::element_line(colour = "grey90", linewidth = 0.4),
      panel.grid.minor = ggplot2::element_blank()
    )
  } else {
    th <- th + ggplot2::theme(panel.grid = ggplot2::element_blank())
  }

  if (!is.null(aspect.ratio)) {
    th <- th + ggplot2::theme(aspect.ratio = aspect.ratio)
  }
  th
}

#' Save a plot at publication resolution
#'
#' Thin wrapper around \code{ggplot2::ggsave} with journal-friendly defaults.
#'
#' @param plot A ggplot object (defaults to last plot).
#' @param filename Output filename.
#' @param width,height Figure width/height in inches.
#' @param dpi Resolution (default 300).
#' @param ... Additional arguments passed to \code{ggplot2::ggsave}.
#' @export
bv_save <- function(plot = ggplot2::last_plot(), filename, width = 7, height = 5,
                    dpi = 300, ...) {
  ggplot2::ggsave(filename, plot = plot, width = width, height = height,
                  dpi = dpi, ...)
}
