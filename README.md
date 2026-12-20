# k-geometry-simplify

K1831 · 网格简化 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

三角网格边折叠简化操作，将顶点 v1 合并至 v0、移除退化共享面片并更新拓扑面数，拒绝自环边或越界顶点。

## 架构与安装

根门面 [`geometry_simplify.k`](geometry_simplify.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geometry_simplify;`：

```sh
k add kense-labs/k-geometry-simplify --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](geometry_simplify.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法边折叠、自环边、越界顶点与非共享边共 16 组网格简化验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
