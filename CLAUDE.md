# personal-knowledge-base

个人营养学论文知识库 —— 论文深度解读 + 按模板写入 Obsidian。

这是本项目的入口指令，任何 agent（Zcode / Claude Code / 其他）打开本目录后都应先读下面的文件。

## 你必须先读

- `SKILL.md` —— 完整工作流（解读 → 入库 Obsidian）+ 触发词 + 数据路径
- `references/` —— 内化知识（自包含核心，纯 markdown）：
  - `01-解读模板.md`（七步拆解 + 四原则 + 语言风格）
  - `02-Obsidian入库.md`（六段正文模板 + frontmatter + 附件归类 + 主题地图）
  - `03-机制解释层.md`（"为什么"层 + 生活类比）

## 触发词

| 用户说 | 你做什么 |
|--------|----------|
| `解读这篇` + DOI + PDF | 七步拆解，对话内展示 |
| `入库` / `存到库` / `写入 Obsidian` | 把已解读内容按模板写入 Obsidian 文献库 |
| `解读并入库` | 一步到位：拆解 + 直接写入 Obsidian |

## 关键约定

- **论文由用户提供**（DOI + PDF 或完整摘要）。本 skill 不负责搜索 / 下载论文。
- **写入位置固定**：`~/Documents/营养论文库/`（独立 Obsidian Vault，见 `references/02-Obsidian入库.md`）。
- **数据不进 git**：论文笔记、PDF 都是本地个人知识库内容，`.gitignore` 已排除。本 repo 只存方法 + 模板。
- **无关社群**：不做发星球 / 制卡 / 小鹅通。只服务你个人的论文知识库。
