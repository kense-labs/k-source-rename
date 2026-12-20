# k-source-rename

K0913 · 重命名编辑计划 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

安全符号重命名编辑计划器，校验目标标识符语法、禁止重命名为关键字或与同作用域已有符号冲突，计算受影响引用编辑数。

## 架构与安装

根门面 [`source_rename.k`](source_rename.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import source_rename;`：

```sh
k add kense-labs/k-source-rename --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](source_rename.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：新名称合法性（合法/关键字/非法/空）、冲突标志与引用次数共 32 组重命名规划。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
