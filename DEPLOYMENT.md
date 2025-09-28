# Telegram Bot Deployment Guide

This guide will help you deploy your Telegram bot (NanBot) to various cloud platforms.

## Prerequisites

1. **Get a Telegram Bot Token**:
   - Message [@BotFather](https://t.me/BotFather) on Telegram
   - Use `/newbot` command and follow instructions
   - Save your bot token and username

2. **Set up Environment Variables**:
   - Copy `.env.example` to `.env`
   - Fill in your actual bot token and username
   
   ```bash
   cp .env.example .env
   ```
   
   Edit `.env`:
   ```
   TELEGRAM_BOT_TOKEN=your_actual_bot_token_here
   BOT_USERNAME=@your_bot_username_here
   ```

## Deployment Options

### Option 1: Railway (Recommended) 🚂

Railway offers a simple deployment process with a generous free tier.

1. **Sign up** at [Railway.app](https://railway.app)
2. **Connect your GitHub account**
3. **Create a new project** from your GitHub repository
4. **Set environment variables**:
   - Go to your project settings
   - Add `TELEGRAM_BOT_TOKEN` and `BOT_USERNAME`
5. **Deploy**: Railway will automatically detect and deploy your bot

**Advantages**: 
- Free tier with 500 hours/month
- Automatic deployments
- Easy environment variable management

### Option 2: Render 🎨

Render provides a reliable platform for hosting applications.

1. **Sign up** at [Render.com](https://render.com)
2. **Connect your GitHub repository**
3. **Create a new Web Service**
4. **Configure**:
   - Build Command: `pip install -r requirements.txt`
   - Start Command: `python main.py`
5. **Set environment variables** in the Render dashboard
6. **Deploy**

**Advantages**:
- Free tier available
- Automatic SSL certificates
- Git-based deployments

### Option 3: Heroku 🟣

Heroku is a well-established platform for application deployment.

1. **Sign up** at [Heroku.com](https://heroku.com)
2. **Install Heroku CLI**
3. **Login and create app**:
   ```bash
   heroku login
   heroku create your-bot-name
   ```
4. **Set environment variables**:
   ```bash
   heroku config:set TELEGRAM_BOT_TOKEN=your_token
   heroku config:set BOT_USERNAME=@your_username
   ```
5. **Deploy**:
   ```bash
   git add .
   git commit -m "Deploy bot"
   git push heroku main
   ```

**Note**: Heroku discontinued their free tier, but offers affordable paid plans.

### Option 4: Google Cloud Platform ☁️

For more advanced users, GCP offers robust infrastructure.

1. **Create a GCP project**
2. **Enable Cloud Run API**
3. **Build and deploy**:
   ```bash
   gcloud run deploy telegram-bot --source . --platform managed --region us-central1
   ```
4. **Set environment variables** through Cloud Console

### Option 5: Docker Deployment 🐳

Deploy anywhere that supports Docker containers.

1. **Build the image**:
   ```bash
   docker build -t telegram-bot .
   ```
2. **Run locally** (for testing):
   ```bash
   docker run --env-file .env telegram-bot
   ```
3. **Deploy to any Docker-compatible platform**

## Local Development

1. **Install dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

2. **Set up environment**:
   ```bash
   cp .env.example .env
   # Edit .env with your actual values
   ```

3. **Run the bot**:
   ```bash
   python main.py
   ```

## Environment Variables

| Variable | Description | Required |
|----------|-------------|----------|
| `TELEGRAM_BOT_TOKEN` | Your bot token from @BotFather | Yes |
| `BOT_USERNAME` | Your bot username (with @) | Yes |

## Troubleshooting

### Common Issues

1. **Bot not responding**:
   - Check if the bot token is correct
   - Ensure environment variables are set
   - Verify the bot is running (check logs)

2. **Import errors**:
   - Ensure all dependencies in `requirements.txt` are installed
   - Check Python version compatibility (3.10+)

3. **Deployment fails**:
   - Check platform-specific logs
   - Verify all configuration files are correct
   - Ensure environment variables are properly set

### Getting Help

- Check the platform-specific documentation
- Review deployment logs for error messages
- Ensure your bot token is valid and not expired

## Security Best Practices

1. **Never commit your `.env` file** to version control
2. **Use environment variables** for sensitive data
3. **Regularly rotate your bot token** if compromised
4. **Monitor your bot's usage** through platform dashboards

## Monitoring

Most platforms provide built-in monitoring:
- **Railway**: Check the deployment tab for logs
- **Render**: Monitor through the service dashboard
- **Heroku**: Use `heroku logs --tail`

## Next Steps

After deployment:
1. Test your bot by messaging it on Telegram
2. Monitor the logs for any errors
3. Consider adding more features to your bot
4. Set up alerts for downtime

Choose the deployment option that best fits your needs and technical expertise. Railway is recommended for beginners due to its simplicity, while GCP or Docker deployments offer more control for advanced users.