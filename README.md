# Evently App

A Flutter events management application built with **Feature-First Clean Architecture**, **Bloc/Cubit**, **Provider** (for theming & localization), **GetIt + Injectable** (DI), **Flutter Map (OpenStreetMap)**, and **Firebase** (Authentication & Cloud Firestore).

## Features

- **Authentication:** Register and log in with Email & Password or Google Sign-In, plus session persistence and sign-out.
- **Real-Time Events Feed:** Browse events created by all users in real time and filter by category (`All`, `Sports`, `Book Club`, `Birthday`, `Meeting`, `Exhibition`).
- **Event Management (Owner-Scoped):** Create new events with category, title, description, date, time, map location, and an editable address field (auto-filled with `city, street, houseNo` from reverse geocoding); edit or delete only events you created.
- **Interactive Maps & Directions (`flutter_map` + OpenStreetMap):**
  - **Map Tab:** Browse geotagged events as markers on an interactive map (with Light/Dark mode tile styling), jump to your current GPS location, and swipe through a synced event carousel.
  - **Location Picker:** Tap anywhere on the map or use GPS to pick an event venue with reverse-geocoded address auto-fill.
  - **Event Details & Directions:** View an embedded map preview and formatted address, and launch turn-by-turn navigation in the Google Maps app via `url_launcher`.
- **Real-Time Favourites & Search:** Add or remove events from your favourites list with live Firestore sync and instant title search.
- **Theming & Localization:** Switch seamlessly between **Light / Dark Mode** (including instant themed category artwork and dark map styling) and **English / Arabic** (`en` / `ar`) with preferences persisted via `SharedPreferences`.
- **Onboarding & Feedback:** First-launch onboarding with theme/language personalization and centralized toast notifications (`fluttertoast`) for success and error feedback.

## Architecture

This project follows **Feature-First Clean Architecture**:

- **Domain Layer (`domain/`):** Pure Dart `entities` (`Equatable`), abstract `repositories`, and single-responsibility `@injectable` `use_cases` returning Dart 3 sealed `Result<T>` (`Success` / `ErrorResult<Failure>`).
- **Data Layer (`data/`):** Firestore, Firebase Auth, and location (`geolocator` / `geocoding`) `data_sources`, `models` extending domain entities, and `repositories` implementations that map SDK exceptions to domain `Failure`s.
- **Presentation Layer (`presentation/`):**
  - **`flutter_bloc` (Cubits):** `AuthCubit`, `HomeCubit`, `MapTabCubit`, `FavCubit`, `EventFormCubit`, and `LocationPickerCubit` manage feature state and stream subscriptions, with declarative UI reactions via `BlocBuilder` / `BlocListener` / `BlocConsumer`.
  - **`provider` (`ConfigProvider`):** Manages app-wide theme (`ThemeMode`) and locale (`en` / `ar`).
- **Dependency Injection (`lib/core/di/`):** Configured via `get_it` and `injectable` (`FirebaseModule` registers `FirebaseAuth`, `FirebaseFirestore`, and `GoogleSignIn`).

## Project Structure

```text
lib/
├── config/
│   └── theme/                  # Light & Dark ThemeData
├── core/
│   ├── di/                     # GetIt + Injectable setup & generated config
│   ├── errors/                 # Failure hierarchy & sealed Result<T>
│   ├── extensions/             # DateTime formatting extensions
│   ├── sources/                # Assets, colors, routes, validators
│   ├── utils/                  # ToastHelper (fluttertoast), MapLauncherHelper (url_launcher)
│   └── widgets/                # Shared UI components (EventItem, CustomTabBar, etc.)
├── features/
│   ├── auth/
│   │   ├── data/               # data_sources, models, repositories
│   │   ├── domain/             # entities, repositories, use_cases
│   │   └── presentation/       # cubit, pages (LoginScreen, RegisterScreen)
│   ├── events/
│   │   ├── data/               # data_sources, models, repositories
│   │   ├── domain/             # entities, repositories, use_cases
│   │   └── presentation/       # cubit, pages (CreateEvent, EventDetails, UpdateEvent)
│   ├── main_layout/
│   │   └── presentation/
│   │       ├── cubit/          # HomeCubit, MapTabCubit, FavCubit
│   │       └── pages/          # MainLayoutScreen & tabs/ (home, map, fav, profile)
│   ├── maps/
│   │   ├── data/               # data_sources (geolocator/geocoding), models, repositories
│   │   ├── domain/             # entities (LocationEntity), repositories, use_cases
│   │   └── presentation/       # cubit (LocationPickerCubit), pages (PickLocationScreen), widgets (OsmTileLayer)
│   └── onboarding/
│       ├── data/models/        # OnboardingModel
│       └── presentation/       # pages (OnboardingScreen), widgets
├── l10n/                       # English & Arabic ARB files and generated localizations
├── prefs_manager/              # SharedPreferences wrapper
├── providers/                  # ConfigProvider (theme & language)
└── main.dart
```

## Tech Stack

- **Flutter & Dart:** Dart SDK `^3.8.1`
- **State Management:** `flutter_bloc`, `provider`, `equatable`
- **Dependency Injection:** `get_it`, `injectable`, `injectable_generator`, `build_runner`
- **Maps & Location:** `flutter_map`, `latlong2`, `geolocator`, `geocoding`, `url_launcher`
- **Backend:** `firebase_core`, `firebase_auth`, `cloud_firestore`, `google_sign_in`
- **Localization & Storage:** `flutter_localizations`, `intl`, `shared_preferences`
- **UI & Feedback:** `fluttertoast`, `smooth_page_indicator`, `flutter_native_splash`, `flutter_launcher_icons`

## Getting Started

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```
2. **Generate localizations and DI configuration:**
   ```bash
   flutter gen-l10n
   dart run build_runner build
   ```
3. **Run the app:**
   ```bash
   flutter run
   ```
