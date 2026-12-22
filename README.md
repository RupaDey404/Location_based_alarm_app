# Location Alarm

Pick a place on the map. When you get close to it, the alarm rings. The app is being built with Flutter for Android.

## What has been done so far

### 1. Web prototype ([location-alarm.html](location-alarm.html))

A single HTML file. Open it in a browser. No build is needed.

- Map with Leaflet and OpenStreetMap. Tap to pick a destination.
- Search for a place by name (uses Nominatim).
- Slider to set the radius.
- Alarms are saved in `localStorage`.
- Live tracking with `navigator.geolocation.watchPosition`. Distance is calculated with the haversine formula.
- When you enter the radius, a full-screen alarm shows. It beeps and vibrates. A "Stop" button turns it off.
- Light and dark theme.

### 2. Flutter app: Phase 0 (map and pin)

- **[lib/main.dart](lib/main.dart)**: The app (`LocationAlarmApp`) uses a Material 3 indigo theme, light and dark. The home screen is `MapScreen`.
- **[lib/features/map/map_screen.dart](lib/features/map/map_screen.dart)**:
  - Shows a Google Map centered on Dhaka (zoom 12).
  - Tap the map to drop a destination pin with a red 500 m radius circle.
  - The bottom bar shows the picked latitude, longitude and radius.
- **Dependency**: `google_maps_flutter` ([pubspec.yaml](pubspec.yaml)).
- **Android setup**:
  - [android/app/build.gradle.kts](android/app/build.gradle.kts) reads `MAPS_API_KEY` from `android/local.properties` and passes it to the manifest with `manifestPlaceholders`. The key is not committed to git.
  - [AndroidManifest.xml](android/app/src/main/AndroidManifest.xml) has the `INTERNET` permission and the `com.google.android.geo.API_KEY` meta-data.
- The app has been built once in debug mode.

## Setup

1. In Google Cloud Console, enable **Maps SDK for Android** and create an API key.
2. Add the key to `android/local.properties`:
   ```
   MAPS_API_KEY=your_key_here
   ```
3. Run the app:
   ```
   flutter pub get
   flutter run
   ```

## Still to do

- [ ] Location permission (`ACCESS_FINE_LOCATION` and background location)
- [ ] UI to change the radius
- [ ] Save alarms on the device
- [ ] Live location tracking, also in the background
- [ ] Ring the alarm when you enter the radius (sound, vibration, notification)
- [ ] Search for a place
