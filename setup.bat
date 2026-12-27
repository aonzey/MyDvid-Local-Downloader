@echo off
setlocal
set "UI_LANG="
for /f %%A in ('powershell -NoProfile -Command "(Get-UICulture).Name"') do set "UI_LANG=%%A"
if /i "%UI_LANG:~0,2%"=="zh" (
    title MyDvid 配套程序 - 一键安装
) else (
    title MyDvid Companion App - One-Click Setup
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
set "EXIT_CODE=%ERRORLEVEL%"

if %EXIT_CODE% NEQ 0 (
    echo.
    if /i "%UI_LANG:~0,2%"=="zh" (
        echo [错误] MyDvid 配套程序安装失败（退出代码 %EXIT_CODE%）。
    ) else (
        echo [ERROR] MyDvid Companion setup failed ^(exit code %EXIT_CODE%^).
    )
    pause
    exit /b %EXIT_CODE%
)

pause
exit /b 0
