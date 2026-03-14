@echo off
chcp 65001 >nul
echo.
echo ╔══════════════════════════════════════════════════╗
echo ║         环境检查 + 依赖一键配置脚本              ║
echo ╚══════════════════════════════════════════════════╝
echo.

echo [检查] Node.js...
node -v
if %errorlevel% neq 0 (
    echo [✗] 未安装 Node.js → https://nodejs.org
) else (
    echo [✓] Node.js OK
)

echo.
echo [检查] Java...
java -version 2>&1
if %errorlevel% neq 0 (
    echo [✗] 未安装 Java → https://adoptium.net
    echo     请安装 JDK 17 或以上版本
) else (
    echo [✓] Java OK
)

echo.
echo [检查] ANDROID_HOME...
if "%ANDROID_HOME%"=="" (
    echo [✗] ANDROID_HOME 未设置
    echo.
    echo     请安装 Android Studio 后设置环境变量：
    echo     变量名: ANDROID_HOME
    echo     变量值: C:\Users\%USERNAME%\AppData\Local\Android\Sdk
    echo.
    echo     并在 Path 中添加：
    echo     %%ANDROID_HOME%%\tools
    echo     %%ANDROID_HOME%%\platform-tools
) else (
    echo [✓] ANDROID_HOME = %ANDROID_HOME%
)

echo.
echo [检查] adb...
adb version 2>&1 | findstr "Android Debug Bridge"
if %errorlevel% neq 0 (
    echo [✗] adb 未找到（需要 Android SDK platform-tools）
) else (
    echo [✓] adb OK
)

echo.
echo ══════════════════════════════════════
echo 如果以上全部 OK，请运行 build-apk.bat
echo ══════════════════════════════════════
echo.
pause
