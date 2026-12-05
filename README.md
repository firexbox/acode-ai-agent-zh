# Acode AI Agent 中文版

[Acode](https://acode.app) 的 **AI Agent 插件**（`acode.ai.agent`）的简体中文汉化版。

> **上游项目**：[Acode-Foundation/acode-ai-agent](https://github.com/Acode-Foundation/acode-ai-agent)（MIT License）
> 本项目**仅翻译界面文字**为简体中文，未改动任何功能逻辑。

## 这是什么

Acode AI Agent 是 Acode（Android 代码编辑器）的 AI 编码代理插件：以编辑器标签页形式打开，
读取/编辑你的项目、搜索网络、在 Terminal 文件夹上运行 shell 命令，模型服务由你自己接入。

其核心来自 [Pi](https://github.com/earendil-works/pi)（`@earendil-works/pi-durable` / `pi-ai` 1.5.2）：
提供商接入、持久会话、上下文压缩、队列、重试，以及 `read` / `write` / `edit` / `bash` 等工具。

本仓库是其 **v0.6.1 的中文汉化版**：按钮、菜单、对话框、设置项、命令、工作日志等界面文字已全部译为
简体中文；Bash / Grep / Glob / API key / Pi / OpenAI / ChatGPT 等技术名词保留英文。

## 主要功能

- 接入多种模型提供商（OpenRouter、OpenAI、Anthropic、Gemini、DeepSeek 等），支持 API key 与订阅登录
- 工作区工具：读取/编辑文件、搜索（`grep` / `glob`）、列出目录
- 终端工具：在 Acode Terminal 文件夹上运行 shell 命令
- 子代理、Codemode（脚本并行调用工具）、技能（skills）、提示模板
- 权限模式（询问 / 允许编辑 / 完全访问）、改动预览与撤销
- 会话分支、上下文压缩、导入/导出（Pi CLI JSONL）

## 目录结构

| 路径 | 说明 |
|------|------|
| `plugin/` | 汉化后的插件全部文件（可重新打包） |
| `acode-ai-agent-zh-v0.6.1.zip` | 现成安装包 |
| `zh.tsv` | 英文 ↔ 中文翻译对照表（270+ 条） |
| `apply.awk` | 字符串替换脚本 |
| `插件汉化指南.md` | 完整汉化过程文档（可复用到其他插件） |

## 安装

1. 在 [Releases](../../releases) 下载 `acode-ai-agent-zh-v0.6.1.zip`。
2. Acode → 设置 → 插件 → 右上角 `+` → **本地（LOCAL）** → 选择该 zip → 安装并启用。
3. 重启 Acode（或禁用再启用该插件）生效。

> 前提：Acode 版本 ≥ 1002；使用前需在插件里配置你自己的模型服务（API key / 订阅）。

## 插件升级后如何重新汉化

插件升级会覆盖 `main.js`，需要重新汉化：

```bash
awk -v TR=zh.tsv -f apply.awk main.js > main.js.new && mv main.js.new main.js
node --check main.js   # 校验语法
```

详见 `插件汉化指南.md`。

## 协议

- 上游项目使用 **MIT License**，版权 `Copyright (c) 2025 Acode Foundation`。
- 本汉化同样以 **MIT License** 发布，见 [LICENSE](LICENSE)。
- 仅翻译界面文字，未修改功能逻辑；插件版权归原作者（Acode Foundation 及贡献者）所有。
