#!/usr/bin/env bash
# scan_project.sh - 第 0 步：自动扫描当前项目状态与阶段线索（只读，不修改任何文件）
set -euo pipefail

TARGET_DIR="${1:-.}"
cd "$TARGET_DIR"

echo "=== 老陈 Dev Skill · 项目状态扫描 ==="
echo "工作目录: $(pwd)"
echo ""

# 1. 基础文件统计（排除常见构建与依赖目录）
CODE_COUNT=$(find . -maxdepth 4 \
  \( -name ".git" -o -name "node_modules" -o -name ".next" -o -name "dist" -o -name "build" -o -name ".venv" -o -name "venv" -o -name "target" \) -prune \
  -o -type f \( -name "*.ts" -o -name "*.tsx" -o -name "*.js" -o -name "*.jsx" -o -name "*.py" -o -name "*.go" -o -name "*.rs" -o -name "*.swift" -o -name "*.java" -o -name "*.kt" -o -name "*.vue" -o -name "*.svelte" \) -print 2>/dev/null | wc -l | tr -d ' ')

echo "## 1. 项目规模与技术栈"
echo "- 源码文件数 (maxdepth 4): $CODE_COUNT"

STACKS=()
[ -f "package.json" ] && STACKS+=("Node.js/JS/TS")
[ -f "pyproject.toml" ] || [ -f "requirements.txt" ] && STACKS+=("Python")
[ -f "Cargo.toml" ] && STACKS+=("Rust")
[ -f "go.mod" ] && STACKS+=("Go")
[ -f "Package.swift" ] || ls *.xcodeproj >/dev/null 2>&1 && STACKS+=("Swift/Apple")

if [ ${#STACKS[@]} -eq 0 ]; then
  echo "- 检测到的技术栈: 暂无明显工程配置"
else
  echo "- 检测到的技术栈: ${STACKS[*]}"
fi
echo ""

# 2. 关键文档检查
echo "## 2. 关键文档与规范"
check_doc() {
  local label="$1"
  shift
  for path in "$@"; do
    if [ -e "$path" ]; then
      echo "- [x] $label ($path)"
      return
    fi
  done
  echo "- [ ] $label (未找到)"
}

check_doc "AGENTS.md" "AGENTS.md"
check_doc "README.md" "README.md"
check_doc "PRD 文档" "PRD.md" "prd.md" "docs/PRD.md" "docs/prd.md"
check_doc "DESIGN.md" "DESIGN.md" "docs/DESIGN.md"
echo ""

# 3. Git 状态与隔离情况
echo "## 3. Git 与分支状态"
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  BRANCH=$(git branch --show-current 2>/dev/null || echo "detached")
  DIRTY=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  WORKTREES=$(git worktree list 2>/dev/null | wc -l | tr -d ' ')
  COMMIT_COUNT=$(git rev-list --count HEAD 2>/dev/null || echo "0")
  echo "- Git 仓库: 是 (当前分支: $BRANCH, 历史提交数: $COMMIT_COUNT, 未提交改动数: $DIRTY, worktree 数: $WORKTREES)"
  if [ "$COMMIT_COUNT" != "0" ]; then
    echo "- 最近提交:"
    git log -n 5 --oneline 2>/dev/null | sed 's/^/  /'
  fi
else
  echo "- Git 仓库: 否"
fi
echo ""

# 4. 阶段参考提示
echo "## 4. 初步阶段参考"
if [ "$CODE_COUNT" -eq 0 ] && [ ! -f "PRD.md" ] && [ ! -f "docs/PRD.md" ]; then
  echo "- 线索: 目录几乎为空且无 PRD -> 倾向【阶段一：Idea 校验】或【阶段二：口述澄清与 PRD】"
elif [ "$CODE_COUNT" -le 3 ] && [ -f "PRD.md" -o -f "docs/PRD.md" ]; then
  echo "- 线索: 已有 PRD 但代码刚起步 -> 倾向【阶段三：核心闭环优先】"
else
  echo "- 线索: 已有一定代码规模 ($CODE_COUNT 个源码文件) -> 倾向【阶段四/五/六：迭代验收、修 Bug 或独立 Review】"
fi
