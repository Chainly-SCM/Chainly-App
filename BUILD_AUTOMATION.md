# Build Automation Guide

## Quick Start - Build Commands

### 1. **Release APK for Testing** (Fastest)
```bash
./scripts/build_release_apk.sh
```
- Builds a production APK (split per ABI for smaller size)
- Takes ~3-5 minutes
- Output: `build/app/outputs/flutter-apk/`
- Ready to distribute to testers via `adb install -r <apk>`

### 2. **Release AAB for Play Store** (Play Console Upload)
```bash
./scripts/build_release_aab.sh
```
- Builds Android App Bundle for Google Play
- Takes ~4-6 minutes
- Output: `build/app/outputs/bundle/release/app-release.aab`
- Upload directly to Google Play Console

### 3. **Quick Debug Build** (Development)
```bash
./scripts/quick_build.sh
```
- Fast debug build with analysis
- Runs on connected device automatically
- Takes ~1-2 minutes
- Best for rapid iteration

### 4. **Clean Build** (When dependencies change)
```bash
./scripts/quick_build.sh --clean
```
- Full clean before build
- Useful if you change pubspec.yaml or have strange build errors

---

## What These Scripts Do

### `build_release_apk.sh`
1. ✓ Clean previous builds
2. ✓ Get latest dependencies
3. ✓ Run static analysis (warns only)
4. ✓ Build release APK (split by ABI)
5. ✓ Show output path and install command

**Use when:** Sending APK to testers

---

### `build_release_aab.sh`
1. ✓ Clean previous builds
2. ✓ Get latest dependencies
3. ✓ Run static analysis (warns only)
4. ✓ Build release AAB
5. ✓ Show upload-ready output

**Use when:** Uploading to Google Play Console

---

### `quick_build.sh`
1. ✓ Get dependencies (skip if unchanged)
2. ✓ Quick analysis
3. ✓ Optional unit tests
4. ✓ Auto-run on device or build APK

**Use when:** Testing during development

---

## Manual Commands (If scripts don't work)

### Build Release APK
```bash
flutter clean
flutter pub get
flutter build apk --release -t lib/main_production.dart --split-per-abi
```

### Build Release AAB
```bash
flutter clean
flutter pub get
flutter build appbundle --release -t lib/main_production.dart
```

### Just Analyze
```bash
flutter analyze
```

### Just Format
```bash
dart format lib/
```

---

## Installation Methods

### Install APK on Device/Emulator
```bash
# Replace with actual APK path
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

### Install Multiple ABI APKs
```bash
# If you built with --split-per-abi, install all
for apk in build/app/outputs/flutter-apk/app-release-*.apk; do
    adb install -r "$apk"
done
```

### Check Connected Devices
```bash
flutter devices
adb devices
```

---

## Environment Setup (One-time)

### Prerequisites
```bash
# Check Flutter installation
flutter doctor

# Install Java (if needed)
brew install openjdk@11

# Install Android Build Tools (if needed)
brew install android-sdk
```

### Configure Signing (Optional but Recommended)
Create `android/key.properties`:
```properties
storePassword=YOUR_KEYSTORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=upload
storeFile=PATH_TO_KEYSTORE_FILE
```

---

## Tips for Faster Builds

### 1. Use `--split-per-abi` for APK
Reduces APK size from ~150MB to ~50-70MB per architecture
```bash
flutter build apk --release --split-per-abi
```

### 2. Skip Analysis if You're Sure
```bash
flutter build apk --release -t lib/main_production.dart --no-analyze
```

### 3. Build Only Needed ABIs
```bash
# Only arm64-v8a (most modern devices)
flutter build apk --release --target-platform android-arm64
```

### 4. Keep Emulator Running Between Builds
Don't restart emulator between builds - saves 1-2 minutes

### 5. Use SSD for Project
Move project to SSD if on HDD - dramatically faster builds

---

## Troubleshooting

### Build Fails on `pub get`
```bash
rm pubspec.lock
flutter pub get
```

### Gradle Issues
```bash
cd android
./gradlew clean
cd ..
flutter pub get
```

### APK Installation Fails
```bash
# Uninstall old version first
adb uninstall <your.app.id>
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

### Build Too Slow
- Close Android Studio (frees RAM)
- Stop other processes
- Ensure SSD has >5GB free space

---

## CI/CD Integration (GitHub Actions)

To automate builds on every push, create `.github/workflows/build.yml`:
```yaml
name: Build Release APK
on:
  push:
    branches: [main, Final_refactor]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter build apk --release -t lib/main_production.dart
      - uses: actions/upload-artifact@v3
        with:
          name: release-apk
          path: build/app/outputs/flutter-apk/
```

This will automatically build and save APKs on every push!

---

## Next Steps

1. **Test the scripts:**
   ```bash
   ./scripts/quick_build.sh
   ```

2. **Build your first release:**
   ```bash
   ./scripts/build_release_apk.sh
   ```

3. **Set up GitHub Actions for automated builds** (optional but recommended)

4. **Share APK with testers** using the output from the script

---

Need Help?
- Run `flutter doctor` to check your environment
- Check `build/` directory for detailed error logs
- Use `--verbose` flag: `flutter build apk --release --verbose`
