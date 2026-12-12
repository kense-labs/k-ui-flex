# k-ui-flex

K1202 · 弹性布局 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

单行或单列最多 64 项。按基础尺寸比例收缩、按增长权重分配余量，累计边界取整。允许嵌套，指针焦点排除禁用项，返回几何与焦点变化的重绘包围盒。整数缩放 1–8，坐标上界一百万。未处理换行、基线与完整 CSS 语义。

## 使用与验证

在消费项目运行 `k add kense-labs/k-ui-flex` 和 `k lock`，然后在源码中使用 `import ui_flex;`。

[实现](ui_flex.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

两项基础尺寸 2、4，宽度 -1–10、首项增长权重 -1–2、指针位置 0–11。逐像素按比例不等式判定分界，检查相邻、宽度守恒、焦点与失败保留。列嵌套、禁用和重绘另见端到端。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
