# 分组 UMAP

共享坐标尺度与细胞颜色；保持同一嵌入空间。

## 输入列

`UMAP1`, `UMAP2`, `celltype`, `group`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/02_split_umap/plot.R
Rscript single-cell/02_split_umap/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
