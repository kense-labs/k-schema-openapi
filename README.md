# k-schema-openapi

K 语言的接口描述读取库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

读取 OpenAPI 3.0 与 3.1 JSON 的版本、标题和路径数量，不解引用或生成客户端。

## 使用

```k
import schema_openapi from "kense-labs/k-schema-openapi@main";
```

[实际接口](schema_openapi.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为四个版本和缺字段、错误类型、合法对象的组合。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
