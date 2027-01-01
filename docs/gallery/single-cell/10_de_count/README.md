# 细胞类型差异基因双向计数图

用 FDR 与绝对 log2FC 双阈值；计数不是细胞数。

## 输入列

`gene`, `log2FC`, `diff_pct`, `FDR`, `celltype`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/10_de_count/plot.R
Rscript single-cell/10_de_count/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
