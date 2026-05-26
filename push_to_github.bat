@echo off
chcp 65001 >nul
echo ==============================
echo  flowchart-designer-skill 推送到 GitHub
echo ==============================
echo.
echo 请先获取 GitHub Personal Access Token：
echo   1. 打开 https://github.com/settings/tokens/new
echo   2. 勾选 repo 权限
echo   3. 生成并复制 Token
echo.
set /p TOKEN="请输入您的 GitHub Token: "

if "%TOKEN%"=="" (
    echo ❌ Token 不能为空！
    pause
    exit /b 1
)

cd /d "C:\Users\Administrator\.workbuddy\skills\flowchart-designer"

echo.
echo 📤 正在推送到 GitHub...
git push https://jifengmax:%TOKEN%@github.com/jifengmax/flowchart-designer-skill.git main

if %errorlevel% equ 0 (
    echo.
    echo ✅ 推送成功！
    echo 🔗 查看：https://github.com/jifengmax/flowchart-designer-skill
) else (
    echo.
    echo ❌ 推送失败，请检查 Token 权限（需要 repo 权限）
)
echo.
pause
