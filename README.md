# k-publish-hyphenation

K1949 · 排版断行字典 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

排版断行音节切分器，基于元音-辅音音节边界规则并强制左右最小保留字长 (left_min >= 2, right_min >= 2)，拒绝非字母词。

## 架构与安装

根门面 [`publish_hyphenation.k`](publish_hyphenation.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import publish_hyphenation;`：

```sh
k add kense-labs/k-publish-hyphenation --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](publish_hyphenation.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：长短英文单词、非字母非法词与最小保留边界共 16 组断行切分验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
