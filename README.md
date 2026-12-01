<div align="center">

<img src="docs/icon.png" alt="Hisabat icon" width="96" height="96">

![hisabat-ledger](docs/banner.png)

An Arabic customer debt ledger with a right-to-left interface. Your data stays on the phone.

دفتر ديون العملاء بالعربي، واجهة من اليمين لليسار. البيانات تبقى على الهاتف فقط.

![release](https://img.shields.io/github/v/release/Abdelrahman1144/hisabat-ledger?color=2563eb&label=release) ![downloads](https://img.shields.io/github/downloads/Abdelrahman1144/hisabat-ledger/total?color=16a34a&label=downloads) ![platform](https://img.shields.io/badge/platform-Android-3ddc84?logo=android&logoColor=white) ![stars](https://img.shields.io/github/stars/Abdelrahman1144/hisabat-ledger?style=flat&color=eab308) ![language](https://img.shields.io/badge/language-AR%20%28RTL%29-e11d48) ![lock](https://img.shields.io/badge/lock-fingerprint-7c3aed) ![data](https://img.shields.io/badge/data-on%20phone%20only-0d9488)

[✨ Features](#-features--المزايا) · [📊 Overview](#-overview--نظرة-عامة) · [📱 Screenshots](#-screenshots--لقطات-الشاشة) · [📥 Install](#-install--التثبيت) · [🧩 Source](#-source--عن-المصدر)

</div>

## ✨ Features (v1.9) / المميزات (الإصدار 1.9)

| | English | العربية |
|---|---|---|
| 👥 | Customer list with balances ("owes you" / "you owe"), search, and totals | قائمة عملاء مع الرصيد: "عليه" و"له"، وبحث، وإجمالي لك وعليك |
| 🧾 | Per-customer statement with date, note and running balance | كشف حساب لكل عميل بالتاريخ والملاحظة والرصيد التراكمي |
| 📤 | Export a customer statement as PDF, or Excel with one sheet per customer | تصدير كشف العميل PDF، وتصدير Excel بورقة لكل عميل |
| 🗂️ | Several separate accounts, with move or copy of customers between them | عدة حسابات منفصلة، ونقل أو نسخ العملاء بينها |
| 💾 | Backup and restore (replace or merge) | نسخ احتياطي واسترجاع (استبدال أو دمج) |
| 🌗 | Light and dark modes, fingerprint lock | وضع فاتح وداكن، وقفل بالبصمة |

## 📊 Overview / نظرة عامة

![overview](docs/overview.png)

## 📱 Screenshots / لقطات الشاشة

The screenshots use sample names and amounts. / اللقطات تستخدم أسماء ومبالغ تجريبية.

<div align="center">

| Start / البداية | Customers / العملاء | Accounts menu / قائمة الحسابات | Statement / كشف الحساب |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/01-start-screen.png" width="200"> | <img src="docs/screenshots/02-customers-list.png" width="200"> | <img src="docs/screenshots/03-account-menu.png" width="200"> | <img src="docs/screenshots/04-customer-statement.png" width="200"> |

</div>

## 📥 Install / التثبيت

1. Open the [latest release](https://github.com/Abdelrahman1144/hisabat-ledger/releases/latest) and download `Hisabat-v1.9.apk`. / افتح [آخر إصدار](https://github.com/Abdelrahman1144/hisabat-ledger/releases/latest) ونزّل `Hisabat-v1.9.apk`.
2. Open the file on your phone. Allow "Install from unknown sources" if Android asks. / افتح الملف على الهاتف. فعّل "التثبيت من مصادر غير معروفة" إن طلب الهاتف.

## 🧩 About the source / عن المصدر

- Version 1.0 was written in Java and is in `v1.0-java-source`. / الإصدار الأول (1.0) كُتب بجافا، وهو في `v1.0-java-source`.
- Versions 1.1 to 1.9 were edited directly at the smali level because the original Java is no longer available. / الإصدارات من 1.1 إلى 1.9 عُدّلت مباشرة على مستوى smali لأن الجافا الأصلي لم يعد موجودًا.
- So the real source of 1.9 is `apktool-decoded-v1.9` (apktool output: smali and resources). It was not rebuilt from that folder. / لذلك مصدر الإصدار 1.9 الفعلي هو `apktool-decoded-v1.9` (ناتج apktool: smali وموارد). لم يُعد بناؤه من هذا المجلد.
- The signing key is not published. Anyone who builds the app signs it with their own key, so it will not update over the official build. / مفتاح التوقيع غير منشور. من يبني التطبيق بنفسه يوقّعه بمفتاحه، ولن يتحدّث فوق النسخة الرسمية.

👨‍💻 Developer / المطوّر: عبدالرحمن
