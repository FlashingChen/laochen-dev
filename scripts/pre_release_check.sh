#!/usr/bin/env bash
# pre_release_check.sh - 阶段六：上线 / private 转 public 前的快速安全与隐私自检
set -euo pipefail

TARGET_DIR="${1:-.}"
cd "$TARGET_DIR"

echo "=== 老陈 Dev Skill · 上线/开源前安全自检 ==="
ISSUES=0

# 1. 检查工作区是否有未提交改动
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  DIRTY=$(git status --porcelain | wc -l | tr -d ' ')
  if [ "$DIRTY" -gt 0 ]; then
    echo "[WARN] 存在 $DIRTY 处未提交改动，建议先确认并清理。"
    ISSUES=$((ISSUES + 1))
  else
    echo "[OK] 工作区干净，无未提交改动。"
  fi

  # 2. 检查是否追踪了敏感或垃圾文件
  TRACKED_SENSITIVE=$(git ls-files | grep -E '(^\.env$|\.env\.|\.pem$|\.key$|id_rsa|\.DS_Store$)' || true)
  if [ -n "$TRACKED_SENSITIVE" ]; then
    echo "[FAIL] 发现被 Git 追踪的敏感或系统文件:"
    echo "$TRACKED_SENSITIVE" | sed 's/^/  - /'
    ISSUES=$((ISSUES + 1))
  else
    echo "[OK] 未发现被 Git 追踪的 .env / 私钥 / .DS_Store 文件。"
  fi
fi

# 3. 扫描源码中常见明文密钥模式（排除 .git 和常见依赖目录）
SECRET_HITS=$(grep -rnE --exclude-dir=.git --exclude-dir=node_modules --exclude-dir=.next --exclude-dir=dist --exclude-dir=build --exclude-dir=.venv --exclude-dir=venv \
  '(sk-[A-Za-z0-9]{20,}|ghp_[A-Za-z0-9]{30,}|AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z\-_]{35}|-----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----)' . 2>/dev/null || true)

if [ -n "$SECRET_HITS" ]; then
  echo "[FAIL] 疑似发现明文密钥或私钥特征，请人工核实:"
  echo "$SECRET_HITS" | head -n 10 | sed 's/^/  /'
  ISSUES=$((ISSUES + 1))
else
  echo "[OK] 未扫描到常见明文 API Key 或私钥特征。"
fi

# 4. 检查本机绝对路径硬编码（常见于个人脚本误提交）
PATH_HITS=$(grep -rnE --exclude-dir=.git --exclude-dir=node_modules --exclude-dir=.next --exclude-dir=dist --exclude-dir=build \
  '(/Users/[A-Za-z0-9._-]+/|C:\\Users\\[A-Za-z0-9._-]+\\)' . 2>/dev/null | grep -v 'pre_release_check.sh' || true)

if [ -n "$PATH_HITS" ]; then
  echo "[WARN] 发现本机绝对路径硬编码（开源前建议改为相对路径或环境变量）:"
  echo "$PATH_HITS" | head -n 10 | sed 's/^/  /'
  ISSUES=$((ISSUES + 1))
else
  echo "[OK] 未发现本机绝对路径硬编码。"
fi

echo ""
if [ "$ISSUES" -eq 0 ]; then
  echo "自检完成：未发现明显高危项，可继续进行独立代码质量 Review。"
else
  echo "自检完成：发现 $ISSUES 类需关注的提示，请处理后再发布或转 public。"
fi
