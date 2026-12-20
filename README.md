# k-schema-openapi

K0381 · 接口描述读取 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

读取 OpenAPI 3.0 与 3.1 JSON 的版本、标题和路径数量，不解引用或生成客户端。

## 架构与安装

公开接口与实现位于 [`schema_openapi.k`](schema_openapi.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import schema_openapi;`：

```sh
k add kense-labs/k-schema-openapi --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](schema_openapi.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：四个版本和缺字段、错误类型、合法对象的组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
