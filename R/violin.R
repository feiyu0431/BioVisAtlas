# Violin & dot plots ---------------------------------------------------------
#
# Module: feature expression/abundance across groups (single-cell / bulk).

#' Violin plot for a feature across groups
#'
#' @param data A data.frame.
#' @param value_col Column with the numeric values.
#' @param group_col Column with group labels.
#' @param palette Discrete palette name.
#' @param ... Additional arguments passed to \code{bv_theme()}.
#' @return A ggplot object.
#' @export
bv_violin <- function(data, value_col, group_col, palette = "npg", ...) {
  # TODO: implement — geom_violin + bv_scale_fill_d(palette) + bv_theme().
  stop("bv_violin() is not implemented yet.")
}

#' Dot plot (Seurat-style) for features x groups
#'
#' Dot size encodes the fraction of samples/cells expressing a feature, and
#' color encodes the average expression.
#'
#' @param data A long-format data.frame with one row per feature-group.
#' @param feature_col,group_col Column names for features and groups.
#' @param avg_col Column with average expression.
#' @param pct_col Column with percent expressed (0-100).
#' @param palette Continuous palette name.
#' @param ... Additional arguments passed to \code{bv_theme()}.
#' @return A ggplot object.
#' @export
bv_dotplot <- function(data, feature_col, group_col, avg_col, pct_col,
                       palette = "viridis", ...) {
  # TODO: implement — geom_point(aes(size = pct, color = avg)) + bv_scale_color_c().
  stop("bv_dotplot() is not implemented yet.")
}
