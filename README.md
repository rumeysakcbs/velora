# VELORA — Mini Catalog Application

[English](README.md) | [Türkçe](README_TR.md)

**A Flutter-based fashion catalog and shopping bag simulation inspired by quiet luxury.**

VELORA is an educational mobile application developed for the Flutter Mini Catalog Application assignment. It presents a six-product fashion collection, supports product discovery and variant selection, and simulates a shopping bag and checkout without a backend or real payments.

## Features

- Product catalog loaded from local JSON, displayed in a two-column grid.
- Category filtering and case-insensitive product-name search.
- Product details with images, descriptions, prices, size and color options, and stock information.
- Shared shopping bag with variant-specific entries, quantity controls, stock validation, removal and subtotal calculation.
- Simulated checkout with confirmation and cancellation.
- Turkish lira price formatting, custom typography, campaign imagery and native launcher icons.
- Offline operation after installation; no external API required.

## Screenshots

| Home | Product detail |
| :---: | :---: |
| <img src="docs/screenshots/01_home_screen.webp" width="260" alt="Home screen"> | <img src="docs/screenshots/02_product_detail.webp" width="260" alt="Product detail"> |
| **Product options** | **Shopping bag** |
| <img src="docs/screenshots/03_product_options.webp" width="260" alt="Product options"> | <img src="docs/screenshots/04_shopping_bag.webp" width="260" alt="Shopping bag"> |

## Development environment

| Component | Version / tool |
| --- | --- |
| Flutter SDK | 3.50.1 (stable) |
| Dart SDK | 3.14.0 |
| Editor | Visual Studio Code |
| Android tooling | Android Studio, Android SDK and emulator |
| Development host | macOS, Apple Silicon |
| Tested device | Pixel 9 Android emulator |
| Project platforms | Android and iOS (iOS runtime not verified) |

The project uses the Material widget implementation from its Flutter template (`material_ui`). No additional application packages were introduced for state management, networking or typography. The optional native icon-generation script uses Python and Pillow, which are not required to run the Flutter application.

## Getting started

Install Flutter and configure Android Studio and an Android emulator. For iOS development, macOS and Xcode are required.

Clone this repository using the URL from GitHub's **Code** menu, then open the repository folder in a terminal.

```bash
flutter --version
flutter doctor
flutter pub get
flutter devices
flutter run
```

To select a specific connected device, use `flutter run -d DEVICE_ID`, replacing `DEVICE_ID` with the identifier reported by `flutter devices`.

### Android release build

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

This is a local release build, not a Google Play publication.

## Architecture

```text
lib/
├── core/       # Design constants, theme and price formatting
├── models/     # Product and shopping bag item models
├── services/   # Local JSON data loading
├── screens/    # Catalog, product detail and shopping bag
├── widgets/    # Reusable UI components
└── main.dart   # Application entry point
assets/
├── data/       # products.json
├── fonts/      # Cormorant Garamond and its license
├── icons/      # Launcher icon sources
└── images/     # Product and campaign images
scripts/        # Native icon generation
test/          # Automated tests
```

`ProductService` reads bundled JSON with `rootBundle` and maps it to `Product` objects using `fromJson`. The model also provides `toJson`. The home screen renders products using `GridView.builder`; the shopping bag uses a list-based layout. Named routes carry a `Product` argument to the detail screen. `CartState` uses `ChangeNotifier`, exposed through `CartScope` (`InheritedNotifier`), to share shopping bag state across screens. Size and color distinguish entries, while stock is checked at product level.

## Assignment alignment

The implementation demonstrates the course objectives: stateless and stateful widgets, basic Dart collections and null safety, navigation and route arguments, JSON serialization, dynamic lists and grids, asset management, search/filtering and basic state updates. The assignment's sample API is replaced with a bundled demo JSON catalog and custom imagery to support offline operation; no live API integration is claimed.

## Quality assurance

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

Verified on 12 December 2026:

| Check | Result |
| --- | --- |
| Dart formatting | 22 files, no changes |
| Static analysis | No issues found |
| Automated tests | 11 passed |
| Android release APK | Built successfully, 49.4 MB |
| Android launcher name and icon | Visually verified |

Automated tests cover product data loading, widget behavior and shopping bag logic. The supplied screenshots demonstrate the main Android user flows; they are not a complete manual test record. iOS runtime and release-mode functional testing are not independently confirmed.

## Design and assets

The visual identity combines ivory, sand and charcoal tones with Cormorant Garamond headings. Product and campaign imagery was AI-generated for the educational demo. The font license is included in `assets/fonts/OFL.txt`. All catalog entries and prices are illustrative.

## Scope and limitations

- No backend, authentication, real payments or order persistence.
- Shopping bag state is in memory and resets on application restart.
- Product images do not change with selected colors; stock is tracked per product rather than per variant.
- Prices use floating-point arithmetic for demonstration; production financial systems should use integer minor units or exact decimal arithmetic.

## Author

Rümeysa Kocabaş — Computer Engineering

Educational Flutter mini catalog project, December 2026.
