# 有限域契约验证

- 实现提交 `232c4c7e604e75979df0edf3ed51216a2c22e541`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为读取 OpenAPI 3.0 与 3.1 JSON 的版本、标题和路径数量，不解引用或生成客户端。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 2 个，为假的有 14 个。
- 输入边界为四个版本和缺字段、错误类型、合法对象的组合。
- 契约文件 SHA-256 为 `152cf13a57bdefc7a1010564a28586924d930606bee56e36840b08a0638cd3c2`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !ok || version.len < 5 || version.len > 32 || !(version[..4] == "3.0." || version[..4] == "3.1.") { return false; }` 改为 `    if !ok || version.len < 5 || version.len > 32 || !(version[..4] == "3.0." || version[..4] == "3.2.") { return false; }` 后，第 4 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
