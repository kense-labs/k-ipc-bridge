# k-ipc-bridge

K1118 · 跨运行时消息桥 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

跨运行时消息帧桥接器，校验帧魔数、协议版本、目标端点存活与负载边界。

## 架构与安装

根门面 [`ipc_bridge.k`](ipc_bridge.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ipc_bridge;`：

```sh
k add kense-labs/k-ipc-bridge --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ipc_bridge.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：目标运行时存活、帧魔数/版本与声明长度共 32 组帧转发校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
