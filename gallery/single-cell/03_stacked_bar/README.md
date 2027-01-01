# 细胞比例堆积柱状图

分母为每组总细胞数；不是差异丰度统计检验。

## 输入列

`group`, `celltype`, `count`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/03_stacked_bar/plot.R
Rscript single-cell/03_stacked_bar/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
