# 细胞通讯有向环形网络

通讯权重统一映射线宽，箭头 source→target；不含自环。两组须使用可比较的权重。

## 输入列

`group`, `source`, `target`, `weight`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/14_communication_network/plot.R
Rscript single-cell/14_communication_network/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
