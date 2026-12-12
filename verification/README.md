# 有限域契约验证

- 实现提交 `72018fd521dd531266149928446d06ffe14b3bc5`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为单行或单列最多 64 项。按基础尺寸比例收缩、按增长权重分配余量，累计边界取整。允许嵌套，指针焦点排除禁用项，返回几何与焦点变化的重绘包围盒。整数缩放 1–8，坐标上界一百万。未处理换行、基线与完整 CSS 语义。
- [独立判据及枚举](model.k) 生成 576 个观察值，期望为真的有 396 个，为假的有 180 个。
- 输入边界为两项基础尺寸 2、4，宽度 -1–10、首项增长权重 -1–2、指针位置 0–11。逐像素按比例不等式判定分界，检查相邻、宽度守恒、焦点与失败保留。列嵌套、禁用和重绘另见端到端。
- 契约文件 SHA-256 为 `6365e200be53fa013fd4a824722ac5cedb7ef6cfaa0574af0ad8b4f7abd7e35f`。

## 结果

```text
states: 1151 generated, 576 distinct, 0 left on queue, depth 2
actions (times enabled): Done=575 Evaluate=575
VERDICT: PASS
states: 1153 generated, 577 distinct, 0 left on queue, depth 2
actions (times enabled): Done=576 Evaluate=576
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `span * base / total` 改为 `span * base / (total + 1)` 后，第 108 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
