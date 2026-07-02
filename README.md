# Crypto Tracker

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
├── main.dart                          # App entry point (ProviderScope)
└── features/
    └── crypto_list/
        ├── data/
        │   ├── models/
        │   │   └── crypto_model.dart          # DTO (id, name, symbol, priceUsd, percentChange24h)
        │   └── repositories/
        │       ├── crypto_repository.dart      # Abstract contract
        │       └── crypto_repository_impl.dart # Dio-based implementation with error handling
        └── presentation/
            ├── notifiers/
            │   └── crypto_list_notifier.dart   # Riverpod providers (CryptoList, CryptoRepository, Dio)
            └── views/
                └── crypto_list_screen.dart     # ConsumerWidget UI
```

### Data Layer Design

- **Abstract repository** (`crypto_repository.dart`): Defines the `fetchTopCryptos()` contract, enabling easy swapping of implementations (real API, mock, etc.).
- **Concrete implementation** (`crypto_repository_impl.dart`): Uses Dio to call the CoinGecko API, with try-catch error handling that rethrows `DioException` and wraps unexpected errors.
- **Model** (`crypto_model.dart`): Pure Dart class with `fromJson` factory, mapping CoinGecko JSON keys (`current_price` → `priceUsd`, `price_change_percentage_24h` → `percentChange24h`).
- **Riverpod wiring**: The `cryptoRepositoryProvider` exposes the abstract `CryptoRepository` type but returns a `CryptoRepositoryImpl` instance, keeping the presentation layer decoupled from the implementation.

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run code generation (watch mode)
dart run build_runner watch

# Run the app
flutter run
```

## Development

- After adding or modifying `@riverpod` annotated classes, run `dart run build_runner build` to regenerate the `.g.dart` files.
- All analysis must pass `flutter analyze` before committing.
