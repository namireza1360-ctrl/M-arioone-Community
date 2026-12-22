## نصب‌کننده گرافیکی ویندوز

۱. فایل ZIP را استخراج کنید.
۲. روی INSTALL-WINDOWS.bat دوبار کلیک کنید.
۳. ابزار هوش مصنوعی، زبان مهارت و نصب عمومی یا مخصوص پروژه را انتخاب کنید.
۴. برای نصب مخصوص پروژه، پوشه ریشه پروژه یا مخزن را انتخاب کنید.
۵. روی Install بزنید، ابزار هوش مصنوعی را دوباره بارگذاری کنید و شناسایی مهارت را بررسی کنید.

کد قابل‌مشاهده نصب‌کننده در مسیر scripts/windows/Install-Marioone.ps1 قرار دارد. این اسکریپت فقط فایل‌های متنی مهارت را کپی می‌کند؛ به دسترسی Administrator، اینترنت، تغییر Registry، نصب وابستگی یا اجرای کد پروژه نیاز ندارد. پوشه قبلی با نام زمان‌دار پشتیبان‌گیری می‌شود. نصب GitHub Copilot در سطح مخزن و در مسیر .github/skills/ انجام می‌شود. پشتیبانی و مسیر شناسایی مهارت ممکن است با نسخه هر ابزار متفاوت باشد.

# راهنمای نصب M.arioone Community — فارسی

این راهنما برای نصب مهارت عمومی M.arioone روی ابزارهای سازگار برنامه‌نویسی هوش مصنوعی در ویندوز ۱۰ نوشته شده است. این مهارت یک فایل متنی شامل دستورالعمل است؛ به‌تنهایی حساب‌ها را متصل نمی‌کند، مجوز دسترسی نمی‌دهد و ابزار GitHub، ترمینال، مرورگر یا استقرار نصب نمی‌کند.

## ۱. دانلود

