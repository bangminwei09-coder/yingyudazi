@echo off
echo ========================================
echo      打字练习网站部署脚本
echo ========================================
echo.
echo 选择部署方式:
echo 1. 局域网共享 (同WiFi可访问)
echo 2. 获取公网访问链接 (任何人可访问)
echo 3. 停止服务
echo.
set /p choice=请输入选择 (1-3): 

if %choice%==1 (
    echo.
    echo 启动局域网服务器...
    echo 访问地址: http://192.168.1.4:8000
    echo 按 Ctrl+C 停止服务
    python -m http.server 8000 --bind 0.0.0.0
)

if %choice%==2 (
    echo.
    echo 请访问以下网站获取免费公网访问:
    echo 1. https://ngrok.com/ - 注册免费账号
    echo 2. https://localtunnel.github.io/www/ - 无需注册
    echo 3. https://serveo.net/ - 无需注册
    echo.
    echo 推荐使用 localtunnel (无需注册):
    echo npm install -g localtunnel
    echo lt --port 8000
    pause
)

if %choice%==3 (
    echo 停止所有服务...
    taskkill /f /im python.exe 2>nul
    echo 服务已停止
    pause
)

