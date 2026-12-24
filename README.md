# UnitForge — Flutter Unit Converter

An offline, Material 3 mobile utility using Deep Charcoal, Soft Grey and an actual Gold accent. No backend, database, account, API key or internet connection is needed at runtime.

## Features

- 25 measurement units across length, weight (mass), temperature and speed.
- Instant two-way conversions, including Celsius, Fahrenheit and Kelvin.
- Swap units while carrying the unrounded result into the input.
- Reset clears the input and restores the selected category's default unit pair.
- Quick input presets, configurable display precision and scientific notation for very small or very large values.
- Copy results to the clipboard, save up to 30 conversions and recall or clear them.
- Session history is in memory only and is cleared when the app restarts.
- Responsive phone/tablet layout and basic validation, including absolute zero.
- Built-in Flutter widgets, no third-party runtime packages.

## Colour palette

| Name | HEX |
|---|---|
| Deep Charcoal | #2D3436 |
| Soft Grey | #DFE6E9 |
| Accent Gold | #D4AF37 |
| Off-white surface | #F5F7F7 |

The original brief repeated #2D3436 for the gold colour; #D4AF37 is used for a distinct gold accent.

## Requirements

- Flutter stable with Dart 3.4 or newer; Flutter/Dart VS Code extensions.
- Android Studio and an Android SDK/emulator for Android.
- Chrome for a quick web preview.
- macOS with Xcode for iOS.

## Run in VS Code (Windows)

1. Extract this ZIP and open the **UnitForge** folder (the folder containing pubspec.yaml).
2. In the VS Code terminal, run:

   ```powershell
   flutter doctor
   flutter create --project-name unit_forge --org com.unitforge --platforms android,web --no-pub .
   flutter pub get
   flutter run -d chrome
   ```

   The create command generates machine-compatible Flutter platform/Gradle scaffolding, not the app UI; existing Dart source and configuration files are retained (do not add --overwrite). Run it once after extraction. Alternatively run `./scripts/setup.ps1` in PowerShell, or `bash scripts/setup.sh` on macOS/Linux.

3. For mobile, start an Android emulator from Device Manager or connect a USB-debugging-enabled Android test device. Run:

   ```bash
   flutter devices
   flutter run
   ```

   Choose a device if prompted, or use `flutter run -d DEVICE_ID` with an ID shown by flutter devices. For iOS on macOS, generate platforms with `flutter create --project-name unit_forge --org com.unitforge --platforms android,ios,web --no-pub .` before flutter pub get.

## Build Android APK

After the setup above:

```bash
flutter build apk --release
```

Find the resulting APK under `build/app/outputs/flutter-apk/app-release.apk`. For local builds only; configure your own signing before store distribution.

## Project structure

```text
UnitForge/
  lib/
    main.dart
    app.dart
    controllers/converter_controller.dart
    data/unit_catalog.dart
    models/unit.dart
    models/conversion_record.dart
    screens/converter_screen.dart
    services/conversion_service.dart
    theme/app_colors.dart
    theme/app_theme.dart
    utils/number_format.dart
    widgets/category_selector.dart
    widgets/conversion_panel.dart
    widgets/history_sheet.dart
    widgets/precision_panel.dart
    widgets/result_card.dart
    widgets/unit_picker.dart
  scripts/setup.ps1
  scripts/setup.sh
  test/controller_test.dart
  test/conversion_service_test.dart
  test/widget_test.dart
  analysis_options.yaml
  pubspec.yaml
  README.md
```

## Conversion logic

Every unit has a scale and an optional offset relative to a base unit (metre, kilogram, Celsius, metre/second). The formula is:

    base = value * from.scale + from.offset
    result = (base - to.offset) / to.scale

Temperature offsets are handled separately in the catalog. Calculations use double precision; display rounding does not affect the swap calculation. Extremely large numbers beyond finite double precision are rejected.

## Tests

```bash
flutter analyze
flutter test
```

Tests cover reference conversions, all unit-pair round trips, input validation, formatting, controller actions and basic widget interactions. Flutter/Dart SDK was not available in the creation environment, so these tests must be run on your local machine. This archive contains the complete custom source, setup scripts and tests; the SDK-generated Android/iOS/web platform folders and compiled binaries are not bundled.
