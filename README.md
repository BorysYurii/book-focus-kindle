# Book Focus for Kindle

Two shortcuts for an already paired Book Focus tracker. They open from the Kindle library on readers that already support shell apps (SH Integration).

**Book Focus for Mac installs both automatically** when it detects direct library support. No separate launcher download is needed.

1. Choose **Kindle tracker** on your Mac, unlock your Kindle and connect it by USB.
2. Click **Check Kindle over USB**. If the check succeeds, confirm your launcher, choose what to share and click **Install tracker**.
3. Eject and disconnect. Connect to Wi-Fi and open **Book Focus Start** on your Kindle. Start it again after a restart. Open **Book Focus Stop** to finish tracking.

If your Kindle uses an existing KUAL menu, use the Book Focus entry there. Standard readers can use USB or Amazon sync.

## Scope

Only the two files in `documents/` run on the reader. Start runs the installed tracker. Stop asks it to finish the session and exit. Neither shortcut makes a network request. The separately installed tracker handles pairing, reading data and network access. The shortcuts cannot enable extra apps or pair a Kindle on their own.

This is an independent implementation for Book Focus. It contains no KUAL code, tracker executable, account information or device credentials.

## Check locally

Run `sh tests/check.sh`. The test uses a mock tracker in a temporary directory, checks both shortcuts and requires their combined size to stay under 512 bytes. No device or network is required.

## License

[MIT](LICENSE)
