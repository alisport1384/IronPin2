# گزارش آزمون نسخهٔ ۰.۹.۲۹ (build 51)

تاریخ ثبت تغییرات: ۹ دسامبر ۲۰۲۶

## وضعیت اجرا

- اجرای محلی `flutter analyze` و تست‌ها در sandbox ممکن نیست چون Flutter/Dart در PATH نیستند.
- اجرای CI شمارهٔ `48290237666` روی commit `8a5bcda` شکست خورد: `flutter analyze` در `test/range_ui_test.dart:118` خطای نحوی «Expected to find ')'» داد؛ تست‌ها و ساخت‌ها به‌دلیل این خطا skip شدند.
- علت شناسایی و اصلاح شد: یک پرانتز بسته در ساخت `QuoteCard` داخل `pumpWidget` کم بود. اصلاح به commit بعدی می‌رود؛ این گزارش تا دریافت نتیجهٔ run بعدی **در انتظار CI** است.
- اجرای رسمی workflow `.github/workflows/android.yml` با Flutter 3.24.5 و JDK 17 لازم است تا نتیجهٔ سبز، دو APK، تفکیک ABI، مدل‌های OCR و امضا اثبات شود.
- در این فایل نتیجهٔ اجرا جعل یا از نسخهٔ قبلی کپی نشده است.

## آزمون‌های هدف

1. `test/range_ui_test.dart`: وجود و کارکرد دکمهٔ نمودار مستقیم در کارت قیمت؛ دکمه‌های نمودار کنار هر سه شاخص رنج باید یک Quote واقعی (نه قیمت مصنوعی) انتخاب کنند.
2. `test/range_candidate_stats_test.dart`: کنترل می‌کند همهٔ کاندیدهای معتبرِ قابل نمایش دقیقاً در آمار رنج پوشش داده شوند.
3. `test/range_all_candidates_test.dart`, `test/range_consistency_test.dart`, `test/range_scope_test.dart`: واحدها/کاندیدها/آمار و مسیرهای projection را پوشش می‌دهند.
4. `test/range_backup_test.dart`, `test/backup_rowless_test.dart`, `test/finder_backup_test.dart`: ادغام ایمن، checksum، بازیابی و حالت بکاپ بدون ردیف را پوشش می‌دهند. محدودیت رکورد منفرد ۲ MiB عمداً برقرار است.
5. `test/scale_100k_test.dart`: مسیر رنج در آرشیو بزرگ و معیارهای عملکرد موجود را بررسی می‌کند.

## چک‌لیست پذیرش CI

- [ ] `flutter analyze` → بدون خطا
- [ ] `flutter test --concurrency=1` → تمام آزمون‌ها سبز
- [ ] APK `armeabi-v7a` و APK `arm64-v8a` از همان commit ساخته شوند
- [ ] هر APK فقط کتابخانهٔ ABI خودش و مدل‌های `fas` و `eng` را داشته باشد
- [ ] نسخهٔ APK برابر `0.9.29` و امضای هر دو معتبر و یکسان باشد
- [ ] workflow با tag `v0.9.29` همان دو فایل را در Release منتشر کند
