@echo off
chcp 65001 >nul
echo.
echo ╔══════════════════════════════════════════════════╗
echo ║       房贷计算器 APK 一键打包脚本                ║
echo ╚══════════════════════════════════════════════════╝
echo.

:: 检查 Node.js
node -v >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Node.js，请先安装：https://nodejs.org
    pause
    exit /b 1
)
echo [✓] Node.js 已安装

:: 检查 Java
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Java，请安装 JDK 17+：https://adoptium.net
    pause
    exit /b 1
)
echo [✓] Java 已安装

:: 安装依赖
echo.
echo [1/4] 安装 npm 依赖...
call npm install
if %errorlevel% neq 0 (
    echo [错误] npm install 失败
    pause
    exit /b 1
)
echo [✓] 依赖安装完成

:: 初始化 Capacitor
echo.
echo [2/4] 初始化 Capacitor...
call npx cap init "房贷计算器" "com.mortgage.calculator" --web-dir www
if %errorlevel% neq 0 (
    echo [提示] Capacitor 已初始化或跳过
)

:: 添加 Android 平台
echo.
echo [3/4] 添加 Android 平台...
if not exist android (
    call npx cap add android
    if %errorlevel% neq 0 (
        echo [错误] 添加 Android 平台失败，请检查环境
        pause
        exit /b 1
    )
    echo [✓] Android 平台添加完成
) else (
    echo [✓] Android 平台已存在，跳过
)

:: 同步文件
echo.
echo [4/4] 同步 Web 文件到 Android...
call npx cap sync android
if %errorlevel% neq 0 (
    echo [错误] 同步失败
    pause
    exit /b 1
)
echo [✓] 文件同步完成

:: 编译 Debug APK
echo.
echo ══════════════════════════════════════
echo 开始编译 Debug APK...
echo ══════════════════════════════════════
cd android
call gradlew.bat assembleDebug
if %errorlevel% neq 0 (
    echo.
    echo [错误] APK 编译失败！
    echo 请确认已安装 Android Studio 和 Android SDK
    echo 下载地址：https://developer.android.com/studio
    cd ..
    pause
    exit /b 1
)
cd ..

:: 查找 APK
echo.
echo ══════════════════════════════════════
echo [✓] APK 编译成功！
echo.
echo APK 文件位置：
echo   android\app\build\outputs\apk\debug\app-debug.apk
echo.
echo 安装到手机：
echo   adb install android\app\build\outputs\apk\debug\app-debug.apk
echo ══════════════════════════════════════

:: 复制 APK 到当前目录
copy "android\app\build\outputs\apk\debug\app-debug.apk" "房贷计算器.apk" >nul 2>&1
if exist "房贷计算器.apk" (
    echo [✓] 已复制到：%CD%\房贷计算器.apk
)

echo.
pause
