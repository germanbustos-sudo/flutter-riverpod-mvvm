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
        │   ├── models/                # Data models (DTOs)
        │   └── repositories/          # Data sources & API calls
        └── presentation/
            ├── notifiers/             # ViewModels (Riverpod providers)
            └── views/                 # UI screens (ConsumerWidget)
```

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
