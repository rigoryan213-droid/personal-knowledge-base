# personal-knowledge-base

个人营养学论文知识库 —— 从发现论文到沉淀进 Obsidian 的一站式 skill。

## 是什么

一条可复用的论文知识库工作流：

```
日报（搜三方向） → 解读（七步拆解） → 入库（六段正文写入 Obsidian）
```

- **定位**：纯个人知识库。不做发星球 / 制卡 / 小鹅通（那些在 `nutrition-community`）。
- **核心设计**：`SKILL.md` + `references/` 全是纯 markdown，**agent 无关**——任何能读 markdown 的 AI agent 都能加载使用，不绑定特定运行时（Claude Code / Zcode / 其他）。

## 目录结构

```
personal-knowledge-base/
├── CLAUDE.md              # 通用入口（Zcode 等 agent 打开目录即读）
├── SKILL.md               # 工作流入口 + 触发词 + 数据路径
├── README.md              # 本文件
├── install.sh             # Claude Code 一键挂载脚本
├── .gitignore             # 排除数据/PDF/凭证
└── references/            # 内化的知识本体（自包含核心）
    ├── 00-日报.md           # 三方向扫描 + 评分 + 输出格式
    ├── 01-解读模板.md       # 七步拆解 + 四原则 + 语言风格
    ├── 02-Obsidian入库.md   # 六段正文模板 + frontmatter + 附件归类 + 主题地图
    └── 03-机制解释层.md     # 机制"为什么"层 + 生活类比
```

## 与 nutrition-community 的边界

| | 本 skill「日报」 | nutrition-community「挖矿」 |
|---|---|---|
| 服务对象 | 个人知识库 | 社群内容（小鹅通） |
| 搜索方向 | **固定三方向**（综合/运动/代谢），不变 | 跟随社群月度/季度主题 |
| 触发词 | `日报` | `挖矿` |

两个 skill 触发词不同、方向策略不同，并行不冲突。

## 安装（Claude Code）

方式一：直接把本目录放到 `~/.claude/skills/personal-knowledge-base/`。

方式二：在任意位置运行 `./install.sh`，自动复制 `SKILL.md` + `CLAUDE.md` + `references/` 到 `~/.claude/skills/personal-knowledge-base/`。

## 换 agent / 换终端复用（重点）

本 skill 是「纯 markdown 知识 + 工作流」，不依赖特定 agent 的运行时或 memory：

1. 把整个目录 copy / clone 到新环境
2. 让新 agent 读 `CLAUDE.md`（入口）+ `SKILL.md` + `references/`（知识）—— 它就能自解释出完整工作流
3. **数据目录是绝对路径** `~/Documents/营养论文库/`，换机器后把这个 Obsidian Vault 整体拷到同一位置即可继续用

## 使用（触发词）

| 你说 | 发生 |
|------|------|
| `日报` | 搜固定三方向各 3+ 篇，评分，返回待读清单 |
| `解读这篇` + DOI + PDF | 七步拆解，对话内展示 |
| `入库` / `存到库` | 已解读内容 → 六段正文笔记 → Obsidian 文献库 + 附件 |
| `解读并入库` | 一步到位：拆解 + 直接写入 |

## 数据目录约定

- **Obsidian 库**：`~/Documents/营养论文库/`
  - `文献库/` —— 已解读论文，一篇一个 `.md`
  - `附件/{方向}/` —— 论文 PDF（运动营养 / 代谢健康 / 综合营养）
  - `主题地图/` —— MOC 索引页
  - `模板/` —— 笔记模板

数据（笔记 / PDF）不进 git，见 `.gitignore`。

## 敏感信息

本 repo 不含任何 API key、论文 PDF、个人笔记正文。这些一律由 `.gitignore` 排除。
