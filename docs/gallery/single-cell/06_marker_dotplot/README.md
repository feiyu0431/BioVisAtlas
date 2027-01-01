# 分模块 Marker 气泡图

颜色表示 Z-score，面积表示表达比例；不重新计算表达。

## 输入列

`celltype`, `gene`, `module`, `expression_z`, `pct_expr`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/06_marker_dotplot/plot.R
Rscript single-cell/06_marker_dotplot/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
