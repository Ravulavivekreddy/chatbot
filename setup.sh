#!/bin/bash

# Quick deployment setup script for NanBot

echo "🤖 NanBot Deployment Setup"
echo "========================="

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is required but not installed."
    exit 1
fi

# Install dependencies
echo "📦 Installing dependencies..."
pip install -r requirements.txt

# Set up environment file
if [ ! -f .env ]; then
    echo "⚙️ Setting up environment file..."
    cp .env.example .env
    echo "✅ Created .env file. Please edit it with your bot credentials."
    echo ""
    echo "📝 To edit your .env file:"
    echo "   - Get your bot token from @BotFather on Telegram"
    echo "   - Update TELEGRAM_BOT_TOKEN with your actual token"
    echo "   - Update BOT_USERNAME with your bot's username"
    echo ""
else
    echo "⚠️ .env file already exists. Skipping creation."
fi

# Check if environment variables are set
if [ -f .env ]; then
    source .env
    if [ "$TELEGRAM_BOT_TOKEN" = "YOUR_TELEGRAM_BOT_TOKEN_HERE" ]; then
        echo "⚠️ Please update your .env file with actual bot credentials before running."
        echo "   Edit .env and replace placeholder values with your actual bot token and username."
        exit 1
    fi
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "🚀 To run your bot locally:"
echo "   python main.py"
echo ""
echo "🌐 To deploy to cloud platforms:"
echo "   See DEPLOYMENT.md for detailed instructions"