# 🔐 GitHub Secrets Setup Guide

Complete guide to setting up code signing for automated builds.

---

## 📱 Android Code Signing

### Step 1: Generate Android Keystore

**Option A: Using PowerShell (Windows)**
```powershell
# Navigate to a safe location for your keystore
cd ~\Documents

# Create the keystore
keytool -genkey -v -keystore sink-app-release.jks `
  -keyalg RSA `
  -keysize 2048 `
  -validity 10000 `
  -alias sink-app

# You'll be prompted for:
# - Keystore password: (choose a strong password, SAVE IT!)
# - Re-enter password
# - First and last name: Your name or company
# - Organizational unit: (e.g., "Development")
# - Organization: Your company/personal name
# - City/Locality: Your city
# - State/Province: Your state
# - Country code: Two-letter code (e.g., "US")
# - Key password: (can be same as keystore password, SAVE IT!)
```

**Option B: Using Command Line (macOS/Linux)**
```bash
# Create the keystore
keytool -genkey -v -keystore ~/sink-app-release.jks \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000 \
  -alias sink-app
```

**Important:** 
- ⚠️ **SAVE YOUR PASSWORDS!** You can't recover them if lost
- 🔒 Keep the `.jks` file safe - it's your app's identity
- 📝 Note down: keystore password, key password, and alias

### Step 2: Convert Keystore to Base64

**Windows PowerShell:**
```powershell
# Navigate to where your keystore is
cd ~\Documents

# Convert to base64 and copy to clipboard
$base64 = [Convert]::ToBase64String([IO.File]::ReadAllBytes('sink-app-release.jks'))
$base64 | Set-Clipboard

Write-Host "✅ Base64 keystore copied to clipboard!" -ForegroundColor Green
Write-Host "Paste it as ANDROID_KEYSTORE_BASE64 secret in GitHub" -ForegroundColor Yellow
```

**macOS/Linux:**
```bash
# Convert to base64
cat ~/sink-app-release.jks | base64 | tr -d '\n' > keystore-base64.txt

echo "✅ Base64 saved to keystore-base64.txt"
echo "Copy its contents and paste as ANDROID_KEYSTORE_BASE64 secret in GitHub"
```

### Step 3: Add Android Secrets to GitHub

1. **Go to your repository:**
   - Visit: https://github.com/rinme/SinkApp
   - Click **Settings** tab (top right)

2. **Navigate to Secrets:**
   - Left sidebar → **Secrets and variables** → **Actions**
   - Click **New repository secret** button

3. **Add these 4 secrets one by one:**

   | Secret Name | Where to Get Value | Example |
   |-------------|-------------------|---------|
   | `ANDROID_KEYSTORE_BASE64` | From Step 2 (base64 output) | `MIIKEgIBAzCCCc4GCSqGSIb3DQ...` |
   | `ANDROID_KEYSTORE_PASSWORD` | Password you entered for keystore | `MySecurePassword123!` |
   | `ANDROID_KEY_PASSWORD` | Password you entered for key | `MySecurePassword123!` |
   | `ANDROID_KEY_ALIAS` | Alias you used (default: sink-app) | `sink-app` |

4. **Click "Add secret"** for each one

### Step 4: Verify Android Setup

Create a signed test release:
```bash
git tag v1.0.0-signed
git push origin v1.0.0-signed
```

Check build at: https://github.com/rinme/SinkApp/actions

---

## 🍎 iOS Code Signing

**⚠️ Prerequisites:**
- Apple Developer Account ($99/year)
- macOS computer with Xcode installed
- App registered in App Store Connect

### Overview

iOS requires two files:
1. **Certificate (.p12)** - Your developer identity
2. **Provisioning Profile (.mobileprovision)** - Permission to run on devices

### Step 1: Create App ID (Apple Developer Portal)

1. Go to: https://developer.apple.com/account
2. **Certificates, IDs & Profiles** → **Identifiers**
3. Click **+** to add new identifier
4. Select **App IDs** → Continue
5. Fill in:
   - Description: `Sink App`
   - Bundle ID: `me.rinme.sink_app` (must match your app)
   - Capabilities: Select what your app needs
6. Click **Continue** → **Register**

### Step 2: Create Distribution Certificate

1. **On macOS**, open **Keychain Access**
2. Menu: **Keychain Access → Certificate Assistant → Request a Certificate from a Certificate Authority**
3. Fill in:
   - User Email: Your email
   - Common Name: Your name
   - Request: **Saved to disk**
4. Save as `CertificateSigningRequest.certSigningRequest`

5. **Back to Apple Developer Portal:**
   - Go to **Certificates** section
   - Click **+** to add certificate
   - Select **Apple Distribution** → Continue
   - Upload the `.certSigningRequest` file
   - Download the certificate (.cer file)

6. **On macOS**, double-click the `.cer` file to install it in Keychain

### Step 3: Export Certificate as .p12

1. Open **Keychain Access** on macOS
2. Select **login** keychain (left sidebar)
3. Select **My Certificates** category
4. Find your **Apple Distribution** certificate
5. Right-click → **Export "Apple Distribution: [Your Name]"**
6. Save as: `Certificates.p12`
7. **Set a password** (SAVE THIS PASSWORD!)
8. Enter your Mac password to export

### Step 4: Create Provisioning Profile

