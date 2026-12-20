# k-graph-layout

K0780 · 力导向布局 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

整数力导向图布局迭代器，对相连节点施加弹簧引力并对非连节点施加斥力，将新坐标严格裁剪在 [0, box] 盒内。

## 架构与安装

根门面 [`graph_layout.k`](graph_layout.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import graph_layout;`：

```sh
k add kense-labs/k-graph-layout --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](graph_layout.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：画布大小 0..10、节点初始坐标与有无连边共 32 组力导向步进。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
