# 细胞通讯和弦图

来自内皮脚本的环形通讯设计。箭头表示发送者到接收者；扇区为细胞类型，弦宽为通讯权重，颜色沿用细胞类型。各组扇区最大权重统一；仅显示各组实际存在的节点，不强制填补不存在的通讯。不能将权重直接解释为因果效应。

输入：`group,source,target,weight`。需要 circlize。

```bash
Rscript single-cell/17_communication_chord/plot.R
```

示例数据是合成数据。
