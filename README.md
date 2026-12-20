# k-messaging-pubsub

K0571 · 发布订阅接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

发布订阅主题投递回执引擎：校验主题名与关闭状态、消息体积上限、分配单调序列号并计算扇出投递数。

## 架构与安装

根门面 [`messaging_pubsub.k`](messaging_pubsub.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import messaging_pubsub;`：

```sh
k add kense-labs/k-messaging-pubsub --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](messaging_pubsub.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：主题开关状态、订阅者数、消息体字节上限与非法主题名组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
