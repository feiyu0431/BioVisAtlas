# Survival & clinical plots ---------------------------------------------------
#
# Module: Kaplan-Meier survival, Cox forest, correlation heatmap.

#' Kaplan-Meier survival curve
#'
#' Draws survival curves with confidence intervals and optional log-rank p-value.
#' Uses \pkg{survminer} when available, otherwise a plain \pkg{ggplot2} step plot.
#'
#' @param data A data.frame with time, event, and optional group columns.
#' @param time_col,event_col Column names for time and event (1 = event).
#' @param group_col Optional column defining strata.
#' @param palette Discrete palette name.
#' @param ... Additional arguments passed to \code{bv_theme()}.
#' @return A ggplot object (or survminer plot).
#' @export
bv_km <- function(data, time_col = "time", event_col = "event",
                  group_col = NULL, palette = "npg", ...) {
  # TODO: implement — survival::survfit() + geom_step.
  stop("bv_km() is not implemented yet.")
}

#' Forest plot for hazard ratios (Cox regression)
#'
#' @param data A data.frame with one row per variable.
#' @param term_col Column with variable names.
#' @param hr_col,lower_col,upper_col Columns with HR and CI bounds.
#' @param pval_col Optional column with p-values.
#' @param ... Additional arguments passed to \code{bv_theme()}.
#' @return A ggplot object.
#' @export
bv_forest <- function(data, term_col, hr_col, lower_col, upper_col,
                      pval_col = NULL, ...) {
  # TODO: implement — log-scale HR with error bars + reference line at 1.
  stop("bv_forest() is not implemented yet.")
}

#' Correlation heatmap
#'
#' @param data A numeric matrix or data.frame (samples in columns).
#' @param method Correlation method: \code{"pearson"} or \code{"spearman"}.
#' @param palette Continuous palette name.
#' @param ... Additional arguments passed to \code{bv_theme()}.
#' @return A ggplot object.
#' @export
bv_corr <- function(data, method = "pearson", palette = "redblue", ...) {
  # TODO: implement — stats::cor() + geom_tile.
  stop("bv_corr() is not implemented yet.")
}
