🤖 Telegram ChatBot – NanBot

NanBot is a simple and friendly Telegram bot built using Python and the python-telegram-bot library. It mimics basic chatbot behavior, responds to user messages, and supports standard Telegram bot commands.

## 🚀 Quick Deployment

Ready to deploy? Check out our [comprehensive deployment guide](./DEPLOYMENT.md) with step-by-step instructions for multiple platforms:

- **Railway** (Recommended for beginners)
- **Render** 
- **Heroku**
- **Google Cloud Platform**
- **Docker**

## 🚀 Features
Responds to greetings and common phrases

Supports commands:

/start – Greets the user

/help – Provides help text

/custom – Example custom command

Works in private and group chats

Handles inappropriate messages politely

Easy to read, extend, and customize

🛠️ Tech Stack
Python 3.10+

python-telegram-bot v20+

📁 Project Structure
bash
Copy
Edit
nanbot/
│
├── main.py             # Core bot functionality
├── README.md           # Project overview and documentation
## 🔧 Setup Instructions

### Quick Start

1. **Clone the repository**:
   ```bash
   git clone https://github.com/Ravulavivekreddy/chatbot.git
   cd chatbot
   ```

2. **Install dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

3. **Configure environment**:
   ```bash
   cp .env.example .env
   # Edit .env with your bot token and username
   ```

4. **Run the bot**:
   ```bash
   python main.py
   ```

### Getting Bot Credentials

1. Message [@BotFather](https://t.me/BotFather) on Telegram
2. Use `/newbot` command and follow instructions
3. Save your bot token and username
4. Update your `.env` file with the credentials

⚠️ **Warning**: Keep your token private. Use `.env` file for local development and environment variables for production.

### For Production Deployment

See our detailed [DEPLOYMENT.md](./DEPLOYMENT.md) guide for:
- Platform-specific instructions
- Environment variable setup
- Security best practices
- Troubleshooting tips
💬 Example Interactions
User Says	NanBot Replies
hello	Hi
how are you?	I am good thanks for asking...
make me laugh	imagine your friend face when teacher asks...
i love you	same i love you much

🤝 Contributing
Want to improve NanBot? Contributions are welcome!

Fork the repo

Create a branch (git checkout -b feature-name)

Make your changes

Commit (git commit -m 'Add new feature')

Push (git push origin feature-name)

Open a pull request

📜 License
This project is licensed under the MIT License.
