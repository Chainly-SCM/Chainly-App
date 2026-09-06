#!/bin/bash

# Chainly Build Shortcuts
# Add to your ~/.zshrc or ~/.bash_profile to use globally

# Get the project root
CHAINLY_PROJECT_ROOT="/Users/salmaelmaghawry/development/Projects/Graduation/Chainly-App"

# Aliases for build commands
alias chainly-build-apk='bash ${CHAINLY_PROJECT_ROOT}/scripts/build_release_apk.sh'
alias chainly-build-aab='bash ${CHAINLY_PROJECT_ROOT}/scripts/build_release_aab.sh'
alias chainly-build-quick='bash ${CHAINLY_PROJECT_ROOT}/scripts/quick_build.sh'
alias chainly-clean='cd ${CHAINLY_PROJECT_ROOT} && flutter clean && flutter pub get'
alias chainly-analyze='cd ${CHAINLY_PROJECT_ROOT} && flutter analyze'
alias chainly-format='cd ${CHAINLY_PROJECT_ROOT} && dart format lib/'
alias chainly-format-check='cd ${CHAINLY_PROJECT_ROOT} && dart format --line-length 100 --set-exit-if-changed lib/'
alias chainly-cd='cd ${CHAINLY_PROJECT_ROOT}'

# Functions for common tasks
chainly-test() {
    cd ${CHAINLY_PROJECT_ROOT}
    flutter test
}

chainly-run-dev() {
    cd ${CHAINLY_PROJECT_ROOT}
    flutter run -t lib/main.dart
}

chainly-run-prod() {
    cd ${CHAINLY_PROJECT_ROOT}
    flutter run -t lib/main_production.dart --release
}

chainly-install-apk() {
    APK_PATH="${CHAINLY_PROJECT_ROOT}/build/app/outputs/flutter-apk/app-release.apk"
    if [ -f "$APK_PATH" ]; then
        adb install -r "$APK_PATH"
    else
        echo "APK not found. Run 'chainly-build-apk' first"
    fi
}

chainly-devices() {
    flutter devices
}

chainly-doctor() {
    flutter doctor
}

# Help function
chainly-help() {
    echo ""
    echo "Chainly Build Shortcuts:"
    echo ""
    echo "  Build Commands:"
    echo "    chainly-build-apk        Build release APK (split per ABI)"
    echo "    chainly-build-aab        Build release AAB (for Play Store)"
    echo "    chainly-build-quick      Quick debug build"
    echo "    chainly-clean            Clean and get dependencies"
    echo ""
    echo "  Development:"
    echo "    chainly-run-dev          Run debug app"
    echo "    chainly-run-prod         Run production app"
    echo "    chainly-test             Run tests"
    echo ""
    echo "  Tools:"
    echo "    chainly-analyze          Run code analysis"
    echo "    chainly-format           Format all Dart code"
    echo "    chainly-format-check     Check formatting without changes"
    echo "    chainly-install-apk      Install built APK on device"
    echo "    chainly-devices          List connected devices"
    echo "    chainly-doctor           Check Flutter setup"
    echo "    chainly-cd               Navigate to project directory"
    echo ""
}
