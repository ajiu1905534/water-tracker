#!/bin/bash
# 批量生成漫画图片脚本
# 使用方法: cd D:\my-project\images\comic && bash generate.sh

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
BASE_DIR="D:/my-project/.claude/skills/baoyu-imagine"
BUN_X="npx -y bun"

cd "$SCRIPT_DIR"

echo "=== 开始生成漫画图片 ==="
echo "共8张图片，使用 DashScope wan2.7-image-pro"
echo ""

pages=(
  "00-cover-water-app"
  "01-page-worry"
  "02-page-decision"
  "03-page-struggle"
  "04-page-breakthrough"
  "05-page-gift"
  "06-page-using"
  "07-page-ending"
)

for page in "${pages[@]}"; do
  echo ">>> 生成: ${page}.png"
  $BUN_X "$BASE_DIR/scripts/main.ts" \
    --promptfiles "prompts/${page}.md" \
    --image "${page}.png" \
    --ar 3:4 \
    --provider dashscope \
    --model wan2.7-image-pro \
    --quality 2k
  if [ $? -eq 0 ]; then
    echo "    ✓ 完成"
  else
    echo "    ✗ 失败，请检查API Key和网络"
  fi
  echo ""
done

echo "=== 全部完成！==="
echo "图片保存在: $SCRIPT_DIR"
