# 分块功能评分热图

输入已有标准化评分；缺失值灰色，不默认为零。

## 输入列

`celltype`, `group`, `module`, `feature`, `z`

## 使用

从仓库根目录运行：

```bash
Rscript single-cell/11_module_heatmap/plot.R
Rscript single-cell/11_module_heatmap/plot.R my_input.csv my_output
```

示例数据均为合成数据，无生物学结论。输出 PDF 与 300 dpi PNG。
