# SmartShop

Billing, stock, low-stock alerts and reports for a small shop.

- **Online, open from anywhere:** follow `DEPLOY-ONLINE.md`.
- **On the shop computer only:** install Python 3, double-click `start-windows.bat`
  (Mac/Linux: `python3 server.py`), open http://localhost:8000.
  Phones on the same Wi-Fi use the address shown in the black window.

## First time
1. Enter the **setup code** (shown in the black window and saved in `setup-code.txt`), then choose your name and a password.
2. 28 example items are loaded with made-up prices. Edit them or press **Remove all example items**.
3. Settings: address, GSTIN if registered, receipt size, phone, staff accounts.
4. Products: set each item's real price, purchase price, GST %, stock and minimum stock.

## Pages
| Page | Use |
|---|---|
| Dashboard | Today's sales, profit, payments, bills (print, return, cancel) |
| Billing | Tap or scan items, discount, cash/UPI/card/credit, save and print |
| Products | Add, edit, purchase, damaged/expired, import/export, barcode labels |
| Low stock | What to order and what is expiring |
| Suppliers | Contacts, and a ready WhatsApp/SMS order |
| Reports | 14 days, 6 months, best sellers, download |
| AI assistant | Ask questions or give instructions, plus quick answers that need no AI |
| Credit & expenses | Who owes money, shop expenses |
| Settings | Shop details, Telegram alerts, staff, backup, password |

Staff accounts can bill, look at products and take credit payments. They cannot see profit or change stock and prices.

## AI assistant
Type things like "what should I order?", "add 20 kg rice from City Traders", "sugar price is now 48"
or "bill 2 kg rice and 3 biscuits". The AI proposes; you press **Confirm**.

To switch it on, get a key and paste it in **Settings**:

- **Google Gemini:** https://aistudio.google.com/apikey . Has a free tier with usage limits.
  On the free tier Google may use what you send to improve its products, and people may review it.
  Google's terms require the paid tier for apps used in the UK, EEA or Switzerland.
- **Claude:** https://console.anthropic.com . Paid per use.

Keys are secrets: paste them only into your own app. They are stored in `shop.db` (and so in backups).
Model names change over time; if you get "model not found", type a current one in Settings.
If the voice button on your phone keyboard is available, you can speak instead of typing.

## Automatic phone messages (Telegram, free)
1. In Telegram search **@BotFather**, send `/newbot`, copy the **token**.
2. Open your new bot and press **Start**.
3. Open `https://api.telegram.org/bot<TOKEN>/getUpdates` and find `"chat":{"id":...`. That is the **chat ID**.
4. Put both in Settings and press **Send test message**.

## Barcode and printing
- A USB scanner is fastest: click the search box and scan.
- Camera: press **Scan**. Live camera needs the online (https) address or localhost.
- Choose 58 mm, 80 mm or A4 in Settings, then pick your printer in the print window.

## Safety
- Every evening: Settings > **Download backup**. Keep it private, it holds all shop data.
- To restore: stop the app, rename the backup to `shop.db`, start the app.
- Forgot the owner password? Ask another owner account, so it is worth adding a second one.

## Not included
Automatic WhatsApp/SMS sending (needs a paid service), offline billing for the online version,
and official GST return filing.
