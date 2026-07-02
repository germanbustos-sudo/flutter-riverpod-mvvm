# Crypto Tracker Demo

A Flutter Proof of Concept (PoC) application for tracking cryptocurrency prices using the CoinGecko API.

## Architecture

The project follows **MVVM + Riverpod** with a **Feature-First** folder structure.

### Stack

| Layer | Technology |
|-------|-----------|
| State Management | Riverpod 2.x (`riverpod_annotation` + `riverpod_generator`) |
| Networking | Dio |
| Architecture | MVVM (Model-View-ViewModel) |

### Project Structure

```
lib/
├── main.dart                              # App entry point (ProviderScope)
└── features/
    └── crypto_list/
        ├── data/
        │   ├── models/
        │   │   └── crypto_model.dart              # DTO (id, name, symbol, priceUsd, percentChange24h)
        │   └── repositories/
        │       ├── crypto_repository.dart          # Abstract contract
        │       └── crypto_repository_impl.dart     # Dio-based implementation with error handling
        └── presentation/
            ├── notifiers/
            │   └── crypto_list_notifier.dart       # Base Riverpod providers (Dio, CryptoRepository)
            ├── viewmodels/
            │   └── crypto_list_viewmodel.dart      # ViewModel: manages async state + refreshCryptoList()
            └── views/
                └── crypto_list_screen.dart         # ConsumerWidget UI with RefreshIndicator & error handling
```

### MVVM Layers

| Layer | File | Responsibility |
|-------|------|----------------|
| **Model** | `crypto_model.dart` | Data structure with `fromJson` mapping CoinGecko JSON keys (`current_price` → `priceUsd`, `price_change_percentage_24h` → `percentChange24h`) |
| **Repository** | `crypto_repository.dart` / `crypto_repository_impl.dart` | Abstract contract + Dio-based implementation fetching top 50 cryptos by market cap |
| **ViewModel** | `crypto_list_viewmodel.dart` | `AsyncNotifier` annotated with `@riverpod`: calls repository in `build()`, exposes `refreshCryptoList()` for manual refetch |
| **View** | `crypto_list_screen.dart` | `ConsumerWidget` using `ref.watch()` + `.when()`: shows list with pull-to-refresh, loading spinner, or error with retry button |

### Data Flow

```
UI (View) ──watch──> CryptoListViewModel ──read──> CryptoRepository ──http──> CoinGecko API
                         │
                         └── refreshCryptoList() ──> state = loading ──> fetchTopCryptos() ──> state = data/error
```

## Prerequisites

- Flutter SDK (^3.12.0)
- Dart SDK (^3.12.0)
- A device/emulator or web browser

## Installation & Setup

```bash
# 1. Clone the repository
git clone <repo-url>
cd flutter_demo_app

# 2. Install dependencies
flutter pub get

# 3. Run code generation (generates .g.dart files for Riverpod providers)
dart run build_runner build

# 4. Verify everything compiles
flutter analyze

# 5. Run the app
flutter run
```

> **Note**: The CoinGecko API is free and requires no API key for basic usage.

## Development

- After adding or modifying `@riverpod` annotated classes, run `dart run build_runner build` (or `dart run build_runner watch` for auto-rebuild) to regenerate the `.g.dart` files.
- All analysis must pass `flutter analyze` before committing.

