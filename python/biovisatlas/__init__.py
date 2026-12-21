"""biovisatlas — publication-ready visualization for multi-omics data (Python)."""

from .theme import set_theme, style_ax, save
from .palettes import get_palette, get_cmap, DIFF_COLORS
from . import plots
from .plots import (
    volcano, ma, heatmap, pca, umap, violin, dotplot,
    enrichment, km, forest, corr,
)

__version__ = "0.1.0"
__all__ = [
    "set_theme", "style_ax", "save",
    "get_palette", "get_cmap", "DIFF_COLORS",
    "volcano", "ma", "heatmap", "pca", "umap", "violin", "dotplot",
    "enrichment", "km", "forest", "corr",
]
