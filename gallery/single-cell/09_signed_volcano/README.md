# 象限约束双向火山图

按 log2FC 符号强制上下调进入第一/第三象限；横轴是带符号的 |检测率差|，不是原始 pct.1-pct.2；纵轴截断 100。

## 输入列

`gene`, `log2FC`, `diff_pct`, `FDR`, `celltype`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/09_signed_volcano/plot.R
Rscript single-cell/09_signed_volcano/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
