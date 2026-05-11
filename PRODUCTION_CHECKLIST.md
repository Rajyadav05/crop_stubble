# Biomass Marketplace - Production Deployment Checklist

This document outlines the final steps required to deploy the Biomass Marketplace app to production.

## 1. Supabase Backend Hardening

- [ ] **RLS verification**: Ensure Row Level Security is enabled on ALL tables.
- [ ] **API Keys**: Rotate Supabase Anon Key before launch. Never expose the Service Role Key.
- [ ] **Storage Buckets**: Ensure `listings` and `profiles` buckets have correct RLS policies (only owners can insert/update, public can read).
- [ ] **Triggers & Functions**: Verify all database functions (`sync_logistics_to_order`, `auto_create_transaction`, notification triggers) have `security definer` set properly.
- [ ] **Indexes**: Run the `EXPLAIN ANALYZE` command on heavy queries (like fetching listings with geospatial bounds) and verify indexes are hitting.

## 2. Flutter App Configuration

- [ ] **Remove Debug Flags**: Ensure the app builds without the 'DEBUG' banner.
- [ ] **Environment Variables**: Configure the CI/CD pipeline (e.g., GitHub Actions, Codemagic) to inject `SUPABASE_URL` and `SUPABASE_ANON_KEY` securely via `--dart-define`.
- [ ] **Google Maps Key**: Restrict the Google Maps API key in the Google Cloud Console to only your Android package name (and iOS bundle ID) and SHA-1 certificate fingerprint.
- [ ] **Code Obfuscation**: Enable ProGuard for Android to shrink and obfuscate code.

## 3. Performance & Stability Checks

- [ ] **Offline Testing**: Disable internet, verify `OfflineBanner` appears, and the app doesn't crash on API calls.
- [ ] **Pagination limits**: Ensure `ListingsRepository` and `OrdersRepository` enforce limits (e.g., `.limit(20)`) to prevent massive payload downloads.
- [ ] **Image Caching**: Verify `CachedNetworkImage` is working properly for listings and avatars.

## 4. Android Build Process

1. Clean the project:
   ```bash
   flutter clean
   flutter pub get
   ```

2. Run code generation (Freezed):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

3. Build the AppBundle (for Play Store):
   ```bash
   flutter build appbundle --release --obfuscate --split-debug-info=./debug_info --dart-define=ENV=production --dart-define=SUPABASE_URL=YOUR_URL --dart-define=SUPABASE_ANON_KEY=YOUR_KEY --dart-define=GOOGLE_MAPS_API_KEY=YOUR_KEY
   ```

4. Or build the APK (for direct distribution/testing):
   ```bash
   flutter build apk --release --obfuscate --split-debug-info=./debug_info --dart-define=ENV=production --dart-define=SUPABASE_URL=YOUR_URL --dart-define=SUPABASE_ANON_KEY=YOUR_KEY --dart-define=GOOGLE_MAPS_API_KEY=YOUR_KEY
   ```

## 5. Next Steps Post-Launch

- Hook up `AppLogger.e` to **Firebase Crashlytics** or **Sentry**.
- Integrate actual payment gateways (Razorpay/Cashfree) replacing the manual settlement flow.
- Add Firebase Cloud Messaging (FCM) to trigger OS-level push notifications for the in-app notifications already built.
