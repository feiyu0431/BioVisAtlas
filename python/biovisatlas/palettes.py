"""Curated journal-style color palettes, aligned with the R `biovisatlas` package."""

# Discrete categorical palettes (same hex values as R/palettes.R)
PALETTES = {
    "bv": ["#1F77B4", "#FF7F0E", "#2CA02C", "#D62728", "#9467BD",
           "#8C564B", "#E377C2", "#7F7F7F", "#BCBD22", "#17BECF"],
    "npg": ["#E64B35", "#4DBBD5", "#00A087", "#3C5488", "#F39B7F",
            "#8491B4", "#91D1C2", "#DC0000", "#7E6148", "#B09C85"],
    "nature": ["#E64B35", "#4DBBD5", "#00A087", "#3C5488", "#F39B7F",
               "#8491B4", "#91D1C2", "#DC0000", "#7E6148", "#B09C85"],
    "aaas": ["#3B4992", "#EE0000", "#008B45", "#631879", "#008280",
             "#BB0021", "#5F559B", "#A20056", "#808180", "#1B1919"],
    "science": ["#3B4992", "#EE0000", "#008B45", "#631879", "#008280",
                "#BB0021", "#5F559B", "#A20056", "#808180", "#1B1919"],
    "nejm": ["#BC3C29", "#0072B5", "#E18727", "#20854E", "#7876B1",
             "#6F99AD", "#FFDC91", "#EE4C97"],
    "lancet": ["#00468B", "#ED0000", "#42B540", "#0099B4", "#925E9F",
               "#FDAF91", "#AD002A", "#ADB6B6", "#1B1919"],
    "jama": ["#374E55", "#DF8F44", "#00A1D5", "#B24745", "#79AF97",
             "#6A6599", "#80796B"],
    "cell": ["#D81B60", "#1E88E5", "#00897B", "#7E57C2", "#F4511E",
             "#3949AB", "#43A047", "#FDD835", "#6D4C41", "#546E7A"],
    "d3": ["#1F77B4", "#FF7F0E", "#2CA02C", "#D62728", "#9467BD",
           "#8C564B", "#E377C2", "#7F7F7F", "#BCBD22", "#17BECF"],
    "tableau": ["#4E79A7", "#F28E2B", "#E15759", "#76B7B2", "#59A14F",
                "#EDC948", "#B07AA1", "#FF9DA7", "#9C755F", "#BAB0AC"],
    "ucscgb": ["#FF0000", "#FF9900", "#FFCC00", "#00CC00", "#6699FF",
               "#CC33FF", "#99991E"],
}

# Continuous gradients (colormap anchor colors)
CONTINUOUS = {
    "redblue": ["#2166AC", "#67A9CF", "#F7F7F7", "#EF8A62", "#B2182B"],
    "rdbu": ["#2166AC", "#67A9CF", "#F7F7F7", "#8392C4", "#B2182B"],
    "viridis": ["#440154", "#414487", "#2A788E", "#22A884", "#7AD151", "#FDE725"],
    "blues": ["#F7FBFF", "#C6DBEF", "#6BAED6", "#2171B5", "#08306B"],
    "reds": ["#FFF5F0", "#FCBBA1", "#FB6A4A", "#CB181D", "#67000D"],
    "spectral": ["#9E0142", "#D53E4F", "#F46D43", "#FDAE61", "#FEE08B",
                 "#E6F598", "#ABDDA4", "#66C2A5", "#3288BD", "#5E4FA2"],
}

# Differential colors
DIFF_COLORS = {"up": "#D62728", "down": "#1F77B4", "ns": "#BDBDBD"}


def _interpolate(colors, n):
    """Linearly interpolate a list of hex colors to `n` colors."""
    from matplotlib.colors import LinearSegmentedColormap

    cmap = LinearSegmentedColormap.from_list("_tmp", colors, N=n)
    return [cmap(i) for i in range(n)]


def get_palette(name="bv", n=None, as_cmap=False):
    """Return a list of colors (or a matplotlib colormap) from a named palette."""
    name = name.lower()
    if name in PALETTES:
        colors = PALETTES[name]
    elif name in CONTINUOUS:
        colors = CONTINUOUS[name]
    else:
        raise ValueError(
            f"Unknown palette '{name}'. Choose from: "
            f"{sorted(set(PALETTES) | set(CONTINUOUS))}"
        )
    if n is not None:
        colors = _interpolate(colors, n)
    if as_cmap:
        from matplotlib.colors import LinearSegmentedColormap

        return LinearSegmentedColormap.from_list(name, colors)
    return list(colors)


def get_cmap(name="viridis"):
    """Return a matplotlib colormap for a continuous palette."""
    return get_palette(name, as_cmap=True)
