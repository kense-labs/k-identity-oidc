# k-identity-oidc

K 语言的身份发现库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

读取 OIDC 发现文档，匹配根发行者和 HTTPS JWKS 地址。未验证 ID Token 或密钥轮换。调用方管理已连通的套接字及超时。仅本地 HTTP/1.1 模拟，要求 Content-Length，正文上限 1 MiB。无 TLS 或真实服务验证。

## 使用

```k
import identity_oidc from "kense-labs/k-identity-oidc@main";
```

[实际接口](identity_oidc.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为8 组发行者交叉匹配，错误后输出保持。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
