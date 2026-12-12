# 有限域契约验证

- 实现提交 `4ecfb7fa8386792c91897cfcee2a9f0275f7fe7b`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为定长 1024 位集合，单点增删、查询及逐字节并集。
- [独立判据及枚举](model.k) 生成 1028 个观察值，期望为真的有 1024 个，为假的有 4 个。
- 输入边界为枚举 −2 至 1025，跨字节并集和越界写保护。
- 契约文件 SHA-256 为 `b0036466e0c8f80d2473a4aca7a872b6c49e7c9d2de43dcc58f73f8451c4504d`。

## 结果

```text
states: 2055 generated, 1028 distinct, 0 left on queue, depth 2
actions (times enabled): Done=1027 Evaluate=1027
VERDICT: PASS
states: 2057 generated, 1029 distinct, 0 left on queue, depth 2
actions (times enabled): Done=1028 Evaluate=1028
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if i < 0 || i >= 1024 { return false; }` 改为 `    if i < 1 || i >= 1024 { return false; }` 后，第 2 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
