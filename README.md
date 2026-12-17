# Book Focus for Kindle

[Set up your Kindle](SETUP.md) · [Start shortcut](documents/Book%20Focus%20Start.sh) · [Stop shortcut](documents/Book%20Focus%20Stop.sh)

Book Focus for Mac includes both shortcuts. They are small, work offline and are installed over USB only after approval. No separate download is needed. An existing compatible apps menu takes priority.

**Only see books?** A standard Kindle cannot enable third-party apps from Settings. For automatic Wi-Fi sync without installing anything, follow the [standard Kindle instructions](SETUP.md#standard-kindle). A Kindle with library app support but no apps installed can use the [Start check](SETUP.md#check-app-support).

## How setup works

- On an already app-capable reader, opening **Book Focus Start** before installation attempts to create an empty `bookfocus-ready-v1` folder at the root of the user drive. It never replaces an existing item. The Mac checks for the folder and an exact copy of the bundled shortcut before it offers installation. This is a local compatibility check, not an authentication mechanism.
- Once paired, **Book Focus Start** opens the installed tracker. **Book Focus Stop** requests a clean stop. Neither shortcut makes a network request. The separately installed tracker handles pairing, reading data and network access.
- The shortcuts cannot enable apps, change firmware or pair a Kindle on their own. The tracker executable, account information and device credentials stay private.

## Test locally

Run `sh tests/check.sh`. The test uses a mock tracker in a temporary directory, checks setup, Start and Stop, and keeps both scripts under 512 bytes combined. No device or network is required.

## License

[MIT](LICENSE)
