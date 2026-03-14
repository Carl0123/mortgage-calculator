@echo off
chcp 65001 >nul
echo.
echo ╔══════════════════════════════════════════════════╗
echo ║    房贷计算器 APK 发布版打包（需要签名密钥）     ║
echo ╚══════════════════════════════════════════════════╝
echo.

:: ── 签名配置（修改这里）──────────────────────────────
set KEY_ALIAS=mortgage
set KEY_PASS=mortgage123
set STORE_PASS=mortgage123
set KEYSTORE=mortgage-release.keystore
:: ──────────────────────────────────────────────────────

if not exist "%KEYSTORE%" (
    echo [1/1] 生成签名密钥...
    keytool -genkey -v -keystore "%KEYSTORE%" ^
        -alias %KEY_ALIAS% ^
        -keyalg RSA -keysize 2048 -validity 10000 ^
        -storepass %STORE_PASS% -keypass %KEY_PASS% ^
        -dname "CN=MortgageCalc, OU=App, O=Personal, L=CN, ST=CN, C=CN"
    echo [✓] 密钥生成完成
) else (
    echo [✓] 已有签名密钥，跳过生成
)

:: 同步
echo 同步文件...
call npx cap sync android

:: 构建 Release
cd android
call gradlew.bat assembleRelease ^
    -Pandroid.injected.signing.store.file="..\%KEYSTORE%" ^
    -Pandroid.injected.signing.store.password=%STORE_PASS% ^
    -Pandroid.injected.signing.key.alias=%KEY_ALIAS% ^
    -Pandroid.injected.signing.key.password=%KEY_PASS%
cd ..

if exist "android\app\build\outputs\apk\release\app-release.apk" (
    copy "android\app\build\outputs\apk\release\app-release.apk" "房贷计算器-release.apk" >nul
    echo.
    echo [✓] 发布版 APK 已生成：房贷计算器-release.apk
) else (
    echo [错误] 编译失败，请检查 Android Studio 环境
)
echo.
pause
