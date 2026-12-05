# TW_PVF-CH：长虹 PVF 目录树转换

对本地有权处理的长虹 `Script.pvf` 做格式互操作转换。输入已经有 classic 形式的头，目录树可使用 `private-rot3`；默认输出为 `classic-rot`。程序不联网、不运行客户端，不附游戏、登录器、PVF 实样或外部读取工具。

## 使用

需要 Python 3.10+。Windows 下把 `Script.pvf` 放在同目录，双击 `convert_default.cmd`。默认输出 `Script_tool_openable_classicrot.pvf` 和 `Script_tool_openable_classicrot.summary.json`，可用三个位置参数指定输入、输出和摘要。批处理会用 `--force` 覆盖已有输出，请先备份。

保留原 payload 的手动方式：

```powershell
python .\pvf_codec_converter.py convert --src .\Script.pvf --out .\Script_classic.pvf --no-normalize-token-magic
```

输入、输出和摘要必须使用不同路径。摘要可能包含本机路径、格式参数和条目名，请不要公开提交。

## 转换和验证

- 默认从目录前缀尝试识别编码。长虹的 `private-rot3` 与最终的 `classic-rot` 不是同一编码；工具重新编码目录，但复制已有头和等长的目录布局，不重排 payload。
- **默认会启用标记归一化**：只在符合规则的脚本条目上修改标记，可能改变 payload 字节。加 `--no-normalize-token-magic` 才会逐字节保留原 payload。输出明文目录也不等于解码整个档案内容。
- 写出后重读并重新解析目录。检查 `input_codec`、`output_codec`、`verify_output_codec`、`parsed_entries` 和 `verify_entries`。总字节数相同不等于 payload 一样。
- 未附真实长虹 PVF；不能从附带摘要推断所有版本或读档工具都兼容。
