# BioVisAtlas 架构说明

> 生信绘图库 —— R 为主（ggplot2）+ Python 补充（matplotlib/seaborn）。
> 定位：先做个人研究工具箱，结构上预留开源化空间。

## 1. 目录结构

```
BioVisAtlas/
├── DESCRIPTION            # R 包元数据、依赖（Imports / Suggests）
├── NAMESPACE              # 导出的函数清单（与 R/*.R 的 @export 一一对应）
├── LICENSE                # MIT
├── .Rbuildignore          # 构建时忽略的路径
├── .gitignore
├── R/                     # —— R 包源码 ——
│   ├── biovisatlas-package.R   # 包入口 / 包级文档
│   ├── theme.R                 # 基础层：统一出版主题 bv_theme() + bv_save()
│   ├── palettes.R              # 基础层：期刊配色 bv_palette() + scale 系列
│   ├── utils.R                 # 基础层：内部工具函数（.require_cols 等）
│   ├── volcano.R               # 绘图层：bv_volcano / bv_ma
│   ├── heatmap.R               # 绘图层：bv_heatmap
│   ├── pca.R                   # 绘图层：bv_pca / bv_umap
│   ├── violin.R                # 绘图层：bv_violin / bv_dotplot
│   ├── enrichment.R            # 绘图层：bv_enrichment
│   └── km.R                    # 绘图层：bv_km / bv_forest / bv_corr
├── python/                # —— Python 补充 ——
│   ├── pyproject.toml          # 打包配置
│   └── biovisatlas/
│       ├── __init__.py         # 包入口，导出全部绘图函数
│       ├── theme.py            # 基础层：set_theme() / style_ax() / save()
│       ├── palettes.py         # 基础层：get_palette() / get_cmap()
│       └── plots.py            # 绘图层：与 R 一一对应的函数（脚手架）
└── docs/
    └── ARCHITECTURE.md         # 本文档
```

## 2. 分层架构

所有绘图函数都建立在两个基础层之上，保证全库视觉一致：

```
┌────────────────────────────────────────────┐
│  绘图层  bv_volcano / bv_pca / bv_km ...   │
├────────────────────────────────────────────┤
│  基础层  bv_theme() 统一主题                │
│          bv_palette() 期刊配色              │
│          .require_cols() 等内部工具         │
└────────────────────────────────────────────┘
```

**写图时只依赖基础层，不重复造轮子** —— 这是本库最重要的约定。

## 3. 命名约定

| 类别 | 约定 | 示例 |
|------|------|------|
| 函数前缀 | `bv_`（BioVis 缩写） | `bv_volcano` |
| 主题 | `bv_theme()` | — |
| 配色 | `bv_palette()` | — |
| 离散 scale | `bv_scale_color_d()` / `bv_scale_fill_d()` | — |
| 连续 scale | `bv_scale_color_c()` / `bv_scale_fill_c()` | — |
| 内部工具 | 以 `.` 开头，不导出 | `.require_cols()` |
| 文件命名 | 按主题分组，一个文件一个模块 | `volcano.R` |
| Python | 函数同名（去掉 `bv_`），模块小写 | `plots.volcano()` |

## 4. 配色系统（palettes.R / palettes.py）

- **离散**：`bv`（默认，色盲友好）、`npg`/`nature`、`aaas`/`science`、
  `nejm`、`lancet`、`jama`、`cell`、`d3`、`tableau`、`ucscgb`。
- **连续**：`redblue`/`rdbu`（差异热图）、`viridis`、`blues`、`reds`、`spectral`。
- **差异色**（火山图/MA 图）：`up=红`、`down=蓝`、`ns=灰`（`.bv_diff_colors`）。
- 新增配色：在 `.bv_palettes` / `.bv_continuous` 列表里加一个 hex 向量即可，
  `bv_palette()` 会自动支持。

## 5. 依赖管理原则

- **Imports**（安装时强制）：`ggplot2`、`dplyr`、`tidyr`、`tibble`、`scales`、
  `RColorBrewer` —— 保证基础图开箱即用。
- **Suggests**（按需，运行时用 `requireNamespace()` 判断）：`survival`、
  `survminer`、`pheatmap`、`ComplexHeatmap`、`ggrepel`、`umap`、`Rtsne`、
  `clusterProfiler`、`patchwork` 等。
- 新增依赖时，先想清楚是「核心」还是「可选」，放入对应区块。

## 6. 添加一个新的绘图函数（标准流程）

以「新增一个箱线图 `bv_box`」为例：

### R 侧

1. 新建 `R/box.R`，写函数脚手架：

```r
#' Box plot across groups
#'
#' @param data A data.frame.
#' @param value_col,group_col Column names.
#' @param ... Additional arguments passed to \code{bv_theme()}.
#' @return A ggplot object.
#' @export
bv_box <- function(data, value_col, group_col, ...) {
  data <- .as_df(data)
  .require_cols(data, c(value_col, group_col))
  ggplot2::ggplot(data, ggplot2::aes(x = .data[[group_col]], y = .data[[value_col]])) +
    ggplot2::geom_boxplot() +
    bv_theme(...)
}
```

2. 在 `NAMESPACE` 里加一行 `export(bv_box)`。
3. 若用到新的 Suggests 包，在 `DESCRIPTION` 里登记。

### Python 侧

1. 在 `python/biovisatlas/plots.py` 里加：

```python
def box(df, value_col, group_col, ax=None, **kwargs):
    """Box plot across groups."""
    raise NotImplementedError("box() is not implemented yet.")
```

2. 在 `python/biovisatlas/__init__.py` 的 `__all__` 和 import 里补上。

## 7. 未来开源化时的补强清单

- [ ] `man/` 文档：用 roxygen2 生成（当前 NAMESPACE 为手写，保持同步）。
- [ ] `tests/testthat/`：单元测试 + 快照测试。
- [ ] `vignettes/`：分主题的使用教程。
- [ ] `data/`：内置示例数据集。
- [ ] CI：`usethis::use_github_actions()`（R CMD check）+ Python lint。
- [ ] 版本号规范（SemVer）与 `NEWS.md`。
