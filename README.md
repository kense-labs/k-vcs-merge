# k-vcs-merge

K0929 · 三路合并 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

三路文本合并引擎（base/ours/theirs），单方修改自动采纳、双方一致修改无冲突收敛、双方分歧修改报告冲突标记。

## 架构与安装

根门面 [`vcs_merge.k`](vcs_merge.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vcs_merge;`：

```sh
k add kense-labs/k-vcs-merge --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](vcs_merge.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 个文本符号值域的 base × ours × theirs 全 27 组三路合并判定。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
