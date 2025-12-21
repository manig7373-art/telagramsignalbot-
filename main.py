

import requests
import datetime
import time
import os
import sys

print("STARTING BOT...")
sys.stdout.flush()

BOT_TOKEN = os.environ.get("8339626461:AAGaNujgo0hZOWxClgC6l-sV_8W4ol8XJSs")
CHAT_ID = os.environ.get("-1003698273008")

if not BOT_TOKEN or not CHAT_ID:
    print("ENV ERROR: BOT_TOKEN or CHAT_ID missing")
    sys.stdout.flush()
    time.sleep(60)
    sys.exit(1)

def send_signal(msg):
    url = f"https://api.telegram.org/bot{BOT_TOKEN}/sendMessage"
    payload = {"chat_id": CHAT_ID, "text": msg}
    r = requests.post(url, data=payload)
    print("Telegram response:", r.status_code)
    sys.stdout.flush()

print("BOT STARTED SUCCESSFULLY")
sys.stdout.flush()

time.sleep(10)  # Railway stabilize time

while True:
    now = datetime.datetime.now()
    if now.minute % 3 == 0:
        send_signal("AUTO TEST SIGNAL")
        time.sleep(180)
    time.sleep(30)
