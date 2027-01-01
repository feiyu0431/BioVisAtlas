# Palette library

![Palette swatches](palette_catalog.png)

[HEX 索引](palette_catalog.csv) · [R 配色函数](palettes.R)

| 配色体系 | 角色 | 设计来源 |
|---|---|---|
| atlas | 分类 | 原始大类细胞的低饱和配色 |
| myeloid / endothelial / neutrophil | 分类 | 三套原始亚群配色 |
| group_classic / group_jade | 分组 | 原始蓝紫、灰紫青绿 |
| diverging / diverging_deep | 发散 | 变化量、NES、log2FC，零点为浅色 |
| expression / expression_z | 连续 / 发散 | 紫色表达值与 Z-score |
| modules | 分类 | 原始功能模块色 |
| shanshui | 分类 | 山水青绿、墨色、赭石（原创搭配） |
| macaron | 分类 | 柔和紫、青绿与粉黄 |
| dopamine | 分类 | 高饱和明亮色 |
| ink | 分类 | 深色墨绿、灰棕 |

```r
source("palettes/palettes.R")
bva_colors("shanshui", c("A","B","C"))
bva_named_colors("broad_cell", c("Mono/Mac","T cells"))
bva_style("macaron","diverging")
```

Figure 级别选一种风格，分类、分组、发散、连续值角色分离，不跨角色任意重用颜色。颜色不能替代统计信息：推荐使用线型、形状、透明度或直接标签辅佐，并在最终出版前模拟色觉缺陷、核对灰度可读性。这些色板尚未进行系统色觉缺陷或感知一致性 benchmark，不宣称已满足该标准。

注意：图中预览是精确 HEX 色块展示，不是 R 模板的真实渲染结果。山水、马卡龙、多巴胺的主题为本库原创色值组合，并非从特定艺术作品采样。
