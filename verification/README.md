# 有限域契约验证

- 实现提交 `98028c6c5277b19a51d1b2f836ae082e29405c23`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为箱线图五数概括与异常值围栏计算器，按已排序四分位计算 IQR 与上下 Tukey 异常值围栏（1.5x IQR）。
- [独立判据及枚举](model.k) 生成 27 个观察值，期望为真的有 10 个，为假的有 17 个。
- 输入边界为Q1/中位数/Q3 单调顺序与负值/常数分布共 48 组箱线图验证。
- 契约文件 SHA-256 为 `20ee69a64639b3a72226d4909d209a5e8bf500b7a7a0e56458798b1e8959613f`。

## 结果

```text
states: 53 generated, 27 distinct, 0 left on queue, depth 2
actions (times enabled): Done=26 Evaluate=26
VERDICT: PASS
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let iqr = q3 - q1;` 改为 `    let iqr = 0;` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
