# گزارش آزمون نسخهٔ ۰.۹.۲۹ (build 51)

تاریخ: ۹ دسامبر ۲۰۲۶

## نتایج GitHub Actions

- اجرای اول `48290237666` روی `8a5bcda` در `flutter analyze` شکست خورد: یک `)` در تست UI کم بود.
- پس از اصلاح، اجرای `48290713457` روی `7f29fb0` سبز شد: تحلیل، کل تست‌ها، ساخت دو معماری، بررسی ABI/OCR و آپلود artifact موفق.
- اجرای حساب سریع `48390979522` روی `c3992cb` در تحلیل ایستا شکست خورد؛ سه lint اطلاعاتیِ الزام‌آور دربارهٔ استفاده از `const` بود. به همین دلیل تست‌ها و ساخت APK آن اجرا نشدند.
- اصلاح lintها در `e3612a6` push شد. اجرای **`48391755567` سبز** شد: `flutter analyze`، `flutter test --concurrency=1`، ساخت مستقل هر دو APK، بررسی محتوای معماری/OCR و آپلود artifact موفق.
- فایل‌های artifact run 80 با نام‌های `IronPin-0.9.29-armeabi-v7a-release.apk` و `IronPin-0.9.29-arm64-v8a-release.apk` داخل artifact `IronPin-0.9.29-release-APKs` قرار گرفتند. خود artifact Actions یک بسته است؛ در GitHub Release، workflow هر APK را به‌صورت **فایل دانلود مستقل** می‌پیوست.

## امضا و انتشار

- در اجرای سبز `48391755567`، آماده‌سازی کلید هشدار داد که `IRONPIN_KEYSTORE_BASE64` در آن زمان وجود نداشت؛ در نتیجه APKهای آن run با debug key امضا شدند. این run مبنای فایل‌های Release نیست.
- کاربر پس از آن تأیید کرد که secretهای پایدار امضا را در GitHub Actions ثبت کرده است. انتشار با تگ `v0.9.29` باید دوباره workflow را اجرا کند؛ فقط اگر تحلیل، تست، ساخت هر دو معماری، بررسی امضا و آپلود موفق شوند، Release ساخته می‌شود.
- رفتار workflow انتشار: دو فایل `armeabi-v7a` و `arm64-v8a` و `SHA256SUMS.txt` به‌عنوان سه asset جداگانه روی Release پیوست می‌شوند؛ فایل ZIP artifact مربوط به Actions، جایگزین این دانلودهای جدا نیست.

## پوشش تست‌های هدف

1. `test/quick_calculator_test.dart`: ورق با ابعاد cm و چگالی فولاد، میلگرد ۶ متری، جدول وزن نبشی/ناودانی، لچکی مثلثی و مقدار عملیات دستی.
2. `test/widget_test.dart`: شش تب رابط و وزن پیش‌فرض ۳۱٫۴ کیلوگرم در حساب سریع.
3. `test/range_ui_test.dart`: دکمهٔ نمودار در کارت قیمت و کنار سه شاخص رنج.
4. `test/range_candidate_stats_test.dart`, `test/range_all_candidates_test.dart`, `test/range_consistency_test.dart`, `test/range_scope_test.dart`: سازگاری کاندیدهای قابل نمایش و آمار.
5. `test/range_backup_test.dart`, `test/backup_rowless_test.dart`, `test/finder_backup_test.dart`: بازیابی، checksum، ادغام و بکاپ بدون ردیف.
6. `test/scale_100k_test.dart`: مسیر رنج در آرشیو بزرگ.

## وضعیت

- [x] تحلیل ایستا و همهٔ تست‌های CI روی `e3612a6` سبز
- [x] هر دو معماری در CI جداگانه ساخته و بررسی شدند
- [x] artifact Actions آپلود شد
- [ ] اجرای تگ با secretهای جدید: امضای پایدار، هر دو APK و Release با دو asset مستقل باید مانیتور و تأیید شوند
