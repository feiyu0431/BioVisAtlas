# 分模块 GSEA 气泡图

颜色 NES，面积 -log10(FDR)（截断 10），透明度表示显著性；缺失检验用灰叉。

## 输入列

`celltype`, `module`, `pathway`, `NES`, `FDR`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/12_gsea_dotplot/plot.R
Rscript single-cell/12_gsea_dotplot/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
