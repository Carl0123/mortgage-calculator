@echo off
chcp 65001 >nul
echo.
echo ╔══════════════════════════════════════════════════╗
echo ║     GitHub Actions 一键推送脚本（带 Git 检查）  ║
echo ╚══════════════════════════════════════════════════╝
echo.

:: 检查 Git
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Git！
    echo.
    echo 请先安装 Git：
    echo   https://git-scm.com/download/win
    echo.
    echo 安装完成后，重新运行本脚本。
    pause
    exit /b 1
)
echo [✓] Git 已安装

echo.
echo ─────────────────────────────────────────────────
echo 步骤说明：
echo   在运行前，请先在 GitHub 上创建一个新的空仓库
echo   地址：https://github.com/new
echo   仓库名建议：mortgage-calculator
echo   选择 Public（公开），不要勾选初始化 README
echo ─────────────────────────────────────────────────
echo.

set /p REPO_URL="请粘贴你的 GitHub 仓库 HTTPS 地址: "

if "%REPO_URL%"=="" (
    echo [错误] 地址不能为空
    pause & exit /b 1
)

echo.
echo [1/5] 初始化 Git 仓库...
git init
git checkout -b main 2>nul

echo.
echo [2/5] 配置用户信息（如已配置则跳过）...
git config user.email >nul 2>&1 || git config --global user.email "user@example.com"
git config user.name  >nul 2>&1 || git config --global user.name  "MortgageCalc"

echo.
echo [3/5] 添加文件...
git add .

echo.
echo [4/5] 提交...
git commit -m "feat: 房贷提前还款计算器 v1.0 (Capacitor + GitHub Actions)"

echo.
echo [5/5] 推送到 GitHub...
git remote remove origin 2>nul
git remote add origin %REPO_URL%
git push -u origin main

if %errorlevel% neq 0 (
    echo.
    echo [提示] 如果提示需要登录，请在浏览器完成 GitHub 授权
    echo        或使用 Personal Access Token (PAT)
    echo        生成地址：https://github.com/settings/tokens
    pause & exit /b 1
)

echo.
echo ══════════════════════════════════════════════════
echo [✓] 推送成功！APK 编译已自动触发
echo.
echo 查看编译进度：
echo   %REPO_URL:.git=%/actions
echo.
echo 下载 APK：
echo   编译完成后 → 点击最新 workflow → Artifacts → 下载
echo ══════════════════════════════════════════════════
echo.
pause
