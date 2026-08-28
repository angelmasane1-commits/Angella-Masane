# SPIRO Mobile App 🏍️
### *Ride Into The Future*

A full-featured Flutter mobile application for **Spiro Electric Motorcycles** — covering the complete customer journey: buying a motorcycle, diagnosing problems, and managing returns.

---

## 📱 Screens Overview

The app has **13 unique screens**, each serving a distinct purpose:

| # | Screen | Description |
|---|--------|-------------|
| 1 | **Splash Screen** | Animated brand intro with logo and loading indicator |
| 2 | **Login / Sign Up** | Tabbed auth screen with email/password and Google Sign-In |
| 3 | **Home** | Dashboard with hero banner, category pills, Buy & Diagnose quick actions, and featured products |
| 4 | **All Products** | Searchable, filterable catalogue of motorcycles, batteries, and accessories |
| 5 | **Cart** | Shopping cart with quantity controls and order summary |
| 6 | **Checkout** | Delivery address, payment method selection (Mobile Money, Visa, Cash on Delivery), and order placement |
| 7 | **Diagnosis – Select Problem** | Choose your motorcycle model and describe the fault |
| 8 | **Diagnosis – Questions** | Step-by-step guided questions to narrow down the issue |
| 9 | **Diagnosis – Result** | Possible cause, action tips, and a direct **Call Technician** button (0709399174) |
| 10 | **Returns & Warranty** | Submit a return request with order selection, reason, description, and optional photo upload |
| 11 | **Return Status Tracking** | Visual timeline showing the progress of a return request |
| 12 | **Order Tracking** | Real-time style order progress timeline (Received → Processing → Dispatched → Delivered) |
| 13 | **Profile** | User stats, order history, diagnosis history, addresses, payment methods, and logout |

---

## ✨ Features

- **Buy** — Browse electric motorcycles, spare parts, accessories, helmets, and batteries
- **Diagnose** — Interactive fault-finding wizard that guides the user to a probable cause and solution
- **Return** — Raise and track warranty/return requests end-to-end
- **Google Sign-In** — OAuth 2.0 authentication via `google_sign_in`
- **Phone Dialler** — One-tap call to the Spiro technician on `0709399174`
- **Cart & Checkout** — Add to cart, adjust quantities, choose payment method, place order
- **Order & Return Tracking** — Visual timeline trackers for both orders and returns
- **Responsive UI** — Runs on Android, iOS, and Chrome (web)
- **Bottom Navigation** — Home / Categories / Cart / Orders / Profile

---

## 🛠 Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter 3.x (Dart) |
| UI / Fonts | Google Fonts (Inter), Material 3 |
| Authentication | `google_sign_in` v6 |
| Phone / Links | `url_launcher` v6 |
| State | Stateful widgets (no external state manager) |
| Platforms | Android · iOS · Web (Chrome) |

---

## 🗂 Project Structure

```
lib/
├── main.dart                        # App entry point
├── theme/
│   └── app_theme.dart               # Colours, typography, button styles
├── models/
│   └── app_models.dart              # Product, CartItem, Order, MockData
├── widgets/
│   └── shared_widgets.dart          # BottomNav, ProductCard, StatusChip, etc.
└── screens/
    ├── splash_screen.dart
    ├── login_screen.dart
    ├── home_screen.dart
    ├── products_screen.dart
    ├── cart_screen.dart
    ├── checkout_screen.dart
    ├── diagnosis_select_screen.dart
    ├── diagnosis_questions_screen.dart
    ├── diagnosis_result_screen.dart
    ├── returns_screen.dart
    ├── return_status_screen.dart
    ├── order_tracking_screen.dart
    ├── orders_screen.dart
    └── profile_screen.dart
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK ≥ 3.0
- Android Studio / Xcode (for emulators)
- A Google Cloud project (for Google Sign-In — optional)

### Run the app

```bash
# Install dependencies
flutter pub get

# Run on a connected Android device or emulator
flutter run -d emulator-5554

# Run on Chrome
flutter run -d chrome

# Run on iOS Simulator
flutter run -d apple_ios_simulator
```

### Build a release APK

```bash
flutter build apk --release
```

---

## 🔐 Google Sign-In Setup

Google Sign-In works out of the box once you add `google-services.json`:

1. Go to [Google Cloud Console](https://console.cloud.google.com) and create a project
2. Enable the **Google Sign-In API**
3. Create an **OAuth 2.0 Android Client ID**:
   - Package name: `com.spiro.spiro`
   - SHA-1: `3B:87:9D:51:87:11:70:3B:4D:78:7C:1B:85:76:20:C3:4E:D0:F2:D9`
4. Download `google-services.json` and place it at `android/app/google-services.json`
5. Add to `android/build.gradle` (project-level):
   ```groovy
   classpath 'com.google.gms:google-services:4.4.0'
   ```
6. Add to `android/app/build.gradle` (app-level):
   ```groovy
   apply plugin: 'com.google.gms.google-services'
   ```
7. Rebuild: `flutter build apk --debug`

---

## 📞 Technician Contact

The **Contact Technician** button on the Diagnosis Result screen dials:

```
0709399174
```

---

## 🎨 Design

The app follows the Spiro brand identity:

| Token | Value |
|-------|-------|
| Primary | `#F5C518` (Spiro Gold) |
| Dark background | `#0D0D0D` |
| Surface | `#F5F5F5` |
| Success | `#2ECC71` |
| Error | `#E74C3C` |

---

## 📄 License

This project is proprietary to **Spiro** — all rights reserved.
