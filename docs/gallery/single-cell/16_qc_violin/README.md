# 单细胞 QC 小提琴图

每个指标独立纵轴，适用于过滤前后描述性 QC。

## 输入列

`sample`, `group`, `metric`, `value`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/16_qc_violin/plot.R
Rscript single-cell/16_qc_violin/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
