from telegram.ext import Updater, MessageHandler, Filters

BOT_TOKEN = "8467292738:AAHfwVCfUaZ2dovOJs6Px3dGKv119RpwC5Q"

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
    elif:
         "market state" in text:
          update.message.reply_text(
            "📊 Market State Analysis\n\n"
            "Ippo market clear trend illaama sideways-aa move aaguthu.\n"
            "Buyers & sellers balance-la irukkura madhiri.\n\n"
            "Indha state-la frequent trades edukkaradhu risk adhigam.\n"
            "Best option:\n"
            "- Breakout confirmation wait pannunga\n"
            "- Allathu clear trend develop aagum vara patience\n\n"
            "👉 No clarity = No trade (capital safety first)"
        )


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

