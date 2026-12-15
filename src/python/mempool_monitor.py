import httpx
import time
import logging

logging.basicConfig(level=logging.INFO, format='%(asctime)s [MONDAY] %(message)s')

# --- CONFIGURATION ---
ANDROID_IP = "192.168.1.XXX"  # TODO: Replace with Android device's local IP
PORT = 8080
FEE_THRESHOLD = 15  # sats/vbyte

def check_mempool_fees():
    try:
        response = httpx.get("https://mempool.space/api/v1/fees/recommended", timeout=10.0)
        response.raise_for_status()
        fees = response.json()
        fastest_fee = fees.get("fastestFee", 999)
        
        logging.info(f"Current fastest fee: {fastest_fee} sats/vbyte")
        
        if fastest_fee <= FEE_THRESHOLD:
            ping_android_device(fastest_fee)
            # Sleep longer after an alert to prevent notification spam
            time.sleep(3600) 
    except Exception as e:
        logging.error(f"API Query failed: {e}")

def ping_android_device(fee):
    url = f"http://{ANDROID_IP}:{PORT}/notify"
    payload = {
        "title": "M.O.N.D.A.Y. Alert",
        "message": f"Optimal entry detected. Mempool fees dropped to {fee} sats/vB."
    }
    try:
        httpx.post(url, json=payload, timeout=5.0)
        logging.info("Successfully transmitted alert to Android device.")
    except Exception as e:
        logging.error(f"Failed to reach Android device at {ANDROID_IP}. Is Termux running? Error: {e}")

if __name__ == "__main__":
    logging.info("Mempool monitor daemon initialized.")
    while True:
        check_mempool_fees()
        time.sleep(300)  # Query every 5 minutes
