# Sink - Flutter Mobile App

A cross-platform Flutter mobile app for the [Sink link shortener](https://github.com/miantiao-me/Sink) web application. Supports iOS and Android with platform-specific optimizations.

## Features

- **Multi-Server Support**: Connect to multiple self-hosted Sink instances
- **Link Management**: Create, edit, delete, and search short links
- **Analytics Dashboard**: View clicks, visitors, referrers, countries, and more
- **Real-time Monitoring**: Live event feed of link visits
- **QR Code Generation**: Generate and share QR codes for links
- **Native Share Integration**: Receive shared URLs to create short links
- **Platform-Adaptive UI**: Material Design 3 on Android, Cupertino on iOS
- **Multi-language Support**: EN, ZH-CN, ZH-TW, DE, FR, TH, VI

## Requirements

- Flutter SDK 3.29+
- Dart SDK 3.7+
- Android Studio / Xcode for platform builds
- A Sink server instance

## Getting Started

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Generate Code (freezed, json_serializable)

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 3. Run Development Build

```bash
# Android
flutter run -d android

# iOS
flutter run -d ios
```

### 4. Build Release

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

## 🚀 Automated Releases (CI/CD)

This project includes GitHub Actions workflows for automated building and releasing.

### Quick Release

Create a new release by pushing a version tag:

```bash
# Create unsigned release (for testing)
git tag v1.0.0
git push origin v1.0.0

# Or use the automated script
./scripts/release.sh  # Linux/macOS
./scripts/release.ps1  # Windows PowerShell
```

The GitHub Actions workflow will automatically:
1. ✅ Build Android APK + App Bundle
2. ✅ Build iOS IPA (on macOS runner)
3. ✅ Create GitHub Release
4. ✅ Attach all files to the release

### Signed Releases (Production)

For signed production builds, set up repository secrets (see `.github/CICD_GUIDE.md`), then:

```bash
# Create signed release
git tag v1.0.0-signed
git push origin v1.0.0-signed
```

**Documentation**:
- 📖 [CI/CD Guide](.github/CICD_GUIDE.md) - Complete setup instructions
- 🔑 Code signing configuration
- 📦 Release automation scripts

**Build Status**: Check [Actions](../../actions) tab for build progress.

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── app.dart                  # Root MaterialApp widget
├── core/
│   ├── config/               # Hive configuration
│   ├── constants/            # App constants, colors
│   ├── errors/               # Exception handling
│   ├── network/              # Dio client, API client
│   ├── router/               # GoRouter configuration
│   └── theme/                # Platform-adaptive themes
├── features/
│   ├── auth/                 # Login & authentication
│   ├── server/               # Multi-server management
│   ├── links/                # Link CRUD operations
│   ├── analytics/            # Analytics dashboard
│   ├── realtime/             # Real-time event monitoring
│   └── settings/             # App settings
├── l10n/                     # Localizations
└── shared/
    └── widgets/              # Shared UI components
```

## Architecture

- **Clean Architecture** with feature-based organization
- **Riverpod** for state management
- **GoRouter** for declarative routing
- **Dio** for HTTP networking
- **Hive** for local persistence
- **Freezed** for immutable models

## Platform Optimizations

### Android
- Material Design 3 compliance
- Dynamic theming (Material You)
- Predictive back gestures
- Share intent handling
- Deep linking support

### iOS
- Cupertino widgets
- iOS navigation patterns
- Haptic feedback
- Share Sheet integration
- Universal Links support

## Configuration

### App Constants

Edit `lib/core/constants/app_constants.dart` to modify:
- API endpoints
- Timeout durations
- Validation rules
- Default values

### Theme Colors

Edit `lib/core/constants/app_colors.dart` to customize the color scheme.

## API Endpoints

The app uses the following Sink API endpoints:

| Endpoint | Description |
|----------|-------------|
| `/api/verify` | Token validation |
| `/api/link/list` | List links (paginated) |
| `/api/link/search` | Search links |
| `/api/link/create` | Create link |
| `/api/link/edit` | Edit link |
| `/api/link/delete` | Delete link |
| `/api/link/ai` | AI slug suggestion |
| `/api/stats/counters` | Get counters |
| `/api/stats/views` | Get views data |
| `/api/stats/metrics` | Get metrics |
| `/api/logs` | Real-time logs |

## Localization

Supported languages:
- English (en-US)
- Simplified Chinese (zh-CN)
- Traditional Chinese (zh-TW)
- German (de-DE)
- French (fr-FR)
- Thai (th-TH)
- Vietnamese (vi-VN)

Localizations are in `lib/l10n/app_localizations.dart`.

## Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

MIT License - see the Sink main repository for details.
