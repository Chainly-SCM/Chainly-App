#!/bin/bash

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  Chainly - Quick Build & Test${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

cd "$PROJECT_ROOT"

# Option to clean
if [ "$1" = "--clean" ] || [ "$1" = "-c" ]; then
    echo -e "${YELLOW}Cleaning previous builds...${NC}"
    flutter clean
    flutter pub get
fi

# Step 1: Get dependencies
echo -e "${YELLOW}Getting dependencies...${NC}"
flutter pub get
if [ $? -ne 0 ]; then
    echo -e "${RED}✗ pub get failed${NC}"
    exit 1
fi

# Step 2: Quick analysis
echo -e "${YELLOW}Running quick analysis...${NC}"
flutter analyze --no-pub 2>&1 | grep -E "(error|Error)" || echo -e "${GREEN}✓ No blocking errors${NC}"

# Step 3: Run tests (if any)
if [ -d "test" ] && [ "$(find test -name '*.dart' -type f)" ]; then
    echo -e "${YELLOW}Running unit tests...${NC}"
    flutter test 2>&1 | tail -5
fi

# Step 4: Build and run debug (if device connected)
echo ""
echo -e "${YELLOW}Checking for connected devices...${NC}"
DEVICE_COUNT=$(flutter devices 2>/dev/null | grep -c "emulator\|device")

if [ "$DEVICE_COUNT" -gt 0 ]; then
    echo -e "${GREEN}✓ Device found${NC}"
    echo -e "${YELLOW}Running debug build (this may take a few minutes)...${NC}"
    flutter run -t lib/main.dart
else
    echo -e "${YELLOW}⚠ No connected device. Just building...${NC}"
    flutter build apk --debug -t lib/main.dart
    echo -e "${GREEN}✓ Debug APK built${NC}"
fi
