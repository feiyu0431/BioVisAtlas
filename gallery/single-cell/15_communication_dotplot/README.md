# 配体受体通讯气泡图

颜色通讯权重，面积 -log10(FDR)，共享两个分面的尺度。

## 输入列

`group`, `source`, `interaction`, `weight`, `FDR`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/15_communication_dotplot/plot.R
Rscript single-cell/15_communication_dotplot/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
