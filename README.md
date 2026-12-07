# Telegram Chatbot

A simple Telegram bot written in Python with `python-telegram-bot`. It answers commands and common phrases in private chats and in groups (when mentioned), and comes with configs for one-click deployment.

## Features
- Commands: `/start`, `/help`, `/custom`
- Rule-based replies to greetings and common questions
- Works in groups when the bot is @mentioned
- Bot token and username read from environment variables (`.env`), never hard-coded
- Ready-made deployment files: Docker, Railway, Render, Heroku (`Procfile`), Vercel

## Tech
Python 3 · python-telegram-bot 20 · python-dotenv · Docker

## Run locally
1. Create a bot with [@BotFather](https://t.me/BotFather) and copy its token.
2. Set up the project:
   ```bash
   git clone https://github.com/Ravulavivekreddy/chatbot.git
   cd chatbot
   cp .env.example .env        # then put your token and bot username in .env
   pip install -r requirements.txt
   python main.py
   ```
   Or run `setup.sh` (Linux/macOS) / `setup.bat` (Windows).

## Deploy
See [DEPLOYMENT.md](DEPLOYMENT.md) for Railway, Render, Heroku, Google Cloud and Docker steps.

## Security
See [SECURITY.md](SECURITY.md). Keep your bot token in `.env` only.

## License
GPL-3.0 (see [LICENSE](LICENSE)).
