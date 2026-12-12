# k-collections-bitset

K 语言的动态位集合库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

定长 1024 位集合，单点增删、查询及逐字节并集。

## 使用

```k
import collections_bitset from "kense-labs/k-collections-bitset@main";
```

[实际接口](collections_bitset.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为枚举 −2 至 1025，跨字节并集和越界写保护。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
