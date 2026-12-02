# LangSwitch

Fix text typed with the wrong keyboard layout — between Persian and English — with one shortcut.

Type `sghl` with the keyboard on English, press the shortcut, and it becomes `سلام`. Press it again and it goes back.

[توضیح فارسی](#توضیح-فارسی)

## Download

Download the latest installer from **Releases** and run it. It adds a desktop icon.

> The installer needs the compiled `LangSwitch.exe`. The source in this repo is `LangSwitch.ahk`.

## How it works

- **No selection needed:** press the shortcut and the whole sentence you just typed is converted.
- **Selected text:** if you select part of a text first, only that part is converted.
- **Default shortcut:** the key above Tab (`` ` `` / SC029).
- **Toggle:** pressing the shortcut again converts the text back.

## Settings

Right-click or left-click the tray icon, then **Settings**. Or click the desktop icon while LangSwitch is already running — the Settings window opens.

- **Interface:** Start with Windows, Show in System Tray.
- **Shortcut:** set your own shortcut (Ctrl, Alt, Shift or Win + a key, or a function key / the key above Tab). Shortcuts are shown in full, e.g. `Ctrl + R`.
- Settings are saved and kept after restart.

## Build from source

1. Install [AutoHotkey v2](https://www.autohotkey.com/).
2. Open `LangSwitch.ahk` to run it, or right-click it and choose **Compile Script** to build `LangSwitch.exe`.
3. To build the installer, install [Inno Setup 6](https://jrsoftware.org/isinfo.php), put `LangSwitch.exe` and `LangSwitch.ico` next to `LangSwitch.iss`, and compile the `.iss` file.

## License

MIT — see `LICENSE`.

## توضیح فارسی

متن‌هایی را که با چیدمان اشتباه کیبورد تایپ شده‌اند، با یک شورتکات بین فارسی و انگلیسی اصلاح کنید.

مثلاً `sghl` را با کیبورد روی انگلیسی تایپ کنید، شورتکات را بزنید و تبدیل به `سلام` می‌شود. دوباره بزنید، برمی‌گردد.

### دانلود

آخرین نصب‌کننده را از بخش **Releases** دانلود و اجرا کنید. آیکون دسکتاپ اضافه می‌شود.

### روش کار

- **بدون انتخاب کردن:** شورتکات را بزنید و کل جمله‌ای که تازه تایپ کرده‌اید تبدیل می‌شود.
- **متن انتخاب‌شده:** اگر اول بخشی از متن را انتخاب کنید، فقط همان بخش تبدیل می‌شود.
- **شورتکات پیش‌فرض:** کلید بالای Tab (`` ` `` / SC029).
- **برگرداندن:** زدن دوباره شورتکات، متن را برمی‌گرداند.

### تنظیمات

روی آیکون Tray راست‌کلیک یا چپ‌کلیک کنید و **Settings** را بزنید. یا وقتی LangSwitch در حال اجراست، روی آیکون دسکتاپ کلیک کنید تا پنجره تنظیمات باز شود.

- **Interface:** اجرا با ویندوز، نمایش در System Tray.
- **Shortcut:** شورتکات خودتان را تعیین کنید (Ctrl، Alt، Shift یا Win + یک کلید، یا کلیدهای F / کلید بالای Tab). شورتکات‌ها کامل نوشته می‌شوند، مثلاً `Ctrl + R`.
- تنظیمات ذخیره می‌شوند و بعد از ری‌استارت هم می‌مانند.

### ساخت از سورس

1. [AutoHotkey v2](https://www.autohotkey.com/) را نصب کنید.
2. `LangSwitch.ahk` را باز کنید تا اجرا شود، یا روی آن راست‌کلیک کنید و **Compile Script** را بزنید تا `LangSwitch.exe` ساخته شود.
3. برای ساخت نصب‌کننده، [Inno Setup 6](https://jrsoftware.org/isinfo.php) را نصب کنید، `LangSwitch.exe` و `LangSwitch.ico` را کنار `LangSwitch.iss` بگذارید و فایل `.iss` را کامپایل کنید.

---

Developed by: Digitall Sell — [GitHub](https://github.com/digitall-sell)
