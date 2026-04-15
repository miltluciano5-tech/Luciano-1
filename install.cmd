@echo off
setlocal EnableDelayedExpansion

echo ============================================
echo   Luciano-1 Installer
echo ============================================
echo.

:: Check for administrator privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Error: This installer requires administrator privileges.
    echo Please right-click and select "Run as administrator".
    pause
    exit /b 1
)

:: Check for Git
where git >nul 2>&1
if %errorLevel% neq 0 (
    echo Error: Git is not installed or not in PATH.
    echo Please install Git from https://git-scm.com/download/win and try again.
    pause
    exit /b 1
)

:: Set installation directory
set "INSTALL_DIR=%USERPROFILE%\Luciano-1"

echo Installing to: %INSTALL_DIR%
echo.

:: Clone or update the repository
if exist "%INSTALL_DIR%\.git" (
    echo Updating existing installation...
    git -C "%INSTALL_DIR%" pull origin main
    if %errorLevel% neq 0 (
        echo Error: Failed to update repository.
        pause
        exit /b 1
    )
) else (
    echo Cloning repository...
    git clone https://github.com/miltluciano5-tech/luciano-1.git "%INSTALL_DIR%"
    if %errorLevel% neq 0 (
        echo Error: Failed to clone repository.
        pause
        exit /b 1
    )
)

echo.
echo ============================================
echo   Installation complete!
echo   Installed to: %INSTALL_DIR%
echo ============================================
echo.

endlocal
pause
