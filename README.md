# Location Tracker App — Flutter

A Flutter location-tracking project using Google Maps and Geolocator.

## Technology
- Flutter and Dart
- google_maps_flutter
- geolocator

## Getting Started
```bash
git clone https://github.com/nurul-00/Location_Tracker_App.git
cd Location_Tracker_App
flutter pub get
flutter run
```

## Platform Configuration
- Configure a Google Maps API key for each target platform following the official Google Maps Platform instructions.
- Configure location permissions and usage descriptions for Android and iOS.
- Test location permissions, denied-permission flows, and device location settings on a physical device.

## Privacy and Safety
Location data is sensitive. Request permission only when needed, explain why it is used, and avoid storing or sharing location history without clear user consent. Do not commit API keys or secrets.

## Quality Checks
```bash
flutter analyze
flutter test
```

## Status
Review the source for exact tracking behavior and whether location is collected only while the app is active. No license is currently specified.
