@echo off
chcp 65001 >nul
echo.
echo =========================================
echo     🚀 打字练习网站快速部署工具
echo =========================================
echo.
echo 选择部署方式:
echo.
echo 1. 💻 本地测试服务器 (localhost:8080)
echo 2. 🌐 局域网共享 (同WiFi可访问)
echo 3. 📖 查看在线部署指南
echo 4. 🛠️ 生成部署包
echo 5. ❌ 停止所有服务
echo.

set /p choice=请输入选择 (1-5): 

if "%choice%"=="1" (
    echo.
    echo 🚀 启动本地测试服务器...
    echo 📍 访问地址: http://localhost:8080
    echo 💡 按 Ctrl+C 停止服务
    echo.
    python -m http.server 8080
)

if "%choice%"=="2" (
    echo.
    echo 🌐 启动局域网服务器...
    for /f "tokens=2 delims=:" %%i in ('ipconfig ^| findstr /C:"IPv4"') do set ip=%%i
    for /f "tokens=1" %%i in ("%ip%") do set ip=%%i
    echo 📍 局域网访问地址: http://%ip%:8080
    echo 💡 同WiFi设备可通过上述地址访问
    echo 💡 按 Ctrl+C 停止服务
    echo.
    python -m http.server 8080 --bind 0.0.0.0
)

if "%choice%"=="3" (
    echo.
    echo 📖 在线部署推荐方案:
    echo.
    echo 🥇 Netlify (最简单):
    echo    1. 访问 https://netlify.com
    echo    2. 拖拽项目文件夹到部署区域
    echo    3. 获得免费域名 yoursite.netlify.app
    echo.
    echo 🥈 Vercel (高性能):
    echo    1. 访问 https://vercel.com
    echo    2. 用GitHub登录
    echo    3. 上传项目文件
    echo.
    echo 🥉 GitHub Pages (免费):
    echo    1. 上传到GitHub仓库
    echo    2. 启用Pages功能
    echo.
    echo 📄 详细教程请查看 deploy-guide.md 文件
    echo.
    pause
    goto :eof
)

if "%choice%"=="4" (
    echo.
    echo 🛠️ 生成部署包...
    if not exist "dist" mkdir dist
    
    echo 📋 复制核心文件...
    copy index.html dist\ >nul
    copy script.js dist\ >nul
    copy style.css dist\ >nul
    copy words-data.js dist\ >nul
    copy netlify.toml dist\ >nul
    if exist "assets" xcopy assets dist\assets\ /E /I >nul
    
    echo ✅ 部署包已生成到 dist 文件夹
    echo 💡 可直接将 dist 文件夹上传到托管平台
    echo.
    pause
    goto :eof
)

if "%choice%"=="5" (
    echo.
    echo ❌ 停止所有服务...
    taskkill /f /im python.exe 2>nul
    echo ✅ 服务已停止
    echo.
    pause
    goto :eof
)

echo.
echo ❌ 无效选择，请重新运行脚本
pause
