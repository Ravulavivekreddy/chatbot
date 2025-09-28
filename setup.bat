@echo off
REM Quick deployment setup script for NanBot (Windows)

echo 🤖 NanBot Deployment Setup
echo =========================

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python is required but not installed.
    pause
    exit /b 1
)

REM Install dependencies
echo 📦 Installing dependencies...
pip install -r requirements.txt

REM Set up environment file
if not exist .env (
    echo ⚙️ Setting up environment file...
    copy .env.example .env
    echo ✅ Created .env file. Please edit it with your bot credentials.
    echo.
    echo 📝 To edit your .env file:
    echo    - Get your bot token from @BotFather on Telegram
    echo    - Update TELEGRAM_BOT_TOKEN with your actual token
    echo    - Update BOT_USERNAME with your bot's username
    echo.
) else (
    echo ⚠️ .env file already exists. Skipping creation.
)

echo.
echo ✅ Setup complete!
echo.
echo 🚀 To run your bot locally:
echo    python main.py
echo.
echo 🌐 To deploy to cloud platforms:
echo    See DEPLOYMENT.md for detailed instructions

pause