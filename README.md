# LangSwitch

Fix text typed with the wrong keyboard Language— between Persian and English — with one shortcut.

Type `sghl` with the keyboard on English, press the shortcut, and it becomes `سلام`. Press it again and it goes back.

[فارسی](#فارسی)

## Download

Download the latest installer from **Releases** and run it. It adds a desktop icon.

> The installer needs the compiled `LangSwitch.exe`. The source in this repo is `LangSwitch.ahk`.

## How it works

- **No selection needed:** press the shortcut and the whole sentence you just typed is converted.
- **Selected text:** if you select part of a text first, only that part is converted.
- **Default shortcut:** the key above Tab ( ` ).
- **Toggle:** pressing the shortcut again converts the text back.

## Settings

Click the tray icon, then **Settings**. Or click the desktop icon while LangSwitch is already running — the Settings window opens.

- **Interface:** Start with Windows, Show in System Tray.
- **Shortcut:** set your own shortcut (You can set any key). Selected shortcut is shown in full, e.g. `Ctrl + R`.
- Settings are saved and kept after restart.

## Build from source

1. Install [AutoHotkey v2](https://www.autohotkey.com/).
2. Open `LangSwitch.ahk` to run it, or right-click it and choose **Compile Script** to build `LangSwitch.exe`.
3. To build the installer, install [Inno Setup 6](https://jrsoftware.org/isinfo.php), put `LangSwitch.exe` and `LangSwitch.ico` next to `LangSwitch.iss`, and compile the `.iss` file.

## License

MIT — see `LICENSE`.

## فارسی

متن‌هایی رو که با زبان اشتباه کیبورد تایپ شدن، با یک شورتکات بین فارسی و انگلیسی اصلاح کنید.

مثلاً `sghl` رو با کیبورد روی انگلیسی تایپ کردید، شورتکات رو بزنید و تبدیل به `سلام` میشه. دوباره بزنید، برمیگرده.

### دانلود

آخرین ورژن رو از بخش **Releases** دانلود و اجرا کنید. آیکون دسکتاپ اضافه میشه.

### روش کار

- **بدون انتخاب کردن:** شورتکات رو بزنید و کل جمله‌ای که تازه تایپ کردید تبدیل میشه.
- **متن انتخاب‌شده:** اگه فقط بخشی از متن رو انتخاب کنید، فقط همون بخش تبدیل میشه.
- **شورتکات پیش‌فرض:** کلید بالای دکمه تَب / Tab : `
- **برگرداندن:** زدن دوباره شورتکات، متن رو به حالت اول برمیگردونه.

### تنظیمات

روی آیکون Tray کلیک کنید و **Settings** رو بزنید.
یا وقتی LangSwitch در حال اجراست، روی آیکون دسکتاپ کلیک کنید تا پنجره تنظیمات باز بشه.

- **Interface:** اجرا با ویندوز، نمایش در System Tray.
- **Shortcut:** شورتکات خودتون رو تعیین کنید (هر دکمه‌ای رو میتونید انتخاب کنید). شورتکات انتخابی کامل نوشته میشه، مثلاً `Ctrl + R`.
- تنظیمات ذخیره میشن و بعد از ری‌استارت هم میمونن.

### ساخت از سورس

1. [AutoHotkey v2](https://www.autohotkey.com/) رو نصب کنید.
2. `LangSwitch.ahk` رو باز کنید تا اجرا بشه، یا روی اون راست‌کلیک کنید و **Compile Script** رو بزنید تا `LangSwitch.exe` ساخته بشه.
3. برای ساختن اینستالر، [Inno Setup 6](https://jrsoftware.org/isinfo.php) رو نصب کنید، `LangSwitch.exe` و `LangSwitch.ico` رو کنار `LangSwitch.iss` بذارید و فایل `.iss` رو کامپایل کنید.

---

Developed by: Digitall Sell — [GitHub](https://github.com/digitall-sell)
