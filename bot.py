import os
from telegram import Update
from telegram.ext import ApplicationBuilder, MessageHandler, filters, ContextTypes

BOT_TOKEN = os.getenv("8339626461:AAGuXU4CVaEginU4F4x6lGsaiR108wLAMGU")

async def reply(update: Update, context: ContextTypes.DEFAULT_TYPE):
    text = update.message.text.lower()

    if "hi" in text or "hello" in text:
        await update.message.reply_text("Vanakkam 🙏 Naan BUJJI Trading Bot 🤖")
    elif "nifty" in text:
        await update.message.reply_text("NIFTY pathi kekkalaam, timeframe sollunga 📊")
    else:
        await update.message.reply_text("Trading pathi kelvi kelu, naan explain pannuren 👍")

app = ApplicationBuilder().token(BOT_TOKEN = "8339626461:AAGuXU4CVaEginU4F4x6lGsaiR108wLAMGU"

app = ApplicationBuilder().token(BOT_TOKEN).build()
).build()
app.add_handler(MessageHandler(filters.TEXT & ~filters.COMMAND, reply))
app.run_polling()
