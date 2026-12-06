# 老陈 Dev Skill (`laochen-dev`)

一套以**人为 Tech Lead、AI 为执行搭档**的渐进式 Vibe Coding 全流程协作 Skill。

它不绑定任何编程语言、框架或特定脚手架工具。安装并激活后，AI 会**先自动扫描当前项目状态**（目录结构、PRD、`AGENTS.md`、Git 历史），判断项目当前所处阶段，再一步一步带着你推进开发，防止「项目越做越大、Agent 越改越乱」。

---

## 核心工作流

1. **第 0 步 · 自动扫描与阶段判定**
   激活 Skill 后，AI 先只读扫描当前工作区，亮明项目所处阶段，并直接发起下一步引导。
2. **阶段一 · Idea 校验（先核实，不开干）**
   新想法先查重（避免重复造轮子）+ 第一性原理排伪需求，确认值得做之前不写一行代码。
3. **阶段二 · 口述式需求澄清与 PRD**
   直接接纳语音转录或口语化零散描述（允许中途推翻前文），AI 主动追问补全，整理 PRD 供你审核三件事：**有没有理解错 / 有没有乱加功能 / 里程碑合不合理**。
4. **阶段三 · 核心闭环优先**
   第一阶段只跑通最核心的一条业务链路（UI 丑、无后台/鉴权都没关系），严禁 AI 擅自补边缘功能；UI 重构先做局部给用户定调再扩全局；不为了「优雅」过度抽象，但明确要多端扩展的地方提前留好 `adapter` 层。
5. **阶段四 · 自测与分级人工验收**
   AI 自测后交由人过最后一道关：局部小改只测局部；改到 UI、核心逻辑或整体架构则重跑完整流程。
6. **阶段五 · 修 Bug 止损**
   你的推测只作为排查线索，AI 独立验证根因；同一个 Bug 连续修 2–3 次无进展主动喊停，建议换模型或新开干净上下文，不死磕。
7. **阶段六 · 任务隔离、`AGENTS.md` 与独立 Review**
   不同任务分会话、并行用 `git worktree`、`AGENTS.md` 守住隐私与不入库红线；上线、部署或 `private` 转 `public` 前，建议在**全新对话**做独立质量与安全 Review。

---

## 安装方式

### 方式一：通过 `skills` CLI 安装（推荐）

发布到 GitHub 后，将 `FlashingChen` 替换为你的 GitHub 用户名即可一键安装：

```bash
npx skills add FlashingChen/laochen-dev
```

### 方式二：手动克隆安装

**全局安装**（所有项目可用，以 `.agents/skills` 为例，Claude Code / Antigravity / Codex 等工具可按各自全局 skills 路径放置）：

```bash
git clone https://github.com/FlashingChen/laochen-dev.git ~/.agents/skills/laochen-dev
```

**项目级安装**（仅当前项目可用，可随仓库一起分享给团队）：

```bash
git clone https://github.com/FlashingChen/laochen-dev.git .agents/skills/laochen-dev
```

---

## 如何使用

安装完成后，在你的 AI Coding 工具中直接激活该 Skill 即可，例如：

- 新建空文件夹后说：
  > 「启用 `laochen-dev`，我想做一个……（或直接粘贴语音转录内容）」
- 接手一个做到一半的项目时说：
  > 「用 `laochen-dev` 看看这个项目现在到哪了，带我继续往下做」

AI 会先扫描当前目录与 Git 状态，告诉你它判定的当前阶段，并引导你走完接下来的每一步。

---

## 适用边界

- 这是一套**轻量、防跑偏的协作纪律**，适合独立开发者或小团队用强模型进行渐进式开发。
- 它不会强行接管你的 Git 仓库或强制生成大量模板文件；诸如「开新会话做独立 Review」「用 `git worktree` 并行开发」等环节，会由 AI 在合适节点提示你配合切换。

---

## License

[MIT](./LICENSE)
