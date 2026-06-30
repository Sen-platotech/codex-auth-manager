# 🔐 Codex Auth Manager

> **Codex 多账号管理器** — 一键导入、切换、管理多个 ChatGPT 账号的 Codex 认证配置。

[![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)](bin/codex-auth)
[![License](https://img.shields.io/badge/License-MIT-purple.svg)](LICENSE)

---

## 问题

[Codex CLI](https://github.com/openai/codex) 支持使用 ChatGPT 会话认证来代替 API Key。通过 [codex-auth-helper Chome 扩展](https://github.com/zhishile/codex-auth-helper) 可以导出 `auth.json` 文件。

但如果你有**多个 ChatGPT 账号**（如个人号、工作号、备用号），或者需要**频繁切换账号**，就会遇到：

1. 每次导出 auth.json 都需要手动复制到 `~/.codex/auth.json`
2. 没有地方记录哪个文件对应哪个账号（邮箱/订阅计划）
3. 想切换账号时需要重新导出覆盖
4. 无法快速查看当前用的是哪个账号

## 解决方案

**Codex Auth Manager** 提供了一个简单的 CLI 工具 `codex-auth`，让你可以：

- **导入** auth.json 并起个名字（如 `work`、`personal`）
- **列出**所有已保存的账号及信息
- **一键切换**当前 Codex 使用的账号
- **自动检测** ~/Downloads 中的最新 auth 文件并导入

配合 [Claude Code](#-集成-claude-code) 使用，说一句话即可完成全套操作。

---

## 快速开始

### 前置条件

- 安装了 [codex-auth-helper Chrome 扩展](https://github.com/zhishile/codex-auth-helper)
- 安装了 [Codex CLI](https://github.com/openai/codex)
- 已登录 [ChatGPT](https://chatgpt.com/) 并导出了 `auth.json`

### 安装

```bash
# 克隆仓库
git clone https://github.com/shenzhishi/codex-auth-manager.git
cd codex-auth-manager

# 一键安装
bash install.sh
```

安装后 `codex-auth` 命令即可使用。

### 第一条命令

```bash
# 从 Downloads 自动检测最新 auth.json 并导入
codex-auth auto
```

就是这么简单。它会自动解析你的邮箱、订阅计划，并立即切换 Codex 到这个账号。

---

## 使用教程

### 场景一：导入一个新账号

```bash
codex-auth import ~/Downloads/auth.json work
# ✓ 已导入 profile: work (xxx@gmail.com)
# ✓ 已切换到: work (xxx@gmail.com)
```

不指定名字的话，会自动从邮箱推断：

```bash
codex-auth import ~/Downloads/auth.json
# 自动推断 profile 名为邮箱 @ 前部分，比如 "shenzhe2580"
```

### 场景二：查看所有已保存的账号

```bash
codex-auth list
# ━━━ 已保存的账号 ━━━
# PROFILE              EMAIL                            PLAN     STATUS
# ──────────────────────────────────────────────────────────────
# work                 xxx@gmail.com                    plus     ← 当前
# personal             yyy@gmail.com                    free
```

### 场景三：切换到另一个账号

```bash
codex-auth switch personal
# ✓ 已切换到: personal (yyy@gmail.com)
```

### 场景四：从 Downloads 自动导入最新 auth 文件

```bash
# 前台导出后，直接运行：
codex-auth auto
# ✓ 检测到: auth (1).json (2026-06-30 18:03:05)
# ✓ 已导入 profile: xxx (xxx@gmail.com)
# ✓ 已切换到: xxx (xxx@gmail.com)
```

### 场景五：查看当前用的账号

```bash
codex-auth current
# ━━━ 当前激活的账号 ━━━
#   Profile: work
#   文件: /Users/shen/.codex/auth.json
#   Account: b1124522-9a3f-4594-b400-bbf83c0d1118
#   大小: 7036 bytes
```

### 场景六：重命名或删除账号

```bash
# 重命名
codex-auth rename work primary

# 删除
codex-auth delete personal
```

---

## 命令参考

| 命令 | 说明 |
|------|------|
| `codex-auth import <文件路径> [profile名]` | 导入 auth.json 为命名 profile |
| `codex-auth auto [profile名]` | 从 ~/Downloads 自动检测并导入最新 auth |
| `codex-auth list` | 列出所有 profile |
| `codex-auth switch <profile名>` | 切换到指定 profile |
| `codex-auth current` | 查看当前激活的 profile |
| `codex-auth show <profile名>` | 查看 profile 详细信息 |
| `codex-auth delete <profile名>` | 删除 profile |
| `codex-auth rename <旧名> <新名>` | 重命名 profile |
| `codex-auth help` | 显示帮助 |

### 存储位置

- **Profiles 目录:** `~/.codex-auth-profiles/<profile名>/`
- **Profile 内容:** `auth.json` + `meta.json`（含 email、plan、imported_at）
- **Codex 激活文件:** `~/.codex/auth.json`

环境变量 `CODEX_AUTH_PROFILES_DIR` 可自定义 profiles 存储路径。

---

## 集成 Claude Code

本项目包含 [CLAUDE.md](CLAUDE.md)，将其放入项目根目录或合并到已有的 CLAUDE.md 中，Claude Code 就能理解你的意图，自动执行相关命令：

| 你说 | Claude Code 自动执行 |
|------|---------------------|
| "下载了新的 auth" / "更新账号" | `codex-auth auto` |
| "换账号" / "切换到 work" | 先 `codex-auth list` 列出，再 `switch` |
| "看看有哪些账号" | `codex-auth list` |
| "当前是什么账号" | `codex-auth current` |

---

## 安全

- codex-auth **不会** 将任何数据发送到云端或第三方
- 所有 profile 文件存储在 `~/.codex-auth-profiles/` 本地目录
- auth.json 包含了 ChatGPT 会话凭证，**不应** 提交到 git 或分享给他人
- 建议在 `.gitignore` 中添加 `.codex-auth-profiles/`（本仓库已配置）

---

## 文件结构

```
codex-auth-manager/
├── bin/
│   └── codex-auth        # CLI 工具（纯 bash）
├── CLAUDE.md              # Claude Code 集成指令
├── install.sh             # 一键安装脚本
├── LICENSE                # MIT 许可证
└── README.md              # 本文件
```

---

## 参考文献与致谢

本项目的设计和实现参考了以下项目：

### [codex-auth-helper](https://github.com/zhishile/codex-auth-helper)

**Codex 认证助手** — 一款 Chrome 扩展程序，通过在浏览器安全地读取 ChatGPT 会话配置，导出符合 Codex 规范的 `auth.json` 文件。它解决了用手机号验证的痛点，实现了 100% 纯本地的会话凭证导出。

Codex Auth Manager 在此基础上解决了**多账号管理**和**自动化切换**的问题，两者配合使用形成完整的工作流。

### [Codex CLI](https://github.com/openai/codex)

OpenAI 官方开源的基于命令行的 AI 编程工具。支持通过 ChatGPT 会话认证（放在 `~/.codex/auth.json`）来调用 API，让开发者可以不使用独立 API Key 就能使用 Codex 的全部功能。

---

## LICENSE

[MIT](LICENSE)
