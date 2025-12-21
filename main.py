import requests
import datetime
import time
import os

BOT_TOKEN = os.environ.get("8339626461:AAGaNujgo0hZOWxClgC6l-sV_8W4ol8XJSs")
CHAT_ID = os.environ.get("-1003698273008")

def send_signal(msg):
    url = f"https://api.telegram.org/bot{BOT_TOKEN}/sendMessage"
    payload = {"chat_id": CHAT_ID, "text": msg}
    requests.post(url, data=payload)

print("Bot running permanently...")

while True:
    now = datetime.datetime.now()
    if now.minute % 3 == 0:
        send_signal("AUTO TEST SIGNAL")
        time.sleep(180)
    time.sleep(30)

