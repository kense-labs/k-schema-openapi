# 有限域契约验证

- 实现提交 `e374bf50d490388bf0d2a3bf3e28527ecfa830ea`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为读取 OpenAPI 3.0 与 3.1 JSON 的版本、标题和路径数量，不解引用或生成客户端。
- [独立判据及枚举](model.k) 生成 20 个观察值，期望为真的有 6 个，为假的有 14 个。
- 输入边界为四个版本和缺字段、错误类型、合法对象的组合。
- 契约文件 SHA-256 为 `b0ae68ac73723f68dcf3083263fe1b18f9360f7abd5640f59bd268bfaa891d5b`。

## 结果

```text
states: 39 generated, 20 distinct, 0 left on queue, depth 2
actions (times enabled): Done=19 Evaluate=19
VERDICT: PASS
states: 41 generated, 21 distinct, 0 left on queue, depth 2
actions (times enabled): Done=20 Evaluate=20
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if !(version[..4] == "3.0." || version[..4] == "3.1.") { return false; }` 改为 `if !(version[..4] == "3.0." || version[..4] == "3.2.") { return false; }` 后，第 4 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
