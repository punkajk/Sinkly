# Build Instructions for Sink Flutter App

## ✅ Android APK (Built Successfully)

### Location
```
E:\Project\MeowCode\SinkApp\build\app\outputs\flutter-apk\app-release.apk
```

### File Details
- **Size**: 25.01 MB
- **Build Type**: Release (signed with debug key)
- **Target SDK**: 34
- **Min SDK**: 21 (Android 5.0+)

### Build Command
```bash
cd E:\Project\MeowCode\SinkApp
C:\flutter\flutter\bin\flutter.bat build apk --release
```

### Installation on Android Device
```bash
# Via ADB
adb install build\app\outputs\flutter-apk\app-release.apk

# Or transfer the APK to your device and install manually
```

### Build Notes
- Code minification/obfuscation is **disabled** to avoid R8 issues
- Signed with debug key (suitable for testing, not production)
- For production release:
  1. Create a proper signing keystore
  2. Configure signing in `android/key.properties`
  3. Update `android/app/build.gradle.kts` to use release signing config
  4. Optionally re-enable minification with proper ProGuard rules

## ❌ iOS IPA (Not Available on Windows)

Building an iOS app (IPA file) **requires macOS with Xcode installed**. It cannot be built on Windows.

### Prerequisites for iOS Build (macOS only)
1. **macOS** (12.0 or higher recommended)
2. **Xcode** (14.0 or higher)
3. **CocoaPods** installed (`sudo gem install cocoapods`)
4. **Apple Developer Account** (for App Store distribution)

### Build Commands (macOS only)
```bash
# Navigate to project
cd /path/to/SinkApp

# Install iOS dependencies
cd ios
pod install
cd ..

# Build IPA for simulator (no signing required)
flutter build ios --simulator

# Build IPA for device (requires signing)
flutter build ios --release

# Build IPA archive
flutter build ipa

# The IPA will be located at:
# build/ios/ipa/sink.ipa
```

### iOS Signing Configuration
1. Open `ios/Runner.xcworkspace` in Xcode
2. Select the "Runner" project
3. Go to "Signing & Capabilities"
4. Select your Team and configure signing certificates
5. Update Bundle Identifier if needed (currently: `me.rinme.sink`)

## Alternative Build Methods

### Using CI/CD
If you don't have access to macOS, you can use cloud CI/CD services:

1. **GitHub Actions** (Free for public repos)
   - Use macOS runners for iOS builds
   - Example workflow: `.github/workflows/build-ios.yml`

2. **Codemagic** (Free tier available)
   - Supports Flutter iOS builds
   - https://codemagic.io

3. **Bitrise** (Free tier available)
   - CI/CD for mobile apps
   - https://www.bitrise.io

### Build Both Platforms
```bash
# Android
flutter build apk --release

# iOS (macOS only)
flutter build ipa --release
```

## Troubleshooting

### Android Build Issues

**Problem**: NDK license not accepted
**Solution**: Already resolved by creating license files manually

**Problem**: R8 minification errors
**Solution**: Minification disabled in `android/app/build.gradle.kts`

**Problem**: Build fails with "SDK not found"
**Solution**: Ensure Android SDK is installed and `local.properties` points to correct location

### iOS Build Issues (macOS)

**Problem**: CocoaPods not installed
**Solution**: `sudo gem install cocoapods`

**Problem**: Signing error
**Solution**: Configure signing in Xcode or use `--no-codesign` for simulator builds

**Problem**: Missing provisioning profile
**Solution**: Create one in Apple Developer Portal or let Xcode manage automatically

## Development Builds

For faster development iteration:

```bash
# Debug build (faster, larger file size)
flutter build apk --debug

# Profile build (for performance testing)
flutter build apk --profile
```

## App Bundle for Google Play

For Google Play Store distribution, build an App Bundle instead of APK:

```bash
flutter build appbundle --release

# Output: build/app/outputs/bundle/release/app-release.aab
```

## Version Management

Update version in `pubspec.yaml`:

```yaml
version: 1.0.1+2  # 1.0.1 is version name, 2 is version code
```

Then rebuild:
```bash
flutter clean
flutter pub get
flutter build apk --release
```

## Testing the APK

Before distribution, test the APK thoroughly:

1. **Install on physical device**
   ```bash
   adb install -r build\app\outputs\flutter-apk\app-release.apk
   ```

2. **Test all features**
   - Server connection
   - Link creation/editing
   - Analytics viewing
   - Real-time monitoring
   - QR code generation
   - Sharing functionality
   - Deep linking

3. **Check performance**
   - Launch time
   - Smooth scrolling
   - Memory usage
   - Network efficiency

## Next Steps

1. ✅ **Android APK** - Built and ready for testing
2. ⏸️ **iOS IPA** - Requires macOS/Xcode (use CI/CD or macOS machine)
3. 📝 **Proper signing** - Create release keystore for production
4. 🚀 **Distribution** - Upload to Google Play Store / Apple App Store
5. 📊 **Analytics** - Set up crash reporting (Firebase Crashlytics recommended)
6. 🔒 **Security** - Review and harden ProGuard rules when re-enabling minification

## Files Generated

```
build/
├── app/
│   └── outputs/
│       └── flutter-apk/
│           ├── app-release.apk          ← ✅ Ready to install
│           └── app-release.apk.sha1
└── ...
```

## Environment Info

- **Flutter**: 3.29.3 (stable)
- **Dart**: SDK included with Flutter
- **Platform**: Windows 11 (24H2)
- **Android SDK**: 34.0.0
- **Build Date**: 2026-04-08

---

**Note**: The current APK is signed with debug keys and suitable for testing only. For production release to Google Play Store, you must create a proper keystore and configure release signing.
