# GitHub Actions CI/CD Setup Guide

This document explains how to use the GitHub Actions workflows to automatically build and release Android APK and iOS IPA files when you create a new version tag.

## 🚀 Quick Start

### Create a Release (Unsigned)

```bash
# Create and push a version tag
git tag v1.0.0
git push origin v1.0.0
```

The workflow will automatically:
1. ✅ Build Android APK
2. ✅ Build Android App Bundle (AAB)
3. ✅ Build iOS IPA (unsigned)
4. ✅ Create a GitHub Release
5. ✅ Attach all build files to the release

### Create a Release (Signed)

```bash
# First, set up signing secrets (see below)
# Then create and push a signed tag
git tag v1.0.0-signed
git push origin v1.0.0-signed
```

## 📋 Available Workflows

### 1. `release-build.yml` - Unsigned Builds

**Triggers on**: Tags matching `v*.*.*` (e.g., `v1.0.0`, `v2.1.3`)

**Builds**:
- ✅ Android APK (unsigned, debug signed)
- ✅ Android App Bundle (unsigned)
- ✅ iOS IPA (unsigned, no code signing)

**Use for**: Development, testing, internal distribution

### 2. `release-build-signed.yml` - Signed Builds

**Triggers on**: Tags matching `v*.*.*-signed` (e.g., `v1.0.0-signed`, `v2.1.3-signed`)

**Builds**:
- ✅ Android APK (signed with release key)
- ✅ Android App Bundle (signed, ready for Google Play)
- ✅ iOS IPA (signed, ready for App Store)

**Use for**: Production releases, app store distribution

## 🔑 Setting Up Code Signing (For Signed Builds)

### Android Signing

