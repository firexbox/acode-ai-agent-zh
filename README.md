# Acode AI Agent 中文版

[Acode](https://acode.app) 的 **AI Agent 插件**（`acode.ai.agent`）中文汉化版。

界面文字已全部翻译为简体中文（按钮、菜单、对话框、设置项、命令、工作日志等）。
技术名词（Bash / Grep / Glob / API key / Pi / OpenAI / ChatGPT 等）保留英文。

## 目录结构

| 路径 | 说明 |
|------|------|
| `plugin/` | 汉化后的插件全部文件（可重新打包） |
| `acode-ai-agent-zh-v0.6.1.zip` | 现成的安装包 |
| `zh.tsv` | 英文 ↔ 中文翻译对照表 |
| `apply.awk` | 字符串替换脚本（用于重新汉化） |
| `插件汉化指南.md` | 完整汉化过程文档（可复用到其他插件） |

## 安装

1. 下载 `acode-ai-agent-zh-v0.6.1.zip`。
2. 打开 Acode → 设置 → 插件 → 右上角 `+` → **本地（LOCAL）** → 选择该 zip → 安装并启用。
3. 重启 Acode（或禁用再启用该插件）生效。

> 前提：Acode 版本 ≥ 1002；使用前需在插件里配置你自己的模型服务（API key / 订阅）。

## 插件升级后如何重新汉化

插件升级会覆盖 `main.js`，需要重新汉化：

1. 拿到新版插件的 `main.js`。
2. 运行：`awk -v TR=zh.tsv -f apply.awk main.js > main.js.new && mv main.js.new main.js`
3. 用 `node --check main.js` 校验语法。
4. 重新打包或替换插件目录下的 `main.js`。

详见 `插件汉化指南.md`。

## 来源与协议

- 汉化基于 **Acode AI Agent v0.6.1**（原插件仓库 <https://github.com/Acode-Foundation/acode-ai-agent>，MIT 协议）。
- 仅翻译了界面文字，未修改任何功能逻辑；插件版权归原作者（Acode Foundation 及贡献者）所有。
