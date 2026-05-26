#!/bin/bash
# flowchart-designer-skill 推送到 GitHub 脚本
# 使用方法：在 Git Bash 中运行此脚本，按提示输入 GitHub Token

echo "=========================================="
echo "  flowchart-designer-skill 推送到 GitHub"
echo "=========================================="
echo ""
echo "请先获取 GitHub Personal Access Token："
echo "  1. 打开 https://github.com/settings/tokens/new"
echo "  2. 勾选 repo 权限"
echo "  3. 生成并复制 Token"
echo ""
read -p "请输入您的 GitHub Token: " TOKEN
echo ""

if [ -z "$TOKEN" ]; then
    echo "❌ Token 不能为空！"
    exit 1
fi

cd "C:/Users/Administrator/.workbuddy/skills/flowchart-designer" || exit 1

# 使用 token 推送
echo "📤 正在推送到 GitHub..."
git push "https://jifengmax:${TOKEN}@github.com/jifengmax/flowchart-designer-skill.git" main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 推送成功！"
    echo "🔗 查看：https://github.com/jifengmax/flowchart-designer-skill"
else
    echo ""
    echo "❌ 推送失败，请检查 Token 权限是否正确（需要 repo 权限）"
fi
