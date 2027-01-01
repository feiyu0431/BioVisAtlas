# BioVisAtlas | Single-cell visualization collection

面向论文多 panel figure 的 R 绘图素材库。绘图与生物学分析分离：可使用 Seurat、SCOP、AUCell、CellChat 等计算结果，转成统一的 CSV 后复用模板；不绑定具体科研项目。

## 快速使用

```bash
Rscript install_dependencies.R
Rscript single-cell/01_umap/plot.R
Rscript single-cell/09_signed_volcano/plot.R
Rscript tests/render_all.R
```

在仓库根目录运行。每个模板包括 plot.R、example.csv、README.md。可自行修改脚本顶部参数，并通过命令行传入真实 CSV 与独立输出目录：
```bash
Rscript single-cell/06_marker_dotplot/plot.R my_data.csv my_output
```

PNG 300 dpi 与 PDF 输出到模板的 output/ 子目录（或用户指定目录）。

- [单细胞图形索引](single-cell/README.md)：18 类模板。
- [配色库](palettes/README.md)：原始脚本配色及四种 Figure 风格。
- [Seurat 转换助手](adapters/seurat.R)：提取 UMAP、细胞比例、差异分析结果。

## Figure 级一致性

每个模板顶部的 style 可设为 atlas、shanshui、macaron、dopamine。保持同一论文或 figure 的 style 一致；分类色、分组色、连续渐变和发散色使用不同角色。自定义数据需要预先固定映射，例如在加载 _common.R 后使用：

```r
options(bva.group_levels = c("Control", "Treatment"))
options(bva.cell_levels = c("Myeloid", "Neutrophil", "Fibroblast",
                            "Endothelial", "T cell", "B cell"))
```

对于默认 atlas 风格，原脚本的四套细胞命名色表会自动匹配已知标签。使用其他命名时，请确保所有分面、图和文件设置相同 levels。分类色数量不足时主动报错，不循环使用颜色。功能评分、显著性和通讯的统计结果由使用者提供，不把细胞当作独立生物学重复。

## 示例及验证状态

所有 CSV 都是固定种子生成的合成示例，未包含原始数据、研究项目路径、实验组真实名称或分析结果。绘图脚本采用 ggplot2 等标准包，和弦图使用 circlize。当前构建环境没有 R/Rscript，因此此次交付尚未进行实际 R 渲染；运行 tests/render_all.R 可生成并核验全套图。配色预览图仅展示真实 HEX 色值。

原始四份研究脚本未纳入仓库。新文件为独立的可合并模块；如已有同名 README.md，保留原文并合并必要章节，不覆盖原内容。

## 合并到现有 BioVisAtlas 仓库

已核对目标仓库 main 分支具有 R/、python/、docs/、DESCRIPTION、NAMESPACE、README.md 等已有 R 包骨架。
本次将独立绘图库放在新的 `gallery/` 目录中，避免覆盖原包的 bv_palette()、bv_theme() 或其他接口。
解压 ZIP 后，将 gallery/ 合并至仓库根目录；在已有主 README.md 中增加链接 `[Single-cell gallery](gallery/README.md)`。
若希望 R 包构建忽略此素材目录，在原有 .Rbuildignore 中另加一行 `^gallery$`，保留原有规则。
从 gallery/ 目录运行前文的示例命令。未来将评估、测试后的模板重构进 R/ 的正式 bv_* 接口。
