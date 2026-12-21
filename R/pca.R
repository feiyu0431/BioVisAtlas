# Dimensionality reduction ---------------------------------------------------
#
# Module: PCA / UMAP scatter plots for single-cell and bulk data.

#' PCA scatter plot
#'
#' Runs PCA on a feature-by-sample matrix, or plots precomputed coordinates.
#' Groups are colored and optionally wrapped in confidence ellipses.
#'
#' @param data A numeric matrix (features x samples) or a data.frame of coords.
#' @param group Optional vector of group labels.
#' @param pc_x,pc_y Principal components to plot.
#' @param center,scale. Logical; passed to \code{prcomp}.
#' @param ellipse Draw confidence ellipses (default TRUE).
#' @param palette Discrete palette name.
#' @param ... Additional arguments passed to \code{bv_theme()}.
#' @return A ggplot object.
#' @export
bv_pca <- function(data, group = NULL, pc_x = 1, pc_y = 2,
                   center = TRUE, scale. = FALSE, ellipse = TRUE,
                   palette = "npg", ...) {
  # TODO: implement — use stats::prcomp() + bv_scale_color_d(palette) + bv_theme().
  stop("bv_pca() is not implemented yet.")
}

#' UMAP scatter plot
#'
#' Runs UMAP (via \pkg{umap}) on a feature-by-sample matrix, or plots
#' precomputed coordinates.
#'
#' @param data A numeric matrix (features x samples) or a data.frame of coords.
#' @param group Optional vector of group labels.
#' @param n_neighbors UMAP parameter.
#' @param seed Random seed.
#' @param ... Additional arguments passed to \code{bv_theme()}.
#' @return A ggplot object.
#' @export
bv_umap <- function(data, group = NULL, n_neighbors = 15, seed = 42, ...) {
  # TODO: implement.
  stop("bv_umap() is not implemented yet.")
}
