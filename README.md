# BioVisAtlas

Publication-ready visualization for multi-omics data.

R 为主（ggplot2）+ Python 补充（matplotlib/seaborn）。一套统一主题 + 期刊配色，
覆盖转录组 / 蛋白组 / 单细胞 / 富集与临床统计的常用图。

> 当前状态：**架构骨架已就绪，单细胞绘图素材库 v0.1.0 已加入。** R 包的正式绘图函数仍为脚手架；独立模板包含源码及合成示例。
> 详见 [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md)。

## 目录结构

```
R/          R 包源码（biovisatlas）：主题 / 配色 / 绘图模块
python/     Python 补充库（biovisatlas）：与 R 对齐的配色主题与绘图函数
docs/       架构文档与静态交互网站（GitHub Pages）
gallery/    单细胞绘图模板与配色库（源码）
website/    静态网站构建脚本
```

## 交互式单细胞绘图库

**[在线浏览 BioVisAtlas](https://feiyu0431.github.io/BioVisAtlas/)**（GitHub Pages 公开站点）。

- [单细胞模板索引](gallery/single-cell/README.md)：18 类模板、合成 CSV、R 绘图脚本及使用说明。
- [配色库](gallery/palettes/README.md)：15 套基础色板、4 种 Figure 级配色主题。
- [完整素材库 ZIP](docs/BioVisAtlas_SingleCell_v0.1.0.zip)。
- [网站维护及 GitHub Pages 部署](website/README.md)。GitHub Pages 需在仓库 Settings → Pages 选择 main /docs 启用后方可访问。

从仓库根目录运行：

```bash
cd gallery
Rscript install_dependencies.R
Rscript single-cell/01_umap/plot.R
```

所有示例均为合成数据。18 类模板 × 4 种 Figure 配色已由 GitHub Actions 在 R 4.3.3 中成功运行，网页加载实际 R 输出的无损图像，并提供每种主题的原始 PDF 合集。查看 [R 渲染清单](docs/previews/manifest.json) 和 [运行记录](https://github.com/feiyu0431/BioVisAtlas/actions/runs/53145504193)。

## 基础层（已实现，所有图表共享）

| R | Python | 说明 |
|---|---|---|
| `bv_theme()` | `set_theme()` / `style_ax()` | 统一出版主题 |
| `bv_palette()` | `get_palette()` / `get_cmap()` | 期刊配色（Nature/Science/Cell/NEJM/Lancet/JAMA…） |
| `bv_scale_color_d()` 等 | — | 离散 / 连续 scale |
| `bv_save()` | `save()` | 出版级导出（300 dpi） |

## 绘图层（脚手架，待实现）

| 模块 | R 函数 | Python 函数 |
|---|---|---|
| 差异表达 | `bv_volcano` `bv_ma` | `volcano` `ma` |
| 矩阵热图 | `bv_heatmap` | `heatmap` |
| 降维 | `bv_pca` `bv_umap` | `pca` `umap` |
| 表达分布 | `bv_violin` `bv_dotplot` | `violin` `dotplot` |
| 富集 | `bv_enrichment` | `enrichment` |
| 临床统计 | `bv_km` `bv_forest` `bv_corr` | `km` `forest` `corr` |

## 快速上手（R）

```r
# 本地开发安装
devtools::load_all()

library(biovisatlas)

# 主题与配色已可用
ggplot(mtcars, aes(wt, mpg, color = factor(cyl))) +
  geom_point() +
  bv_scale_color_d("npg") +
  bv_theme()
```

## 快速上手（Python）

```bash
pip install -e ./python
```

```python
import biovisatlas as bv
bv.set_theme()  # 应用统一主题
```

## 添加新图表

按 [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) 第 6 节的标准流程，R 与 Python 各加一个函数即可。

## License

MIT
