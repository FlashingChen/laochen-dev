#!/usr/bin/env bash
# init_agents_md.sh - 在项目根目录安全初始化 AGENTS.md（若已存在则跳过）
set -euo pipefail

TARGET_DIR="${1:-.}"
AGENTS_FILE="$TARGET_DIR/AGENTS.md"

if [ -f "$AGENTS_FILE" ]; then
  echo "已存在 $AGENTS_FILE，跳过创建。"
  exit 0
fi

cat <<'EOF' > "$AGENTS_FILE"
# AGENTS.md

> 本文件用于沉淀当前项目的长期协作规则、边界与红线。所有 AI Agent 在修改代码前必须遵守。

## 1. 项目定位与当前阶段
- **项目名称**：（待补充）
- **核心目标**：（用 1-2 句话说明解决什么问题）
- **当前阶段**：核心闭环 / UI 重构 / 功能扩展 / 上线维护

## 2. 开发与协作规则
- 优先保证当前阶段核心闭环跑通，不擅自添加未要求的功能或过度抽象。
- 仅在明确知道未来必然扩展的模块（如多平台对接）提前设计 `adapter` 层。
- 局部小改动只做局部测试；涉及 UI、核心逻辑或整体架构的改动，需重跑完整核心流程。

## 3. 安全与隐私红线（严禁违反）
- **绝对禁止**将用户的个人隐私、内部对话背景、未公开想法写入源码、注释、文档或 Git commit 日志。
- **绝对禁止**将 API Key、Token、私钥、`.env` 内容或本地敏感路径提交到仓库。
- 仅用于给 AI 解释上下文的演示数据或临时素材，不得直接当作正式资源入库。
EOF

echo "已在 $AGENTS_FILE 生成标准 AGENTS.md 模板。"
