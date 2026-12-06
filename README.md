<div align="center">

# 老陈 Dev Skill (`laochen-dev`)

**一套以人为 Tech Lead、AI 为执行搭档的渐进式 Vibe Coding 全流程协作 Skill**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)
[![Agent Skill](https://img.shields.io/badge/Agent-Skill-10b981.svg)](#安装方式)
[![Vibe Coding](https://img.shields.io/badge/Workflow-Vibe%20Coding-f59e0b.svg)](#全流程概览)

*不绑语言、不绑框架、不搞重型脚手架。激活即自动扫描项目状态，判断所处阶段，一步步带着你把项目稳稳做完。*

> 📺 **配套视频教程**：本 Skill 对应老陈《Vibe Coding 进阶教程》全流程实战（视频链接发布后将同步更新于此）。

</div>

---

## 为什么做这个 Skill？

很多人在 Vibe Coding 时都会遇到同一个死循环：**项目越做越大，Agent 越改越蠢。**  
根源通常不是模型不够强，而是没有节奏控制——想法没核实就开写、AI 一口气吐出几百行不需要的边界逻辑、同一个 Bug 死磕半小时、上线前才发现隐私信息写进了代码或 Git 记录。

`laochen-dev` 把**「人当 Tech Lead、AI 当执行者」**的实战协作纪律做成了一个可直接安装的 Skill：

| 常见痛点 | 传统「一口气让 AI 写完」 | 使用 `laochen-dev` 之后 |
| :--- | :--- | :--- |
| **盲目开工** | 给一句话就开始狂写几百行代码 | 先查重 + 第一性原理排伪需求，确认值得做再动 |
| **写 PRD 太累** | 必须自己先写好结构化文档 | 直接语音/口述大段想法，AI 追问澄清并出 PRD 给你审 |
| **容易跑偏** | 核心没跑通就开始加鉴权、后台、边缘分支 | 第一阶段锁死**核心业务闭环**，做完先交你亲手验收 |
| **UI 改崩** | 一上来重构整个前端，风格不对全盘返工 | 先做局部示例定调，确认方向后再扩到全局 |
| **修 Bug 死磕** | 同一个问题连修 5 次越改越坏 | 连续 2–3 次无进展主动喊停，建议换模型或新开上下文 |
| **上线翻车** | 隐私对话、API Key、临时路径混进仓库 | `AGENTS.md` 红线 + 上线前自动化扫描 + 独立新对话 Review |

---

## 全流程概览

激活后，AI 会先运行 [`scan_project.sh`](./scripts/scan_project.sh) 自动判断项目处于哪个阶段，再按以下节奏带你推进：

```mermaid
flowchart LR
    S0["第 0 步：自动扫描项目<br/>(scan_project.sh)"] --> S1["阶段一：Idea 校验<br/>查重 + 排伪需求"]
    S1 -->|确认值得做| S2["阶段二：口述澄清<br/>追问 + PRD 审核"]
    S2 -->|拍板核心闭环| S3["阶段三：小步开发<br/>核心闭环优先 / 局部 UI"]
    S3 --> S4["阶段四：自测与验收<br/>局部测局部 / 大改跑全流程"]
    S4 -->|发现问题| S5["阶段五：修 Bug 止损<br/>独立排查 / 2-3 次无果换模型"]
    S5 --> S4
    S4 -->|验收通过 · 下一轮| S3
    S4 -->|准备上线 / 开源| S6["阶段六：独立 Review<br/>pre_release_check.sh + 新会话审查"]
```

---

## 内置工具与目录结构

不止是一份纯文字规范，仓库内置了配套辅助脚本与极简模板，开箱即用：

```text
laochen-dev/
├── SKILL.md                    # 核心 Skill 指令（含自动扫描与六阶段带路协议）
├── scripts/
│   ├── scan_project.sh         # 第 0 步：只读扫描源码规模、技术栈、文档与 Git 状态
│   ├── init_agents_md.sh       # 阶段六：一键在项目根目录生成带隐私红线的 AGENTS.md
│   └── pre_release_check.sh    # 阶段六：上线/转 public 前自动扫描密钥、.env 与硬编码路径
├── references/
│   └── prd-template.md         # 阶段二：聚焦「核心闭环 + 暂不做边界」的极简 PRD 模板
├── LICENSE
└── README.md
```

---

## 安装方式

### 方式一：一键安装（推荐）

```bash
npx skills add FlashingChen/laochen-dev
```

### 方式二：手动克隆安装

**全局安装**（所有项目通用，以 `~/.agents/skills/` 为例，Claude Code / Antigravity / Codex 等可放入各自对应的全局 skills 目录）：

```bash
git clone https://github.com/FlashingChen/laochen-dev.git ~/.agents/skills/laochen-dev
```

**项目级安装**（仅当前项目生效，可随仓库分享给团队）：

```bash
git clone https://github.com/FlashingChen/laochen-dev.git .agents/skills/laochen-dev
```

---

## 上手示例

安装后无需背任何指令，直接激活 `laochen-dev` 即可：

- **从 0 开新项目**
  > 「启用 `laochen-dev`，我有个想法想做个……（可以直接粘贴语音转录的大白话）」
  >
  > *AI 会先扫描当前目录，确认是新项目后拦住写代码，先帮你查重和用第一性原理过一遍，再整理成 PRD 给你审。*

- **接手做到一半的存量项目**
  > 「用 `laochen-dev` 看看这个项目现在到哪了，带我继续往下做」
  >
  > *AI 会自动跑 `scan_project.sh` 查看代码规模、文档缺失情况和 Git 提交历史，汇报当前所处阶段，并引导你选择这轮要「局部改 UI / 扩功能 / 修 Bug / 上线前 Review」。*

---

## 适用边界与「毕业」理念

- **它只是辅助拐杖，不是永久枷锁**：这个 Skill 的作用，是帮你把视频里讲的这套探索步骤（先核实 Idea → 口述定 PRD → 核心闭环优先 → 分级验收 → 独立 Review）固化下来，在你还不熟悉怎么控节奏时拉你一把。
- **等你熟练了，就不要再依赖它**：当你自己已经能很自然地跟 AI 对齐需求、拆分阶段、把控核心闭环与安全边界后，**建议直接卸载或不再使用这个 Skill**。随着模型能力越来越强，过多的条条框框反而会束缚它的发挥——真正留下来的是你作为 Tech Lead 的工作习惯，而不是某个 Skill 文件本身。
- 不会强行接管你的 Git 仓库或生成臃肿的工程样板；诸如「开新对话做独立 Review」「用 `git worktree` 并行开发」等动作，会在合适节点由 AI 提示你配合切换。

---

## License

[MIT](./LICENSE)
