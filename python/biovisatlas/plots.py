"""Plotting functions — the Python counterpart of the R `biovisatlas` package.

Each function below is a *scaffold*: the signature and docstring are defined,
but the body raises ``NotImplementedError``. Implement them one by one using
``theme.style_ax`` / ``set_theme`` and ``palettes.get_palette`` / ``get_cmap``
for a consistent look.
"""

import numpy as np
import pandas as pd

from .theme import style_ax, set_theme
from .palettes import get_palette, get_cmap, DIFF_COLORS


def _as_df(data):
    if isinstance(data, pd.DataFrame):
        return data
    if isinstance(data, np.ndarray):
        return pd.DataFrame(data)
    raise TypeError("Input must be a pandas DataFrame or numpy array.")


# --- Volcano -----------------------------------------------------------------

def volcano(df, logfc_col="log2FoldChange", pval_col="pvalue", label_col=None,
            p_cutoff=0.05, logfc_cutoff=1.0, top_n=10, ax=None, **kwargs):
    """Volcano plot: log2 fold change vs -log10(p-value)."""
    # TODO: implement — color up/down/ns via palettes.DIFF_COLORS.
    raise NotImplementedError("volcano() is not implemented yet.")


# --- MA plot -----------------------------------------------------------------

def ma(df, m_col="log2FoldChange", a_col="baseMean", pval_col=None, ax=None, **kwargs):
    """MA plot: log2 fold change (M) vs average expression (A)."""
    raise NotImplementedError("ma() is not implemented yet.")


# --- Heatmap -----------------------------------------------------------------

def heatmap(mat, scale="row", cmap="redblue", cluster=True, ax=None, **kwargs):
    """Clustered heatmap with optional row/column z-scoring."""
    raise NotImplementedError("heatmap() is not implemented yet.")


# --- PCA ---------------------------------------------------------------------

def pca(data, group=None, pc_x=0, pc_y=1, center=True, scale=False,
        palette="npg", ax=None, ellipse=True, **kwargs):
    """PCA scatter. `data` is features x samples matrix/DataFrame."""
    raise NotImplementedError("pca() is not implemented yet.")


# --- UMAP --------------------------------------------------------------------

def umap(data, group=None, n_neighbors=15, seed=42, palette="npg", ax=None, **kwargs):
    """UMAP scatter. Requires umap-learn."""
    raise NotImplementedError("umap() is not implemented yet.")


# --- Violin ------------------------------------------------------------------

def violin(df, value_col, group_col, palette="npg", ax=None, **kwargs):
    """Violin plot for a feature across groups."""
    raise NotImplementedError("violin() is not implemented yet.")


# --- Dot plot ----------------------------------------------------------------

def dotplot(df, feature_col, group_col, avg_col, pct_col, cmap="viridis", ax=None, **kwargs):
    """Seurat-style dot plot."""
    raise NotImplementedError("dotplot() is not implemented yet.")


# --- Enrichment --------------------------------------------------------------

def enrichment(df, term_col, pval_col, count_col=None, ratio_col=None,
               size_col=None, top_n=20, cmap="redblue", ax=None, **kwargs):
    """GO/KEGG bubble plot."""
    raise NotImplementedError("enrichment() is not implemented yet.")


# --- Kaplan-Meier ------------------------------------------------------------

def km(df, time_col="time", event_col="event", group_col=None,
       palette="npg", ax=None, **kwargs):
    """Kaplan-Meier survival curves."""
    raise NotImplementedError("km() is not implemented yet.")


# --- Forest plot -------------------------------------------------------------

def forest(df, term_col, hr_col, lower_col, upper_col, pval_col=None,
           palette="npg", ax=None, **kwargs):
    """Forest plot of hazard ratios (log scale)."""
    raise NotImplementedError("forest() is not implemented yet.")


# --- Correlation -------------------------------------------------------------

def corr(data, method="pearson", cmap="redblue", show_values=True, ax=None, **kwargs):
    """Correlation heatmap."""
    raise NotImplementedError("corr() is not implemented yet.")
