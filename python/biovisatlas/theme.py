"""Publication-ready matplotlib theme, aligned with the R `bv_theme()`."""

import matplotlib as mpl
import matplotlib.pyplot as plt


def set_theme(base_size=11, grid="y", font="DejaVu Sans"):
    """Configure matplotlib's global rcParams for a clean publication look."""
    mpl.rcParams.update({
        "font.size": base_size,
        "font.family": font,
        "axes.titlesize": base_size + 3,
        "axes.labelsize": base_size + 0.5,
        "axes.edgecolor": "black",
        "axes.linewidth": 0.6,
        "axes.spines.top": False,
        "axes.spines.right": False,
        "xtick.color": "black",
        "ytick.color": "black",
        "xtick.labelsize": base_size,
        "ytick.labelsize": base_size,
        "legend.frameon": False,
        "legend.fontsize": base_size - 0.5,
        "figure.dpi": 110,
        "savefig.dpi": 300,
        "savefig.bbox": "tight",
        "axes.grid": False,
    })
    if grid == "y":
        mpl.rcParams["axes.grid"] = True
        mpl.rcParams["grid.color"] = "#e5e5e5"
        mpl.rcParams["grid.linewidth"] = 0.4
        mpl.rcParams["grid.axis"] = "y"


def style_ax(ax, grid="y"):
    """Apply the clean look to a single Axes object."""
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)
    ax.tick_params(colors="black")
    if grid in ("y", "both"):
        ax.grid(axis="y", color="#e5e5e5", linewidth=0.4)
        ax.set_axisbelow(True)
    if grid == "both":
        ax.grid(axis="x", color="#e5e5e5", linewidth=0.4)


def save(fig, filename, dpi=300):
    """Save a figure at publication resolution."""
    fig.savefig(filename, dpi=dpi, bbox_inches="tight")
