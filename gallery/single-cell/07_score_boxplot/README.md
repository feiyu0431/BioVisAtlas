# 功能评分箱线图

示例每个点为生物学样本汇总值；不默认做细胞级显著性检验。

## 输入列

`sample`, `group`, `celltype`, `module`, `score`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/07_score_boxplot/plot.R
Rscript single-cell/07_score_boxplot/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
