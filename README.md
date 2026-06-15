# flutter-from-zero 📱

**Country Explorer** — a real mobile app built with Flutter. One Dart codebase compiles to **iOS and Android** (and web/desktop). Search countries, tap for detail, all from a free public API.

This is **Day 48** of my [TechFromZero](https://dev48v.infy.uk/techfromzero.php) series: a new technology every day, built from scratch.

👉 **Live walkthrough + in-browser demo:** https://dev48v.infy.uk/tech/day48-flutter.html

---

## Why Flutter

Write the UI once in Dart, ship it everywhere. Flutter draws every pixel with its own engine, so the app looks and behaves identically across platforms — no separate Swift and Kotlin teams.

```
one Dart codebase → 📱 iOS  +  🤖 Android  +  🌐 web  +  🖥 desktop
```

## The three widgets behind most apps

1. **FutureBuilder** — load async API data and rebuild as it resolves (spinner → list → error).
2. **ListView.builder** — a lazy, recycling scroll list (smooth even with 250 countries).
3. **Navigator** — push the detail screen, pop it with the back gesture.

## Run it

```bash
flutter create country_explorer   # or clone this repo
flutter pub get
flutter run                        # hot-reloads onto your phone / emulator
```

Needs the [Flutter SDK](https://docs.flutter.dev/get-started/install). Data comes from the free **REST Countries** API — no key required.

## Project structure

```
flutter-from-zero/
├── pubspec.yaml          # deps: http
├── lib/
│   ├── main.dart         # app entry, search + list + FutureBuilder
│   ├── country.dart      # the Country model (fromJson)
│   └── api.dart          # fetchCountries() → REST Countries
└── README.md
```

## The core of it

```dart
FutureBuilder<List<Country>>(
  future: fetchCountries(),
  builder: (ctx, snap) => snap.hasData
      ? CountryListView(snap.data!)
      : const Center(child: CircularProgressIndicator()),
)
```

List + detail + navigation + async data — the skeleton of nearly every mobile app, from one codebase.

---

Part of [TechFromZero](https://dev48v.infy.uk/techfromzero.php) · built by [dev48v](https://github.com/dev48v).
