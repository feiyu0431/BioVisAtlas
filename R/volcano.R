# Volcano plot ---------------------------------------------------------------
#
# Module: differential expression / proteomics fold-change plots.
# Conventions: up = red, down = blue, ns = grey (see .bv_diff_colors in palettes.R).

#' Volcano plot
#'
#' Plots log2 fold change (x) against -log10(p-value) (y), coloring points as
#' up-regulated / down-regulated / not-significant.
#'
#' @param data A data.frame.
#' @param logfc_col Column name for log2 fold change.
#' @param pval_col Column name for p-value (or adjusted p-value).
#' @param label_col Optional column name for feature labels.
#' @param p_cutoff Significance threshold.
#' @param logfc_cutoff Absolute log2 fold-change threshold.
#' @param ... Additional arguments passed to \code{bv_theme()}.
#' @return A ggplot object.
#' @export
bv_volcano <- function(data, logfc_col = "log2FoldChange", pval_col = "pvalue",
                       label_col = NULL, p_cutoff = 0.05, logfc_cutoff = 1, ...) {
  # TODO: implement — use .require_cols(), .as_df(), bv_theme() from utils/theme.
  stop("bv_volcano() is not implemented yet.")
}

# MA plot --------------------------------------------------------------------

#' MA plot (mean-difference plot)
#'
#' Plots log2 fold change (M) against average expression (A).
#'
#' @param data A data.frame.
#' @param m_col Column name for log2 fold change.
#' @param a_col Column name for average expression.
#' @param pval_col Optional p-value column to color significance.
#' @param ... Additional arguments passed to \code{bv_theme()}.
#' @return A ggplot object.
#' @export
bv_ma <- function(data, m_col = "log2FoldChange", a_col = "baseMean",
                  pval_col = NULL, ...) {
  # TODO: implement.
  stop("bv_ma() is not implemented yet.")
}
