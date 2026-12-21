# Internal helpers -----------------------------------------------------------

#' Require columns, stop with a clear message if missing
#' @noRd
.require_cols <- function(data, cols) {
  missing <- setdiff(cols, colnames(data))
  if (length(missing) > 0) {
    stop("Missing required column(s): ", paste(missing, collapse = ", "),
         "\nAvailable columns: ", paste(colnames(data), collapse = ", "))
  }
  invisible(TRUE)
}

#' Coerce to data.frame / tibble-friendly input
#' @noRd
.as_df <- function(x) {
  if (is.data.frame(x)) return(x)
  if (is.matrix(x)) return(as.data.frame(x))
  stop("Input must be a data.frame or matrix.")
}

#' Use ggrepel when available, otherwise plain text labels
#' @noRd
.label_layer <- function(...) {
  if (requireNamespace("ggrepel", quietly = TRUE)) {
    ggrepel::geom_text_repel(..., max.overlaps = 30, size = 3, segment.size = 0.3)
  } else {
    ggplot2::geom_text(..., check_overlap = TRUE, size = 3)
  }
}

#' Split a color palette into a diverging gradient (for red-white-blue)
#' @noRd
.div_gradient <- function(n = 100, low = "#2166AC", mid = "#F7F7F7", high = "#B2182B") {
  grDevices::colorRampPalette(c(low, mid, high))(n)
}

#' Scale a numeric vector to [0, 1] range (used by dotplot sizing)
#' @noRd
.rescale01 <- function(x) {
  r <- range(x, na.rm = TRUE)
  if (diff(r) == 0) return(rep(0.5, length(x)))
  (x - r[1]) / diff(r)
}
