# 有限域契约验证

- 实现提交 `e8b83f8a6db4e9fef83b7c81be9009203c450b16`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为读取 OIDC 发现文档，匹配根发行者和 HTTPS JWKS 地址。未验证 ID Token 或密钥轮换。调用方管理已连通的套接字及超时。仅本地 HTTP/1.1 模拟，要求 Content-Length，正文上限 1 MiB。无 TLS 或真实服务验证。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 8 个，为假的有 56 个。
- 输入边界为8 组发行者交叉匹配，错误后输出保持。
- 契约文件 SHA-256 为 `25a0ce10ff0f8c666b5889d749c73582f3f680a5b30407d2b692069d86a23ba8`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !a || !b || issuer != expected || !starts_with(issuer, "https://") || !starts_with(keys, "https://") || keys.len <= 8 || !safe_field(keys) { return false; }` 改为 `    if !a || !b || issuer == expected || !starts_with(issuer, "https://") || !starts_with(keys, "https://") || keys.len <= 8 || !safe_field(keys) { return false; }` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