۱. وارد [مخزن عمومی M.arioone Community](https://github.com/namireza1360-ctrl/M-arioone-Community) شوید.
۲. روی **Code → Download ZIP** کلیک و فایل ZIP را استخراج کنید.
۳. پوشه استخراج‌شده (معمولاً `M-arioone-Community-main`) را باز کنید.
۴. مطمئن شوید فایل `SKILL.md` در ریشه پوشه وجود دارد.

دستورهای زیر فرض می‌کنند فایل در مسیر `$HOME\Downloads\M-arioone-Community-main\SKILL.md` قرار دارد. اگر محل دیگری انتخاب کرده‌اید، مقدار `$source` را در دستورها تغییر دهید.

## ۲. نصب در ابزار موردنظر

PowerShell را باز کنید و فقط بخش مربوط به ابزار خود را اجرا کنید. این دستورها فقط یک فایل متنی را کپی می‌کنند و کد پروژه را اجرا نمی‌کنند.

### OpenAI Codex

این مسیر کاربرمحور باعث می‌شود مهارت در پروژه‌های مختلف قابل‌استفاده باشد:

```powershell
$source = "$HOME\Downloads\M-arioone-Community-main\SKILL.md"
$target = "$HOME\.agents\skills\m-arioone-community"
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item $source (Join-Path $target "SKILL.md") -Force
```

Codex را دوباره بارگذاری یا راه‌اندازی کنید و دستور `/skills` را بررسی کنید. اگر مهارت نمایش داده شد، در نسخه‌های پشتیبانی‌شده می‌توانید آن را با `$m-arioone-community` فراخوانی کنید یا از Codex بخواهید از مهارت مهندسی M.arioone استفاده کند.

برای نصب فقط در یک پروژه، پوشه را در مسیر `.agents/skills/m-arioone-community/SKILL.md` داخل ریشه همان پروژه قرار دهید.

### Claude Code

```powershell
$source = "$HOME\Downloads\M-arioone-Community-main\SKILL.md"
$target = "$HOME\.claude\skills\m-arioone-community"
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item $source (Join-Path $target "SKILL.md") -Force
```

Claude Code را دوباره راه‌اندازی کنید یا `/reload-skills` را اجرا کنید و سپس `/skills` را بررسی کنید. در نسخه‌هایی که فراخوانی Slash Command پشتیبانی می‌شود، ممکن است بتوانید از `/m-arioone-community` استفاده کنید.

برای نصب فقط در یک پروژه، از مسیر `.claude/skills/m-arioone-community/SKILL.md` در ریشه پروژه استفاده کنید.

### Cursor

```powershell
$source = "$HOME\Downloads\M-arioone-Community-main\SKILL.md"
$target = "$HOME\.cursor\skills\m-arioone-community"
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item $source (Join-Path $target "SKILL.md") -Force
```

Cursor را دوباره باز کنید و بخش Agent/Skills را بررسی کنید. مسیرهای پشتیبانی‌شده ممکن است با نسخه Cursor تغییر کنند. اگر این مسیر شناسایی نشد، مستندات نسخه فعلی Cursor را بررسی کنید. در نسخه‌های سازگار، مسیر پروژه‌ای `.agents/skills/m-arioone-community/SKILL.md` نیز ممکن است قابل‌استفاده باشد.

### Gemini CLI

```powershell
$source = "$HOME\Downloads\M-arioone-Community-main\SKILL.md"
$target = "$HOME\.gemini\skills\m-arioone-community"
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item $source (Join-Path $target "SKILL.md") -Force
```

Gemini CLI را دوباره راه‌اندازی و فهرست مهارت‌ها را بررسی کنید (برای مثال `/skills list` در نسخه‌هایی که این دستور را پشتیبانی می‌کنند). مسیرهای پروژه‌ای `.gemini/skills/` یا `.agents/skills/` نیز ممکن است در نسخه‌های مختلف پشتیبانی شوند.

### GitHub Copilot

برای یک مخزن مشخص، مسیر `.github/skills/m-arioone-community/SKILL.md` را داخل همان مخزن بسازید و فایل `SKILL.md` دانلودشده را در آن قرار دهید. مخزن یا نشست Copilot را دوباره بارگذاری کنید. مسیر مهارت شخصی به محصول و نسخه Copilot بستگی دارد؛ پیش از نصب سراسری، مستندات روز GitHub را بررسی کنید.

## ۳. بررسی نصب

برای Codex این دستور را در PowerShell اجرا کنید:

```powershell
Test-Path "$HOME\.agents\skills\m-arioone-community\SKILL.md"
```

اگر نتیجه `True` بود، فایل در مسیر موردنظر کپی شده است. این نتیجه به‌تنهایی بارگذاری موفق مهارت توسط ابزار هوش مصنوعی را ثابت نمی‌کند. نمایش مهارت در فهرست داخلی ابزار یا تأیید خود ابزار را نیز بررسی کنید.

## ۴. متن پیشنهادی برای شروع

پس از بارگذاری مهارت، این متن را برای ابزار هوش مصنوعی ارسال کنید:

> از مهارت مهندسی M.arioone Community استفاده کن. ابتدا دستورالعمل‌ها، وضعیت مخزن، معماری و کد فعلی این پروژه را بررسی کن. خلاصه‌ای از پروژه، محدودیت‌ها، ریسک‌ها و معیارهای پذیرش پیشنهادی ارائه بده. تا پیش از تأیید من هیچ فایلی را تغییر نده. پروژه را مستقل نگه دار، از PHP استفاده نکن و هیچ سرویس پولی یا هزینه‌ای را فعال نکن.

برای پروژه جدید، از عامل بخواهید پیش از ساخت یا تغییر فایل‌ها، نام مخزن و عمومی یا خصوصی بودن آن را تأیید کند.

## ۵. محدودیت‌های مهم

- نصب این فایل به‌طور خودکار ابزار هوش مصنوعی را به حساب GitHub یا سرویس دیگری متصل نمی‌کند.
- برنامه میزبان باید از Agent Skills یا سازوکار بارگذاری دستورالعمل مشابه پشتیبانی کند.
- دسترسی GitHub، ترمینال، مرورگر، استقرار و اتصال‌دهنده‌ها باید جداگانه تنظیم و با اجازه شما فعال شوند.
- این مهارت نمی‌تواند ابزار پشتیبانی‌نشده را در دسترس قرار دهد، محدودیت ارائه‌دهنده را دور بزند یا اجرای بی‌نقص همه دستورالعمل‌ها را تضمین کند.
- هر محصول یا پروژه مشتری باید مخزن جداگانه داشته باشد. فایل‌های خصوصی و محتوای داخلی را به نسخه عمومی منتقل نکنید.
- دانلود این مخزن تحت مجوز MIT رایگان است؛ اما ارائه‌دهندگان هوش مصنوعی، میزبانی و سرویس‌های دیگر ممکن است شرایط یا هزینه‌های جداگانه داشته باشند. این بسته مجوز خرج‌کردن صادر نمی‌کند.
- پیش از اجرای دستورها، به‌ویژه دستورهای حذف داده، تغییر پایگاه داده، تغییر مجوزها یا استقرار، آن‌ها را بررسی کنید.

## ۶. به‌روزرسانی یا حذف

برای به‌روزرسانی، ZIP جدید مخزن را دانلود و فایل `SKILL.md` نصب‌شده را با نسخه جدید جایگزین کنید. برای حذف، فقط پوشه `m-arioone-community` را از مسیر مهارت مربوط به ابزار خود پاک کنید.

## منابع رسمی

- [مستندات مهارت‌های Codex](https://developers.openai.com/codex/skills/)
- [مهارت‌های Claude Code](https://code.claude.com/docs/en/skills)
- [مهارت‌های Gemini CLI](https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/skills.md)
- [مستندات Cursor](https://docs.cursor.com/)

رابط کاربری و مسیر کشف مهارت ممکن است تغییر کند. اگر ابزار مهارت را شناسایی نکرد، مستندات رسمی نسخه نصب‌شده خود را بررسی کنید.
