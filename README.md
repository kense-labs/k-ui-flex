# k-ui-flex

K1202 · 弹性布局 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

单行或单列最多 64 项。按基础尺寸比例收缩、按增长权重分配余量，累计边界取整。允许嵌套，指针焦点排除禁用项，返回几何与焦点变化的重绘包围盒。整数缩放 1–8，坐标上界一百万。未处理换行、基线与完整 CSS 语义。

## 架构与安装

公开接口与实现位于 [`ui_flex.k`](ui_flex.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ui_flex;`：

```sh
k add kense-labs/k-ui-flex --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](ui_flex.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：两项基础尺寸 2、4，宽度 -1–10、首项增长权重 -1–2、指针位置 0–11。逐像素按比例不等式判定分界，检查相邻、宽度守恒、焦点与失败保留。列嵌套、禁用和重绘另见端到端。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
