# Flutter الدرس 4 — Layout I · التخطيط الأول

المشروع ده هو نهاية الدرس الرابع: `Row` و `Column`، والمحورين، والتجاوز (overflow) وحله بـ `Expanded`، و `flex` و `Flexible`، وعنصر بيسكرول جوه `Column`.

صفحة الدرس على الموقع: https://mobile-app-a-to-z.pages.dev/flutter-4/
القناة على يوتيوب: https://www.youtube.com/@MobileAppAtoZ

## اللي في المشروع

```
lib/
├── main.dart                     التطبيق
├── screens/layout_page.dart      الشاشة: كارت منتج، صف أربع كروت، نص طويل، قائمة بتمرر
└── widgets/
    ├── product_card.dart         حل التاسك: Row + SizedBox + Expanded(Column)
    └── offer_card.dart           كارت صغير بيتقسم بـ Expanded
```

الشاشة بتعرض أربع حالات من الدرس:

1. كارت منتج: `Row` جواه صورة بمقاس ثابت، والجزء النصي في `Column` جوه `Expanded`.
2. صف أربع كروت على عرض واحد: كلهم `Expanded` (واحد منهم `flex: 2`) فمفيش شريط أصفر وأسود.
3. `Flexible` مع نص طويل و `TextOverflow.ellipsis`.
4. `ListView` جوه `Column` ملفوف في `Expanded`، وإلا يحصل تجاوز.

## المتطلبات

- Flutter SDK (Flutter 3.50.2 / Dart 3.14.2).
- Chrome للتشغيل من غير محاكي.

## التشغيل

```bash
flutter pub get
flutter run -d chrome
```

الاختبار والبناء:

```bash
flutter test
flutter build web
```

## جرّب بنفسك (تاسك الدرس)

1. اعمل كارت منتج: صورة بمقاس ثابت، واسم، وسعر، وزرار.
2. استخدم `Row` للصف، وجوه الصورة مقاسها ثابت بـ `SizedBox`، والجزء اللي فيه الاسم والسعر في `Column` جوه `Expanded`.
3. خلّي `Column` بـ `mainAxisSize.min` و `crossAxisAlignment.start`، والفراغات بـ `SizedBox` مع `const`.
4. جرّب على عرض ضيق (نص الشاشة) وتأكد إن مفيش تجاوز ومفيش شريط أصفر وأسود.
5. لو لقيت عنصر بيسكرول جوه `Column`، ديله `Expanded`.

## ملاحظات

- عشان تشوف التجاوز بنفسك: شيل `Expanded` من صف الكروت الأربعة، هتلاقي الشريط الأصفر والأسود وتحذير `RenderFlex overflowed` في الكونسول.
- `mainAxisAlignment` مش بيفرق لما الأبناء واخدين كل المساحة بـ `Expanded`.
- واجهة المشروع بالإنجليزي زي كود الدرس. العربي و RTL في الدرس 6.

## النسخة والاستيراد

- المشروع اتعمل واتجرب على **Flutter 3.50.2** و **Dart 3.14.2** (`flutter analyze` و `flutter test` و `flutter build web` كلهم نضاف).
- الاستيراد هنا `package:material_ui/material_ui.dart`، وده اللي `flutter create` بيولّده في Flutter 3.50 (اتفصل عن `package:flutter/material.dart` اللي بقى deprecated).
- لو نسخة فلتر عندك أقدم (قبل 3.47) استبدل الاستيراد بـ `package:flutter/material.dart`، وشيل `material_ui` من `pubspec.yaml`.
