# flutter

مشروع Flutter بسيط بشاشة رئيسية عربية واحدة (من اليمين لليسار)، وملف GitHub Actions
بيبني نسخة APK من نوع release ويرفعها كـ artifact مع كل push.

## التشغيل محليًا

```bash
flutter pub get
flutter run
```

## البناء

```bash
flutter build apk --release
```

الملف الناتج: `build/app/outputs/flutter-apk/app-release.apk`

## البناء التلقائي على GitHub Actions

- الملف: `.github/workflows/build.yml`
- بيشتغل مع كل push على `main` أو `master`، وكمان يدويًا من تبويب **Actions** (زرار *Run workflow*).
- بيستخدم Flutter 3.50.3 و JDK 17، ويرفع الـAPK باسم `release-apk` في صفحة الـrun.
