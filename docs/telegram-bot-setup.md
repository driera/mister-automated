# Telegram Bot Setup

## Create the bot

1. Open Telegram and search for @BotFather
2. Send `/newbot`
3. Choose a name (e.g., "Mister Automated")
4. Choose a username (e.g., "mister_automated_bot")
5. Copy the bot token

## Configure locally

1. Add the token to your `.env` file:
   ```
   TELEGRAM_BOT_TOKEN=your_token_here
   ```

2. Restart the dev stack:
   ```bash
   make stop && make dev
   ```

## Test with ngrok (for webhook mode)

1. Start tunnel: `make tunnel`
2. Copy the https URL from ngrok
3. Set webhook in n8n Telegram trigger node to use that URL
