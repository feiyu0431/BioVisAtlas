# Heatmap --------------------------------------------------------------------
#
# Module: expression / abundance matrices (features x samples).

#' Clustered heatmap
#'
#' Draws a heatmap of a numeric matrix, optionally with row/column clustering
#' and sample annotations. Prefer \pkg{pheatmap} / \pkg{ComplexHeatmap} when
#' available.
#'
#' @param mat A numeric matrix or data.frame (features in rows, samples in columns).
#' @param scale Scaling direction: \code{"row"}, \code{"column"}, or \code{"none"}.
#' @param cluster_rows,cluster_cols Logical; hierarchical clustering.
#' @param annotation_col Optional data.frame of sample annotations.
#' @param palette Continuous gradient palette name (default \code{"redblue"}).
#' @param ... Additional arguments.
#' @return A heatmap object (or ggplot for a fallback).
#' @export
bv_heatmap <- function(mat, scale = "row", cluster_rows = TRUE,
                       cluster_cols = TRUE, annotation_col = NULL,
                       palette = "redblue", ...) {
  # TODO: implement — use bv_palette(palette, 100) for the color scale.
  stop("bv_heatmap() is not implemented yet.")
}
