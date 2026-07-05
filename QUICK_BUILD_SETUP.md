# Chainly Build Automation Setup - Complete Guide

## 🚀 Quick Start (Right Now)

### **Fastest Way to Build Release APK**
```bash
cd /Users/salmaelmaghawry/development/Projects/Graduation/Chainly-App
./scripts/build_release_apk.sh
```
**Takes: 3-5 minutes**

### **Build AAB for Play Store**
```bash
./scripts/build_release_aab.sh
```
**Takes: 4-6 minutes**

---

## 📋 What You Now Have

### 1. **Three Build Scripts**
| Script | Purpose | Speed | Output |
|--------|---------|-------|--------|
| `build_release_apk.sh` | Production APK for testers | 3-5 min | `app-release-*.apk` |
| `build_release_aab.sh` | AAB for Play Store | 4-6 min | `app-release.aab` |
| `quick_build.sh` | Debug build during dev | 1-2 min | Runs on device |

### 2. **Shell Aliases (Optional)**
Add to `~/.zshrc` or `~/.bash_profile`:
```bash
source /Users/salmaelmaghawry/development/Projects/Graduation/Chainly-App/scripts/chainly_aliases.sh
```

Then use shortcuts:
```bash
chainly-build-apk    # Build release APK
chainly-build-aab    # Build release AAB
chainly-build-quick  # Quick debug build
chainly-analyze      # Check code
chainly-format       # Format code
```

### 3. **GitHub Actions CI/CD**
Automatic builds on every push to `main` or `Final_refactor` branches.

**See:** `.github/workflows/build.yml`

---

## 💡 Recommended Workflow

### **Daily Development**
```bash
# Make changes
vim lib/Feature/Manager/Detection/...

# Quick test
./scripts/quick_build.sh

# OR use alias (if installed)
chainly-build-quick
```

### **Before Sending to Testers**
```bash
# Build release APK
./scripts/build_release_apk.sh

# Output shows installation command:
# adb install -r build/app/outputs/flutter-apk/app-release-arm64-v8a.apk
```

### **Before Play Store Upload**
```bash
# Build AAB
./scripts/build_release_aab.sh

# Upload to Play Console dashboard
```

---

## 🔧 Installation of Shell Aliases (Recommended)

### Step 1: Open your shell config file
```bash
# For zsh (default on macOS):
nano ~/.zshrc

# For bash:
nano ~/.bash_profile
```

### Step 2: Add this line at the end
```bash
source /Users/salmaelmaghawry/development/Projects/Graduation/Chainly-App/scripts/chainly_aliases.sh
```

### Step 3: Apply changes
```bash
source ~/.zshrc  # or ~/.bash_profile
```

### Step 4: Verify it works
```bash
chainly-help
```

---

## 📊 Performance Comparison

### Without Automation
```
1. flutter clean                  2 min
2. flutter pub get                2 min
3. flutter analyze                2 min
4. flutter build apk --release    3 min
─────────────────────────────────────
Total: ~9 minutes (manual typing, waiting)
```

### With Automation (using script)
```
1. Run: ./scripts/build_release_apk.sh
   (script handles all steps)
─────────────────────────────────────
Total: ~5 minutes (just one command)
Saved: 4 minutes per build
```

### With Aliases (fastest)
```
1. Run: chainly-build-apk
   (just type & done)
─────────────────────────────────────
Total: ~5 minutes + 2 seconds to type
Saved: 4+ minutes per build
```

### With GitHub Actions (automated)
```
1. Make changes
2. git push
3. GitHub builds automatically in background
───────────────────────────────────────
Total: 0 minutes of your time (fully automated!)
Built APK ready in ~6 minutes
```

---

## 🎯 Choose Your Setup Level

### **Level 1: Minimal** (Basic)
Just use the scripts:
```bash
./scripts/build_release_apk.sh
```
✓ Works immediately
✓ Takes 3-5 minutes

