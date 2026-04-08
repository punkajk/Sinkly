# Quick Reference - GitHub Actions CI/CD

## 🚀 Creating a Release

### Method 1: Command Line (Easiest)

```bash
# Linux/macOS
./scripts/release.sh

# Windows PowerShell
.\scripts\release.ps1
```

The script will:
- Prompt for version number
- Ask if you want signed or unsigned build
- Update `pubspec.yaml`
- Create and push tag
- Trigger GitHub Actions workflow

### Method 2: Manual Git Tags

```bash
# Unsigned release (for testing)
git tag v1.0.0
git push origin v1.0.0

# Signed release (for production - requires secrets setup)
git tag v1.0.0-signed
git push origin v1.0.0-signed
```

### Method 3: GitHub Web UI

1. Go to: Releases → Draft a new release
2. Click "Choose a tag" → Type `v1.0.0` → Create new tag
3. Fill in release notes
4. Click "Publish release"

## 📦 What Gets Built

### Unsigned Release (`v*.*.*`)
- ✅ `app-release.apk` - Android APK (debug signed)
- ✅ `app-release.aab` - Android App Bundle
- ✅ `sink-unsigned.ipa` - iOS IPA (no code signing)

### Signed Release (`v*.*.*-signed`)
- ✅ `app-release.apk` - Android APK (release signed)
- ✅ `app-release.aab` - Android App Bundle (signed)
- ✅ `sink-signed.ipa` - iOS IPA (code signed)

## ⏱️ Build Times

- Android: ~5-8 minutes
- iOS: ~10-15 minutes
- Total: ~15-20 minutes

## 📊 Monitoring Builds

**GitHub Actions**: `https://github.com/YOUR_USERNAME/SinkApp/actions`

**Email**: You'll receive notifications on build success/failure

## 📥 Getting Built Files

### From GitHub Release Page
1. Go to: `https://github.com/YOUR_USERNAME/SinkApp/releases`
2. Click on the version
3. Download from "Assets" section

### Using GitHub CLI
```bash
gh release download v1.0.0
```

## 🔑 Setting Up Signed Builds (One-time)

### Android Signing

1. **Create keystore**:
   ```bash
   keytool -genkey -v -keystore sink-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias sink
   ```

2. **Encode to base64**:
   ```bash
   # Linux/macOS
   cat sink-release.jks | base64 | tr -d '\n' > keystore-base64.txt
   
   # Windows
   [Convert]::ToBase64String([IO.File]::ReadAllBytes("sink-release.jks")) | Out-File keystore-base64.txt
   ```

3. **Add GitHub Secrets**:
   - Go to: Settings → Secrets and variables → Actions
   - Add:
     - `ANDROID_KEYSTORE_BASE64` (content of keystore-base64.txt)
     - `ANDROID_KEYSTORE_PASSWORD` (your password)
     - `ANDROID_KEY_PASSWORD` (your key password)
     - `ANDROID_KEY_ALIAS` (e.g., "sink")

### iOS Signing (macOS required)

1. **Export certificate** from Keychain as .p12
2. **Encode certificate**:
   ```bash
   cat Certificate.p12 | base64 | tr -d '\n' > cert-base64.txt
   ```
3. **Encode provisioning profile**:
   ```bash
   cat YourApp.mobileprovision | base64 | tr -d '\n' > profile-base64.txt
   ```
4. **Add GitHub Secrets**:
   - `IOS_CERTIFICATE_BASE64`
   - `IOS_CERTIFICATE_PASSWORD`
   - `IOS_PROVISION_PROFILE_BASE64`

## 🐛 Troubleshooting

### Build Fails
- Check workflow logs in Actions tab
- Common issues:
  - Dependencies outdated → Run `flutter pub upgrade`
  - Gradle errors → Check `android/app/build.gradle.kts`
  - iOS pods errors → Update `ios/Podfile.lock`

### Tag Not Triggering
- Ensure tag format: `v1.0.0` or `v1.0.0-signed`
- Check tag was pushed: `git push origin v1.0.0`

### Secrets Not Working
- Verify secrets are set in repository settings
- Check secret names match workflow exactly
- For base64: Ensure no line breaks or extra characters

## 💡 Tips

- **Test First**: Use unsigned builds for testing before creating signed releases
- **Version Format**: Always use semantic versioning (MAJOR.MINOR.PATCH)
- **Changelog**: Update release notes after workflow completes
- **Storage**: Old releases can be deleted to save GitHub storage

## 📚 Full Documentation

- [Complete CI/CD Guide](.github/CICD_GUIDE.md)
- [Build Instructions](BUILD_INSTRUCTIONS.md)
- [Main README](README.md)

## 🔗 Useful Commands

```bash
# List all tags
git tag

# Delete local tag
git tag -d v1.0.0

# Delete remote tag
git push origin --delete v1.0.0

# View workflow status
gh run list

# Download latest release
gh release download --pattern "*.apk"
```

---

**Need help?** Check the full [CI/CD Guide](.github/CICD_GUIDE.md) or open an issue.
