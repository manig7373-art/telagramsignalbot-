from telegram.ext import Updater, MessageHandler, Filters

BOT_TOKEN = "8339626461:AAGuXU4CVaEginU4F4x6lGsaiR108wLAMGU"

def reply(update, context):
    if update.message is None or update.message.text is None:
        return

    text = update.message.text.lower()

    if "hi" in text or "hello" in text:
        update.message.reply_text("Vanakkam 🙏 Naan BUJJI Trading Bot 🤖")
    elif "nifty" in text:
        update.message.reply_text("NIFTY pathi kelvi kelu 📊")
    else:
        update.message.reply_text("Trading pathi kelvi kelu 👍")


    if "hi" in text or "hello" in text:
        update.message.reply_text("Vanakkam 🙏 Naan BUJJI Trading Bot 🤖")
    elif "nifty" in text:
        update.message.reply_text("NIFTY pathi kelvi kelu 📊")
    else:
        update.message.reply_text("Trading pathi kelvi kelu 👍")

updater = Updater(BOT_TOKEN, use_context=True)
dp = updater.dispatcher

dp.add_handler(MessageHandler(Filters.text & ~Filters.command, reply))

updater.start_polling()
updater.idle()

