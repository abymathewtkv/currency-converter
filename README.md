# Purpose of the Application

The app is designed to help users convert currencies quickly and accurately, providing real-time exchange rates, historical trends, and a seamless user experience.

# 📱 Currency Converter App

A Flutter application built using **Clean Architecture + BLoC**, supporting **Firebase authentication**, **currency conversion via API**, caching, retries, and smooth UI transitions.

---

## 🚀 Setup Steps

### Requirements
- **Flutter SDK**: `>=3.35.0`
- **Dart SDK**: `>=3.9.0`
- **Firebase CLI** :`14.16.0`

### 1. Clone the repository
```bash
git clone https://github.com/your-username/currency_converter.git
cd currency_converter
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Configure Firebase
- Create a Firebase project in the [Firebase Console](https://console.firebase.google.com/).
- Enable **Email/Password Authentication**.
- Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS).
- Add them to:
  - `android/app/`
  - `ios/Runner/`

### 4. Configure API
Edit `lib/config/env.dart` with your API details:
```dart
class Env {
  static const String baseUrl = "https://api.exconvert.com";
  static const String apiKey = "";
}
```

---

## ▶️ Running the App

### Mock Mode (no API calls)
Run with mock repositories to simulate API responses:
```bash
flutter run --dart-define=MOCK_MODE=true
```

### Real API Mode
Run with live API:
```bash
flutter run
```

---

## 💾 Caching Strategy

- **SharedPreferences** used for caching last-used currencies.  
- API responses cached in-memory with a **TTL (Time-to-Live) = 5 minutes**.  
- Keys:
  - `last_from_currency`
  - `last_to_currency`
  - `last_rate_result`

---

## ❌ API Failure Handling

- **Retry logic**: API calls retried up to **3 times** with exponential backoff.  
- **Offline UI**: If offline, last cached rate is shown.  
- **Fallbacks**: User sees a **shimmer effect** for loading and an error `SnackBar` on failure.  

---

## 🏗️ Architecture

### Clean Architecture Flow
```
UI (Flutter Widgets + Bloc/Cubit)
        │
        ▼
Domain (Entities + Use Cases)
        │
        ▼
Data (Repositories + Models)
        │
        ▼
External (API, Firebase, Local DB)
```


---

## 📂 Folder Layout

```
lib/
 ├── config/                  # Configurations
 │    ├── env.dart            # API keys, base URL
 │    ├── routes.dart         # Route definitions
 │    └── theme.dart          # Material theme (light/dark)
 │
 ├── core/                    # Shared utilities
 │    ├── utils/              # Helpers (currency list, formatters)
 │    └── errors/             # Failures, exceptions
 │
 ├── data/                    # Data layer
 │    ├── models/             # CurrencyResponse, TrendResponse
 │    ├── repositories/       # Implementations of repositories
 │    └── sources/            # Remote/local data sources
 │
 ├── domain/                  # Domain layer
 │    ├── entities/           # Core entities
 │    ├── usecases/           # Business logic
 │    └── repositories/       # Abstract repositories
 │
 ├── presentation/            # UI + Bloc
 │    ├── auth/               # Login, Register, Splash
 │    │    ├── bloc/          # AuthBloc, ShakeCubit
 │    │    └── pages/         # LoginPage, RegisterPage, SplashPage
 │    │
 │    ├── home/               # Home page
 │    │    ├── bloc/          # CurrencyBloc
 │    │    ├── pages/         # HomePage
 │    │    └── widgets/       # CurrencyChip, BottomSheet, Shimmer
 │    │
 │    ├── trend/              # Trend page
 │    │    ├── bloc/          # TrendBloc
 │    │    └── pages/         # TrendPage
 │    │
 │    └── common/             # Shared widgets
 │         └── widgets/       # PrimaryButton, form fields
 │
 └── main.dart                # Entry point
```

---

## ✨ Features
- Firebase Authentication (Email/Password)
- Currency conversion with retry & caching
- Responsive Material 3 UI (light/dark mode)
- Shimmer loading effects
- BLoC state management
- Clean Architecture separation
```
