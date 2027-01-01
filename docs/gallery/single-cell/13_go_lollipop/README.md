# GO 双向棒棒糖图

方向来自上/下调基因集，横轴绝对刻度为富集显著性。

## 输入列

`term`, `module`, `direction`, `FDR`, `count`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/13_go_lollipop/plot.R
Rscript single-cell/13_go_lollipop/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
