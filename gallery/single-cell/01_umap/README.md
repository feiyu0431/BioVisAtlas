# 细胞注释 UMAP

左下角坐标箭头、固定细胞颜色；输入已经完成的降维坐标。

## 输入列

`UMAP1`, `UMAP2`, `celltype`, `group`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/01_umap/plot.R
Rscript single-cell/01_umap/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
