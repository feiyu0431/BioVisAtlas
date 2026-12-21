# Enrichment ----------------------------------------------------------------
#
# Module: GO / KEGG / pathway enrichment visualization.

#' Enrichment bubble plot
#'
#' Classic bubble plot: x = gene ratio, y = pathway term, dot size = gene count,
#' dot color = adjusted p-value.
#'
#' @param data A data.frame of enrichment results.
#' @param term_col Column with pathway/term names.
#' @param pval_col Column with (adjusted) p-value.
#' @param count_col Column with overlap count (dot size).
#' @param ratio_col Column with gene ratio, or use count_col + size_col.
#' @param size_col Optional column with pathway size.
#' @param top_n Keep the top N terms by p-value.
#' @param palette Continuous palette name.
#' @param ... Additional arguments passed to \code{bv_theme()}.
#' @return A ggplot object.
#' @export
bv_enrichment <- function(data, term_col, pval_col, count_col = NULL,
                          ratio_col = NULL, size_col = NULL, top_n = 20,
                          palette = "redblue", ...) {
  # TODO: implement — geom_point(aes(size = count, color = pval)) + bv_scale_color_c().
  stop("bv_enrichment() is not implemented yet.")
}