### **Level 2: Convenient** (Recommended)
Install shell aliases:
```bash
# One-time setup (5 minutes)
1. Add line to ~/.zshrc
2. source ~/.zshrc

# Then use:
chainly-build-apk    # 5 minutes total
chainly-build-aab    # 6 minutes total
```
✓ Faster typing
✓ Easy to remember

### **Level 3: Fully Automated** (Best)
Set up GitHub Actions:
```bash
# Already set up in .github/workflows/build.yml
# Just push code and builds happen automatically!

git push origin Final_refactor
# → GitHub builds automatically
# → APK ready in 6 minutes
# → No local build time needed!
```
✓ Builds while you work
✓ Zero local build time
✓ APKs always available
✓ Great for CI/CD pipeline

---

## 🔍 Manual Commands (If Scripts Fail)

### Build Release APK
```bash
cd /Users/salmaelmaghawry/development/Projects/Graduation/Chainly-App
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

### Quick Analysis
```bash
flutter analyze
```

### Format Code
```bash
dart format lib/
```

---

## 📱 Installing Built APK

### After building with script, install using:
```bash
# Option 1: Use the shortcut (if aliases installed)
chainly-install-apk

# Option 2: Manual install
adb install -r build/app/outputs/flutter-apk/app-release-arm64-v8a.apk

# Option 3: Install all ABIs (if split)
for apk in build/app/outputs/flutter-apk/app-release-*.apk; do
    adb install -r "$apk"
done
```

---

## 🐛 Troubleshooting

### Script says "command not found"
```bash
# Make sure you're in the right directory
cd /Users/salmaelmaghawry/development/Projects/Graduation/Chainly-App

# Or use full path
bash scripts/build_release_apk.sh
```

### Aliases not working
```bash
# Check if added to ~/.zshrc
cat ~/.zshrc | grep chainly

# If not there, add it manually
echo 'source /Users/salmaelmaghawry/development/Projects/Graduation/Chainly-App/scripts/chainly_aliases.sh' >> ~/.zshrc
source ~/.zshrc
```

### Build fails
```bash
# Try clean build
flutter clean
flutter pub get

# Then retry script
./scripts/build_release_apk.sh --clean  # if script supports it
```

### No device found
```bash
# Check devices
flutter devices

# Start emulator or connect physical device
# Then retry build
```

---

## 📚 Useful Files

| File | Purpose |
|------|---------|
| `scripts/build_release_apk.sh` | Main APK build script |
| `scripts/build_release_aab.sh` | Main AAB build script |
| `scripts/quick_build.sh` | Fast debug build |
| `scripts/chainly_aliases.sh` | Shell shortcuts |
| `.github/workflows/build.yml` | Automated CI/CD |
| `BUILD_AUTOMATION.md` | Full documentation |

---

## 🎓 Next Steps

1. **Test a script right now:**
   ```bash
   cd /Users/salmaelmaghawry/development/Projects/Graduation/Chainly-App
   ./scripts/quick_build.sh
   ```

2. **Set up aliases (recommended):**
   ```bash
   echo 'source /Users/salmaelmaghawry/development/Projects/Graduation/Chainly-App/scripts/chainly_aliases.sh' >> ~/.zshrc
   source ~/.zshrc
   ```

3. **Try building release APK:**
   ```bash
   chainly-build-apk  # or ./scripts/build_release_apk.sh
   ```

4. **Monitor GitHub Actions (optional):**
   - Go to your repo GitHub page
   - Click "Actions" tab
   - See automated builds!

---

## ⏱️ Time Savings Summary

If you build **once per day**:
- **Without automation**: 9 min/day × 5 days = 45 min/week
- **With scripts**: 5 min/day × 5 days = 25 min/week
- **With aliases**: 5 min/day × 5 days = 25 min/week
- **With GitHub Actions**: 0 min/day = 0 min/week (automated!)

**Yearly savings: 26-45 hours! 🎉**

---

**Questions?** Check `BUILD_AUTOMATION.md` for detailed documentation.
