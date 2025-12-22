from telegram.ext import Updater, MessageHandler, Filters

# 🔐 NEW BOT TOKEN (இங்க உன் NEW token வை)
BOT_TOKEN = "8467292738:AAHfwVCfUaZ2dovOJs6Px3dGKv119RpwC5Q"

def reply(update, context):
    # 🛡️ Safety check – text message இல்லனா ignore
    if update.message is None or update.message.text is None:
        return

    text = update.message.text.lower()

    # 👋 Greeting
    if "hi" in text or "hello" in text:
        update.message.reply_text(
            "Vanakkam 🙏\n"
            "Naan BUJJI – Smart Trading Teacher Bot 🤖\n\n"
            "Trading pathi theliva kelvi kelu."
        )

    # 📊 Market State – Medium Explanation
    elif "market state" in text:
        update.message.reply_text(
            "📊 Market State Analysis\n\n"
            "Ippo market clear trend illaama sideways-aa move aaguthu.\n"
            "Buyers & sellers balance-la irukkura madhiri.\n\n"
            "Indha state-la frequent trades edukkaradhu risk adhigam.\n"
            "Best option:\n"
            "• Breakout confirmation wait pannunga\n"
            "• Allathu clear trend develop aagum vara patience\n\n"
            "👉 No clarity = No trade (capital safety first)"
        )

    # 📈 Trend vs Range (basic)
    elif "trend" in text:
        update.message.reply_text(
            "📈 Trend Explanation\n\n"
            "Trend-na market oru direction-la consistent-aa move aaguradhu.\n"
            "Higher highs & higher lows = Uptrend.\n"
            "Lower highs & lower lows = Downtrend.\n\n"
            "Trend clear-aa irundha trade easy.\n"
            "Trend clear illa-na wait pannradhu best."
        )

    # ❓ Why not trade now?
    elif "why not trade" in text:
        update.message.reply_text(
            "⛔ Why Not Trade Now?\n\n"
            "Market confuse-aa irundha:\n"
            "• Fake moves varum\n"
            "• SL hit aagum chance adhigam\n\n"
            "Professional traders first clarity paapanga,\n"
            "apparam dhaan entry edukkaanga.\n\n"
            "👉 Patience is also a position."
        )

    # 🔁 Default reply
    else:
        update.message.reply_text(
            "Trading pathi theliva kelvi kelu 👇\n\n"
            "Example:\n"
            "• market state\n"
            "• trend na enna\n"
            "• why not trade now"
        )

# 🚀 Bot start
updater = Updater(BOT_TOKEN, use_context=True)
dp = updater.dispatcher

dp.add_handler(MessageHandler(Filters.text & ~Filters.command, reply))

updater.start_polling()
updater.idle()