1. **Apple Developer Portal** → **Profiles**
2. Click **+** to create new profile
3. Select **App Store** (for distribution) → Continue
4. Select your App ID (`me.rinme.sink_app`) → Continue
5. Select your Distribution certificate → Continue
6. Name it: `Sink App Distribution` → Generate
7. Download the `.mobileprovision` file

### Step 5: Convert iOS Files to Base64

**On macOS:**
```bash
# Convert certificate to base64
cat ~/Downloads/Certificates.p12 | base64 | tr -d '\n' > certificate-base64.txt

# Convert provisioning profile to base64
cat ~/Downloads/Sink_App_Distribution.mobileprovision | base64 | tr -d '\n' > profile-base64.txt

echo "✅ Files saved! Check certificate-base64.txt and profile-base64.txt"
```

### Step 6: Add iOS Secrets to GitHub

Add these 3 secrets at: https://github.com/rinme/SinkApp/settings/secrets/actions

| Secret Name | Value | Where to Get |
|-------------|-------|--------------|
| `IOS_CERTIFICATE_BASE64` | Content of `certificate-base64.txt` | From Step 5 |
| `IOS_CERTIFICATE_PASSWORD` | Your .p12 password | Password from Step 3 |
| `IOS_PROVISION_PROFILE_BASE64` | Content of `profile-base64.txt` | From Step 5 |

### Step 7: Verify iOS Setup

Create a signed test release:
```bash
git tag v1.0.0-signed
git push origin v1.0.0-signed
```

Check build at: https://github.com/rinme/SinkApp/actions

---

## 🚀 Quick Start (Minimal Setup)

### Just Want to Test? Use Unsigned Builds!

**No certificates needed for testing:**

```bash
# Create unsigned build (works without secrets!)
git tag v1.0.0
git push origin v1.0.0
```

This triggers `.github/workflows/release-build.yml` which builds:
- ✅ Android APK (debug-signed, works on all devices)
- ✅ iOS IPA (unsigned, works on simulators only)

**For Production/App Store:**
- Android: Need signed APK/AAB (follow Android steps above)
- iOS: Need signed IPA (follow iOS steps above)

---

## 🔍 Verifying Your Secrets

After adding all secrets, verify them:

1. Go to: https://github.com/rinme/SinkApp/settings/secrets/actions
2. You should see:

   **For Android signed builds:**
   - ✅ ANDROID_KEYSTORE_BASE64
   - ✅ ANDROID_KEYSTORE_PASSWORD
   - ✅ ANDROID_KEY_PASSWORD
   - ✅ ANDROID_KEY_ALIAS

   **For iOS signed builds (optional):**
   - ✅ IOS_CERTIFICATE_BASE64
   - ✅ IOS_CERTIFICATE_PASSWORD
   - ✅ IOS_PROVISION_PROFILE_BASE64

3. **Note:** You can't view secret values after adding them (security feature)

---

## 📋 Summary Checklist

### Android (Required for Play Store)
- [ ] Generate keystore with `keytool`
- [ ] Convert keystore to base64
- [ ] Add 4 Android secrets to GitHub
- [ ] Test with `v1.0.0-signed` tag

### iOS (Required for App Store)
- [ ] Have Apple Developer Account
- [ ] Create App ID
- [ ] Create Distribution Certificate
- [ ] Export certificate as .p12
- [ ] Create Provisioning Profile
- [ ] Convert both to base64
- [ ] Add 3 iOS secrets to GitHub
- [ ] Test with `v1.0.0-signed` tag

### Testing Only (No App Store)
- [ ] Just push a `v1.0.0` tag
- [ ] No secrets needed!
- [ ] Get debug APK + unsigned IPA

---

## 🆘 Need Help?

**Common Issues:**

1. **Keystore password forgotten**
   - ❌ Can't recover it
   - ✅ Create a new keystore (can't update existing app)

2. **Base64 conversion not working**
   - Make sure no line breaks in the base64 string
   - Use `tr -d '\n'` to remove newlines

3. **iOS certificate errors**
   - Verify certificate is "Apple Distribution" not "Development"
   - Check provisioning profile matches your App ID

4. **Build still fails with secrets added**
   - Check `.github/workflows/release-build-signed.yml` is present
   - Verify tag format is `v*.*.*-signed` (e.g., `v1.0.0-signed`)
   - Check GitHub Actions logs for specific errors

**Get detailed help:**
- Full CI/CD guide: `.github/CICD_GUIDE.md`
- Build instructions: `BUILD_INSTRUCTIONS.md`
- Release guide: `RELEASE_GUIDE.md`

---

## 🎯 What Workflow to Use?

| Tag Format | Workflow | Requires Secrets? | Output |
|------------|----------|-------------------|--------|
| `v1.0.0` | `release-build.yml` | ❌ No | Debug APK + Unsigned IPA |
| `v1.0.0-signed` | `release-build-signed.yml` | ✅ Yes | Signed APK/AAB + Signed IPA |

**Recommendation:**
1. Start with `v1.0.0` tags (no secrets) for testing
2. Add Android secrets when ready for Play Store
3. Add iOS secrets when ready for App Store

---

**Ready to build? Create your first tag:**
```bash
git tag v1.0.0
git push origin v1.0.0
```

Then watch the build at: https://github.com/rinme/SinkApp/actions 🚀
