# 房贷提前还款计算器 — APK 打包指南

## 📁 项目结构

```
mortgage-apk/
├── www/
│   └── index.html          ← 移动端优化版计算器页面
├── capacitor.config.json   ← Capacitor 配置
├── package.json            ← npm 依赖
├── build-apk.bat           ← 一键打包 Debug APK
├── build-release.bat       ← 打包发布版（带签名）
└── README.md               ← 本文件
```

---

## 🛠️ 环境准备（必须）

在运行打包脚本前，请确保安装以下软件：

### 1. Node.js（已安装 ✓）
- 当前版本：v24.14.0
- 下载：https://nodejs.org

### 2. JDK 17+
- 下载：https://adoptium.net
- 安装后验证：`java -version`

### 3. Android Studio
- 下载：https://developer.android.com/studio
- 安装完成后，打开 Android Studio → SDK Manager，确保已安装：
  - Android SDK Platform 34（或最新版）
  - Android SDK Build-Tools
  - Android Emulator（可选）

### 4. 配置 ANDROID_HOME 环境变量
```
ANDROID_HOME = C:\Users\你的用户名\AppData\Local\Android\Sdk
```
并在 Path 中添加：
```
%ANDROID_HOME%\tools
%ANDROID_HOME%\platform-tools
```

---

## 🚀 打包步骤

### 方式一：一键脚本（推荐）

```
双击运行：build-apk.bat
```

脚本会自动完成：
1. 安装 npm 依赖
2. 初始化 Capacitor
3. 添加 Android 平台
4. 同步 Web 文件
5. 编译 Debug APK

✅ 编译成功后，APK 文件位于：
```
android\app\build\outputs\apk\debug\app-debug.apk
```
同时会在当前目录生成：**房贷计算器.apk**

---

### 方式二：手动步骤

```bash
# 进入项目目录
cd mortgage-apk

# 安装依赖
npm install

# 初始化 Capacitor（如果还没初始化）
npx cap init "房贷计算器" "com.mortgage.calculator" --web-dir www

# 添加 Android 平台
npx cap add android

# 同步 Web 文件到 Android 工程
npx cap sync android

# 在 Android Studio 中打开（推荐，可视化调试）
npx cap open android

# 或直接命令行编译
cd android
gradlew assembleDebug
```

---

## 📱 安装到手机

### 方式 A：ADB 命令（手机开启USB调试）
```bash
adb install 房贷计算器.apk
```

### 方式 B：直接传输
将 `.apk` 文件传输到手机，在手机文件管理器中点击安装。
> 需要在手机设置中开启"允许安装未知来源应用"

---

## 📦 打包发布版（签名APK）

发布到应用商店或分发给他人，需要签名版本：

```
双击运行：build-release.bat
```

会自动生成签名密钥并编译，输出：**房贷计算器-release.apk**

---

## ❓ 常见问题

| 问题 | 解决方案 |
|------|----------|
| `ANDROID_HOME not set` | 设置环境变量，见上方配置说明 |
| `gradlew: command not found` | 需要先执行 `npx cap add android` |
| `SDK location not found` | 在 Android Studio 中配置 SDK 路径 |
| 手机无法安装 | 开启"未知来源应用"安装权限 |
| `Build failed` | 查看 android/app/build/outputs 中的日志 |

---

## 📋 应用信息

| 属性 | 值 |
|------|-----|
| 应用名称 | 房贷计算器 |
| 包名 | com.mortgage.calculator |
| 版本 | 1.0.0 |
| 最低 Android 版本 | Android 5.0 (API 21) |
| 目标 Android 版本 | Android 14 (API 34) |

---

*如遇问题，可直接用 Android Studio 打开 `android/` 目录进行调试。*
