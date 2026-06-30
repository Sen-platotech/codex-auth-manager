# Codex Auth Manager — Claude Code 集成

将此文件作为 `CLAUDE.md` 放入项目根目录，或将其内容合并到已有的 `CLAUDE.md` 中。

## 自动管理 Codex 账号

当用户提及以下内容时，使用 `codex-auth` CLI 工具自动处理：

### 触发词

| 用户说 | 自动执行 |
|--------|----------|
| "下载了新的auth" / "新auth" / "更新auth" / "更新账号" | 执行 `codex-auth auto` — 自动从 ~/Downloads 检测最新 auth.json 并导入为 profile，自动切换 |
| "换账号" / "切换" / "换另一个账号" / "切换到X" | 先执行 `codex-auth list` 查看可用账号，再问用户要切换到哪个，最后 `codex-auth switch <profile名>` |
| "导入这个auth" / "导入账号" + 文件名 | 执行 `codex-auth import <文件路径>` |
| "看看有哪些账号" / "列出账号" | 执行 `codex-auth list` |
| "当前是什么账号" / "哪个账号" | 执行 `codex-auth current` |

### 配置要求

- `codex-auth` CLI 需要安装在 PATH 中（`install.sh` 自动处理）
- 用户需要先安装 [codex-auth-helper Chrome 扩展](https://github.com/zhishile/codex-auth-helper) 导出 auth.json
