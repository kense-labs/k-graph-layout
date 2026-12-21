# 有限域契约验证

- 实现提交 `1c9926cd38983bf873ff45bf1b1b870cabe7c99f`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为整数力导向图布局迭代器，对相连节点施加弹簧引力并对非连节点施加斥力，将新坐标严格裁剪在 [0, box] 盒内。
- [独立判据及枚举](model.k) 生成 18 个观察值，期望为真的有 12 个，为假的有 6 个。
- 输入边界为画布大小 0..10、节点初始坐标与有无连边共 32 组力导向步进。
- 契约文件 SHA-256 为 `3d9199a6892528fa78bd970c602b86ca53ce9dc8cd2a6c51241132c243bf7704`。

## 结果

```text
states: 35 generated, 18 distinct, 0 left on queue, depth 2
actions (times enabled): Done=17 Evaluate=17
VERDICT: PASS
states: 37 generated, 19 distinct, 0 left on queue, depth 2
actions (times enabled): Done=18 Evaluate=18
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        let nx = graph_layout_core::clamp(x[u] + fx, 0, box_size);` 改为 `        let nx = x[u] + fx;` 后，第 6 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
