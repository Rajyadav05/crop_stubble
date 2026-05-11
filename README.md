# 🌾 Crop Stubble

Agricultural field mapping Flutter app — Phase 1 foundation.

## Features (Phase 1)

- ✅ Google Maps integration (Hybrid / Satellite mode)
- ✅ High-accuracy GPS location detection
- ✅ Live lat/lng display overlay with accuracy indicator
- ✅ Permission handling (denied / permanently denied / GPS off)
- ✅ Dark agricultural-green UI theme
- ✅ "Start Mapping" button (Phase 2 stub)
- ✅ Supabase initialised (ready for Phase 2 backend storage)

## Folder Structure

```
lib/
├── main.dart                   # App entry point + Supabase init
├── screens/
│   └── map_screen.dart         # Primary GPS + map screen
├── services/
│   └── location_service.dart   # GPS & permission logic
├── widgets/
│   ├── coordinates_card.dart   # Lat/lng overlay card
│   └── start_mapping_button.dart # Animated CTA button
├── models/
│   └── location_model.dart     # GPS position data model
└── utils/
    └── app_constants.dart      # API keys & app config
```

## Setup

### 1. Add your Google Maps API key

The key is already configured in:
- `android/app/src/main/AndroidManifest.xml` (meta-data tag)
- `lib/utils/app_constants.dart`

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Run on Android

```bash
flutter run
```

> **Note:** Ensure an Android device or emulator with Google Play Services is connected.

## Tech Stack

| Package | Purpose |
|---|---|
| `google_maps_flutter` | Interactive map |
| `geolocator` | High-accuracy GPS |
| `permission_handler` | Runtime permissions |
| `supabase_flutter` | Backend (Phase 2+) |

## Phases

| Phase | Status | Description |
|---|---|---|
| 1 | ✅ **Done** | App setup, Maps, GPS, basic UI |
| 2 | 🔜 Planned | Walk-around polygon drawing |
| 3 | 🔜 Planned | Area calculation, Supabase storage |
