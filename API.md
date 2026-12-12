# 用量计数聚合接口草案

建议导入名为 `business_meter`。以下为讨论用伪签名，未承诺 K ABI。

```text
collect_usage(input, options) -> Result
meter_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 业务单据和历史事件，首个夹具使用「为用量计数聚合构造最小有效业务单据和历史事件，调用 collect_usage。对照组覆盖同一批事件重放两次」 |
| 成功 | 返回变更记录与汇总，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。重复事件不得重复改变余额或状态 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
