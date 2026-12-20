# 有限域契约验证

- 实现提交 `a23b7a40155abb6281a68df37fc47443f681b564`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为三角网格边折叠简化操作，将顶点 v1 合并至 v0、移除退化共享面片并更新拓扑面数，拒绝自环边或越界顶点。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 12 个，为假的有 4 个。
- 输入边界为合法边折叠、自环边、越界顶点与非共享边共 16 组网格简化验证。
- 契约文件 SHA-256 为 `0697c32acfcca31b3f0a7c4a6189d020d65cb309b1be71e34c9931e3920a7767`。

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

在临时副本把 `    if v0 == v1 || v0 < 0 || v1 < 0 || v0 >= vert_count || v1 >= vert_count {` 改为 `    if v0 < 0 || v1 < 0 || v0 >= vert_count || v1 >= vert_count {` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
