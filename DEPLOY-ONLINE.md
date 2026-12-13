# Put SmartShop online (free, PythonAnywhere)

You get an address like `https://YOURNAME.pythonanywhere.com` that works on any phone or computer.
Anyone can open the address, but only people with a login can see the shop.

1. Make a free account at https://www.pythonanywhere.com . The username becomes the web address.
2. **Files** tab: upload the zip file.
3. **Consoles** tab: open **Bash** and type `unzip shop-app-v3.zip`
4. **Web** tab: **Add a new web app** > **Manual configuration** > newest Python 3.
5. On the Web page, click the **WSGI configuration file** link. Delete everything, paste this
   (change YOURNAME), and save:

       import sys
       sys.path.insert(0, "/home/YOURNAME/shop-app")
       from server import application

6. On the Web page turn **Force HTTPS** on, then press **Reload**.
7. **Files** tab: open `shop-app/setup-code.txt` and copy the code.
8. Open your web address, enter the code, and create the owner account.

## Keep it running
- The free web app expires after **1 month** unless you log in to PythonAnywhere and press the
  button on the Web tab that extends it. Put a monthly reminder on your phone.
- The free plan has one worker and limited resources. It suits one small shop, not many counters at once.
- Plan limits can change. Check https://www.pythonanywhere.com/pricing/ before relying on it.
- The shop needs internet to make bills. Keep a paper bill book for outages.
- Download a backup every evening.

## Moving data from the shop computer
Upload your `shop.db` into the `shop-app` folder before the first reload.
