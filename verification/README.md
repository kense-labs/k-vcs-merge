# 有限域契约验证

- 实现提交 `00812d2b457f0dd2fb6446dfa57bf588dbbaa50e`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为三路文本合并引擎（base/ours/theirs），单方修改自动采纳、双方一致修改无冲突收敛、双方分歧修改报告冲突标记。
- [独立判据及枚举](model.k) 生成 27 个观察值，期望为真的有 21 个，为假的有 6 个。
- 输入边界为3 个文本符号值域的 base × ours × theirs 全 27 组三路合并判定。
- 契约文件 SHA-256 为 `0f5fc4f3c6ebf968299cb69b90c2f1799a24ef9b6967e85efd0acb5850cb26fd`。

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

在临时副本把 `    if ours == theirs { return MergeResult { ok: true, rc: 0, conflict: false, merged: ours }; }` 改为 `    if false && ours == theirs { return MergeResult { ok: true, rc: 0, conflict: false, merged: ours }; }` 后，第 4 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
