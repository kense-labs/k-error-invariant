# k-error-invariant

K0079 · 运行时约束检查 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

运行时约束检查与违规账本，区分提示(0)、强制(1)与致命(2)级别，记录首次违规规则号并按级别返回通过或失败。

## 架构与安装

根门面 [`error_invariant.k`](error_invariant.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import error_invariant;`：

```sh
k add kense-labs/k-error-invariant --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](error_invariant.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：枚举约束成立/不成立与严重级别 -1..3，验证违规计数、致命标志置位与首违规则保留。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
