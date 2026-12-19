# Lifecycle Tracker

**A Flutter & Android app that observes native Activity lifecycle events in real time via MethodChannel.**
**اپلیکیشن فلاتر و اندروید برای رهگیری و نمایش لحظه‌ای رویدادهای چرخه حیات Activity از طریق MethodChannel.**

![Flutter](https://img.shields.io/badge/Flutter-App-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.13.5-0175C2?logo=dart&logoColor=white)
![Kotlin](https://img.shields.io/badge/Android-Kotlin-7F52FF?logo=kotlin&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android%20Only-3DDC84?logo=android&logoColor=white)

[English](#english) · [فارسی](#persian)

---

<a id="english"></a>

## Overview

**Lifecycle Tracker** is a minimal Flutter + native Android (Kotlin) utility that listens to Android `Activity` lifecycle callbacks in `MainActivity.kt` and streams them to Flutter over a `MethodChannel` (`com.example.lifecycle_tracker/lifecycle`).

## Key Features

- **Native-to-Flutter Event Bridge**: Communicates between Kotlin (`MainActivity.kt`) and Dart (`lib/main.dart`) over `MethodChannel('com.example.lifecycle_tracker/lifecycle')`.
- **Initial Event Retrieval & Deduplication**: Calls `getInitialEvents` during `initState` to retrieve buffered startup events, deduplicating entries by `event` and `timestamp`.
- **Live Event Streaming**: Receives `onLifecycleEvent` pushes from Android native code and prepends them to the event history list.
- **Color-Coded Lifecycle Mapping**: Assigns distinct icons and colors to all 7 standard Android lifecycle events: `onCreate`, `onStart`, `onResume`, `onPause`, `onStop`, `onRestart`, and `onDestroy`.
- **Material 3 UI**: Clean light theme seeded with `Colors.indigo`, displaying the latest active lifecycle state (defaulting to `'Waiting...'`) and a clear-history button (`Icons.delete_sweep`).

## Tech Stack & Dependencies

Exact packages from `pubspec.yaml` (Dart SDK `^3.13.5`):

| Package | Version | Purpose |
| :--- | :---: | :--- |
| `flutter` | `SDK` | Flutter framework and `MethodChannel` platform integration |
| `cupertino_icons` | `^1.0.8` | Default Cupertino icon set |

**Dev dependencies:** `flutter_test` (SDK), `flutter_lints` (`^6.0.0`).

**Native bridge:** Kotlin `MainActivity.kt` with Java/Kotlin target JVM 17.

## Project Structure

```text
lifecycle_tracker/
├── android/
│   ├── app/
│   │   ├── build.gradle.kts
│   │   └── src/main/kotlin/com/example/lifecycle_tracker/
│   │       └── MainActivity.kt  # Native Android lifecycle observer & MethodChannel host
│   ├── build.gradle.kts         # Uses standard google() & mavenCentral()
│   └── settings.gradle.kts
├── lib/
│   └── main.dart                # MethodChannel listener, color/icon mapping & Material 3 UI
├── test/
│   └── widget_test.dart
├── analysis_options.yaml
├── pubspec.lock
└── pubspec.yaml
```

## Prerequisites & Getting Started

- **Flutter SDK** compatible with Dart `^3.13.5`
- **Android SDK** & **JDK 17** (Android emulator or physical device)

```bash
git clone https://github.com/sadranosaurusrex/lifecycle_tracker.git
cd lifecycle_tracker
flutter pub get
flutter run
```

## Usage & Notes

- Launch the app on an Android device or emulator, then minimize, resume, rotate, or return to the app to observe lifecycle transitions streamed from Kotlin into Flutter.
- **Android only**: This repository only contains the `android/` platform folder (no `ios/` or desktop targets) because it demonstrates a native Android `Activity` lifecycle observer.
- **Default package ID**: Uses `com.example.lifecycle_tracker` as its Android `applicationId` and `MethodChannel` prefix.

---

<a id="persian"></a>

<div dir="rtl">

## معرفی پروژه

**Lifecycle Tracker** یک اپلیکیشن سبک فلاتر و اندروید بومی (Kotlin) است که رویدادهای چرخه حیات `Activity` را در `MainActivity.kt` شنود کرده و از طریق یک `MethodChannel` با نام `com.example.lifecycle_tracker/lifecycle` به لایه Dart ارسال می‌کند.

## قابلیت‌های کلیدی

- **پل ارتباطی Native به Flutter**: تبادل پیام بین Kotlin (`MainActivity.kt`) و Dart (`lib/main.dart`) با استفاده از `MethodChannel('com.example.lifecycle_tracker/lifecycle')`.
- **دریافت رویدادهای اولیه و حذف موارد تکراری**: فراخوانی متد `getInitialEvents` در `initState` برای دریافت رویدادهای اولیه و حذف موارد تکراری بر اساس `event` و `timestamp`.
- **دریافت زنده رویدادها**: دریافت پیام‌های `onLifecycleEvent` از کد بومی اندروید و افزودن آن‌ها به ابتدای لیست تاریخچه.
- **رنگ‌بندی و آیکون اختصاصی**: نمایش رنگ و آیکون متمایز برای هر ۷ رویداد اصلی چرخه حیات اندروید: `onCreate`، `onStart`، `onResume`، `onPause`، `onStop`، `onRestart` و `onDestroy`.
- **رابط کاربری Material 3**: تم روشن بر پایه `Colors.indigo` همراه با نمایش آخرین وضعیت فعلی (پیش‌فرض `'Waiting...'`) و دکمه پاک‌سازی تاریخچه (`Icons.delete_sweep`).

## فناوری‌ها و وابستگی‌ها

پکیج‌های دقیق مندرج در `pubspec.yaml` (نسخه Dart SDK برابر `^3.13.5`):

| پکیج | نسخه | کاربرد |
| :--- | :---: | :--- |
| `flutter` | `SDK` | فریمورک فلاتر و ابزارهای `MethodChannel` |
| `cupertino_icons` | `^1.0.8` | آیکون‌های پیش‌فرض کوپرتینو |

**وابستگی‌های توسعه (Dev):** `flutter_test` (SDK)، `flutter_lints` (`^6.0.0`).

**کد بومی اندروید:** `MainActivity.kt` (زبان Kotlin با هدف JVM 17).

## ساختار پروژه

<div dir="ltr">

```text
lifecycle_tracker/
├── android/
│   ├── app/
│   │   ├── build.gradle.kts
│   │   └── src/main/kotlin/com/example/lifecycle_tracker/
│   │       └── MainActivity.kt  # Native Android lifecycle observer & MethodChannel host
│   ├── build.gradle.kts         # Uses standard google() & mavenCentral()
│   └── settings.gradle.kts
├── lib/
│   └── main.dart                # MethodChannel listener, color/icon mapping & Material 3 UI
├── test/
│   └── widget_test.dart
├── analysis_options.yaml
├── pubspec.lock
└── pubspec.yaml
```

</div>

## پیش‌نیازها و نحوه اجرا

- **Flutter SDK** سازگار با Dart `^3.13.5`
- **Android SDK** و **JDK 17** (شبیه‌ساز یا دستگاه واقعی اندروید)

<div dir="ltr">

```bash
git clone https://github.com/sadranosaurusrex/lifecycle_tracker.git
cd lifecycle_tracker
flutter pub get
flutter run
```

</div>

## نحوه استفاده و نکات

- پس از اجرا روی دستگاه یا شبیه‌ساز اندروید، برنامه را Minimize کنید، دوباره باز کنید یا صفحه را بچرخانید تا رویدادهای چرخه حیات به‌صورت زنده ثبت و نمایش داده شوند.
- **مختص اندروید**: این مخزن فقط شامل پوشه `android/` است (بدون `ios/` یا دسکتاپ) زیرا برای نمایش چرخه حیات `Activity` اندروید طراحی شده است.
- **شناسه پکیج پیش‌فرض**: از `com.example.lifecycle_tracker` به‌عنوان `applicationId` و پیشوند `MethodChannel` استفاده می‌کند.

</div>

---

<p align="center">Built by <a href="https://github.com/sadranosaurusrex">@sadranosaurusrex</a></p>
