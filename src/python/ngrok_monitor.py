import httpx
import time
import sqlite3
from datetime import datetime
from pathlib import Path

DB_FILE = Path(r"C:\sovereign_core\ledger\core.db")

def extract_public_url():
    print("[MONDAY] Scanning local tunnel API for public ingress URL...")
    retries = 5
    for attempt in range(retries):
        try:
            response = httpx.get("http://127.0.0.1:4040/api/tunnels", timeout=5.0)
            data = response.json()
            if "tunnels" in data and len(data["tunnels"]) > 0:
                public_url = data["tunnels"][0]["public_url"]
                timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
                tx_id = f"NGROK-{int(time.time())}"
                
                conn = sqlite3.connect(DB_FILE)
                cursor = conn.cursor()
                cursor.execute(
                    "INSERT INTO telemetry (timestamp, category, tx_id, value, status) VALUES (?, ?, ?, ?, ?)",
                    (timestamp, "Network_Ingress", tx_id, 0.0, public_url)
                )
                conn.commit()
                conn.close()
                
                print(f"[SUCCESS] Public Revenue Gateway established at: {public_url}/webhook")
                print("-> Paste this exact URL into your Stripe Developer Dashboard to finalize revenue routing.")
                return
        except Exception:
            time.sleep(2)
    print("[ERROR] Could not extract tunnel URL. Ensure Ngrok is running.")

if __name__ == "__main__":
    extract_public_url()