1. **Create a keystore** (if you don't have one):
   ```bash
   keytool -genkey -v -keystore sink-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias sink
   ```

2. **Encode keystore to base64**:
   ```bash
   # Linux/macOS
   cat sink-release.jks | base64 | tr -d '\n' > keystore-base64.txt
   
   # Windows PowerShell
   [Convert]::ToBase64String([IO.File]::ReadAllBytes("sink-release.jks")) | Out-File keystore-base64.txt
   ```

3. **Add secrets to GitHub**:
   - Go to: Repository → Settings → Secrets and variables → Actions
   - Click "New repository secret"
   - Add these secrets:
     - `ANDROID_KEYSTORE_BASE64`: Content of `keystore-base64.txt`
     - `ANDROID_KEYSTORE_PASSWORD`: Your keystore password
     - `ANDROID_KEY_PASSWORD`: Your key password
     - `ANDROID_KEY_ALIAS`: Your key alias (e.g., "sink")

### iOS Signing

#### Prerequisites
- Apple Developer Account
- Certificate (.p12 file)
- Provisioning Profile (.mobileprovision)

#### Steps

1. **Export your certificate**:
   - Open Keychain Access on macOS
   - Find your distribution certificate
   - Right-click → Export → Save as .p12
   - Set a password

2. **Encode certificate to base64**:
   ```bash
   cat Certificates.p12 | base64 | tr -d '\n' > certificate-base64.txt
   ```

3. **Encode provisioning profile to base64**:
   ```bash
   cat YourApp.mobileprovision | base64 | tr -d '\n' > profile-base64.txt
   ```

4. **Add secrets to GitHub**:
   - `IOS_CERTIFICATE_BASE64`: Content of `certificate-base64.txt`
   - `IOS_CERTIFICATE_PASSWORD`: Your .p12 password
   - `IOS_PROVISION_PROFILE_BASE64`: Content of `profile-base64.txt`

## 📦 Creating Releases

### Method 1: Git Tags (Recommended)

```bash
# Update version in pubspec.yaml first
# version: 1.0.0+1

# Commit version change
git add pubspec.yaml
git commit -m "chore: bump version to 1.0.0"
git push

# Create and push tag
git tag v1.0.0
git push origin v1.0.0

# Wait for GitHub Actions to build
# Check: https://github.com/YOUR_USERNAME/SinkApp/actions
```

### Method 2: GitHub Web Interface

1. Go to your repository on GitHub
2. Click "Releases" → "Create a new release"
3. Click "Choose a tag" → Type `v1.0.0` → "Create new tag"
4. Fill in release details
5. Click "Publish release"
6. The workflow will start automatically

### Method 3: Automated Script

Create a script `release.sh`:

```bash
#!/bin/bash

# Get version from user
read -p "Enter version (e.g., 1.0.0): " VERSION

# Update pubspec.yaml
sed -i "s/^version:.*/version: $VERSION+1/" pubspec.yaml

# Commit and tag
git add pubspec.yaml
git commit -m "chore: bump version to $VERSION"
git push

# Create tag
git tag "v$VERSION"
git push origin "v$VERSION"

echo "✅ Release v$VERSION created!"
echo "Check build status: https://github.com/YOUR_USERNAME/SinkApp/actions"
```

Make it executable:
```bash
chmod +x release.sh
./release.sh
```

## 📊 Monitoring Builds

### Check Build Status

1. **GitHub Actions tab**:
   - Go to: `https://github.com/YOUR_USERNAME/SinkApp/actions`
   - See all workflow runs
   - Click on a run to see details

2. **Email notifications**:
   - You'll receive emails on build success/failure
   - Configure in: Settings → Notifications

3. **Status badges** (add to README):
   ```markdown
   ![Build Status](https://github.com/YOUR_USERNAME/SinkApp/actions/workflows/release-build.yml/badge.svg)
   ```

### Typical Build Times

- Android APK: ~5-8 minutes
- iOS IPA: ~10-15 minutes
- Total workflow: ~15-20 minutes

## 📥 Downloading Builds

### From GitHub Release

1. Go to: `https://github.com/YOUR_USERNAME/SinkApp/releases`
2. Click on the latest release
3. Download files from "Assets" section:
   - `app-release.apk` - Android app
   - `app-release.aab` - For Google Play Store
   - `sink-unsigned.ipa` or `sink-signed.ipa` - iOS app

### Via GitHub CLI

```bash
# Install GitHub CLI
gh release download v1.0.0

# Download specific file
gh release download v1.0.0 -p "*.apk"
gh release download v1.0.0 -p "*.ipa"
```

### Via API

```bash
# Get latest release
curl -H "Accept: application/vnd.github+json" \
  https://api.github.com/repos/YOUR_USERNAME/SinkApp/releases/latest

# Download asset
curl -L -o app.apk "DOWNLOAD_URL_FROM_ABOVE"
```

## 🔧 Customizing Workflows

### Change Flutter Version

Edit `.github/workflows/release-build.yml`:

```yaml
- name: Setup Flutter
  uses: subosito/flutter-action@v2
  with:
    flutter-version: '3.30.0'  # Change version here
    channel: 'stable'
```

### Add Build Variants

Add to the Android build step:

```yaml
- name: Build APK (multiple flavors)
  run: |
    flutter build apk --release --flavor production
    flutter build apk --release --flavor staging
```

### Add Tests Before Build

Add before the build steps:

```yaml
- name: Run tests
  run: flutter test

- name: Run integration tests
  run: flutter test integration_test
```

### Enable Caching

Already enabled in workflows:

```yaml
- name: Setup Flutter
  uses: subosito/flutter-action@v2
  with:
    cache: true  # Caches Flutter SDK and pub cache
```

### Matrix Builds (Multiple Versions)

```yaml
strategy:
  matrix:
    flutter-version: ['3.27.0', '3.29.3']
steps:
  - uses: subosito/flutter-action@v2
    with:
      flutter-version: ${{ matrix.flutter-version }}
```

## 🐛 Troubleshooting

### Build Fails on Android

**Issue**: Gradle build errors
**Solution**: Check `android/app/build.gradle.kts` settings

**Issue**: Dependencies conflict
**Solution**: Run `flutter pub upgrade` and commit changes

### Build Fails on iOS

**Issue**: CocoaPods errors
**Solution**: Update `ios/Podfile.lock` and commit

**Issue**: Code signing errors
**Solution**: Verify secrets are correctly set in GitHub

### Workflow Not Triggering

**Issue**: Tag doesn't trigger workflow
**Solution**: Ensure tag format matches pattern (e.g., `v1.0.0`, not `1.0.0`)

**Issue**: Wrong workflow runs
**Solution**: Check tag suffix (`v1.0.0` vs `v1.0.0-signed`)

### Artifacts Not Attached

**Issue**: Files missing from release
**Solution**: Check workflow logs for upload errors

## 📱 Testing Release Builds

### Android

```bash
# Download from release
gh release download v1.0.0 -p "*.apk"

# Install on device
adb install app-release.apk

# Test
adb logcat | grep "SinkApp"
```

### iOS

```bash
# Download from release
gh release download v1.0.0 -p "*.ipa"

# For unsigned IPA, re-sign first
fastlane sigh resign sink-unsigned.ipa \
  --signing_identity "iPhone Distribution: Your Company"

# Install via Xcode or TestFlight
```

## 🚀 Publishing to App Stores

### Google Play Store

1. Download `app-release.aab` from release
2. Go to Google Play Console
3. Create new release
4. Upload AAB file
5. Fill in release notes
6. Submit for review

### Apple App Store

1. Build signed IPA via workflow (`v1.0.0-signed` tag)
2. Download `sink-signed.ipa`
3. Upload to App Store Connect:
   ```bash
   xcrun altool --upload-app -f sink-signed.ipa \
     -u YOUR_APPLE_ID -p YOUR_APP_PASSWORD
   ```
4. Or use Transporter app (macOS)
5. Submit for review in App Store Connect

## 📋 Best Practices

1. **Version Management**:
   - Use semantic versioning (MAJOR.MINOR.PATCH)
   - Update `pubspec.yaml` before creating tag
   - Use build numbers for internal tracking

2. **Testing**:
   - Test unsigned builds internally first
   - Create beta releases with TestFlight / Google Play Beta
   - Use signed releases for production only

3. **Security**:
   - Never commit keystores or certificates to git
   - Use GitHub secrets for all sensitive data
   - Rotate signing keys periodically

4. **Documentation**:
   - Keep release notes updated
   - Document breaking changes
   - Include installation instructions

5. **Automation**:
   - Use the automated script for releases
   - Set up Slack/Discord notifications for builds
   - Monitor build metrics over time

## 🔗 Useful Links

- [Flutter CI/CD Documentation](https://docs.flutter.dev/deployment/cd)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Android App Signing](https://developer.android.com/studio/publish/app-signing)
- [iOS Code Signing](https://developer.apple.com/support/code-signing/)
- [Fastlane for iOS](https://docs.fastlane.tools/)

## 💡 Tips

- Test workflows on a feature branch first using `workflow_dispatch` trigger
- Use draft releases for pre-release testing
- Enable branch protection for tags
- Archive old releases to save storage
- Use release channels (alpha, beta, production) with different tags

---

**Questions?** Check the workflow logs or open an issue in the repository.
