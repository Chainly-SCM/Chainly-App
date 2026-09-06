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
echo -e "${BLUE}  Chainly - Release AAB Build Script${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Step 1: Clean build
echo -e "${YELLOW}[1/5]${NC} Cleaning previous builds..."
cd "$PROJECT_ROOT"
flutter clean
if [ $? -ne 0 ]; then
    echo -e "${RED}✗ Flutter clean failed${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Clean successful${NC}"
echo ""

# Step 2: Get dependencies
echo -e "${YELLOW}[2/5]${NC} Getting dependencies..."
flutter pub get
if [ $? -ne 0 ]; then
    echo -e "${RED}✗ pub get failed${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Dependencies updated${NC}"
echo ""

# Step 3: Run analyzer
echo -e "${YELLOW}[3/5]${NC} Running analysis..."
flutter analyze --no-pub
if [ $? -ne 0 ]; then
    echo -e "${RED}⚠ Analysis found issues (non-blocking)${NC}"
fi
echo -e "${GREEN}✓ Analysis complete${NC}"
echo ""

# Step 4: Build AAB
echo -e "${YELLOW}[4/5]${NC} Building release AAB..."
echo "Building for production flavor..."
flutter build appbundle --release -t lib/main_production.dart
if [ $? -ne 0 ]; then
    echo -e "${RED}✗ AAB build failed${NC}"
    exit 1
fi
echo -e "${GREEN}✓ AAB build successful${NC}"
echo ""

# Step 5: Display output info
echo -e "${YELLOW}[5/5]${NC} Build complete!"
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}✓ Release AAB Built Successfully!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

AAB_PATH="$PROJECT_ROOT/build/app/outputs/bundle/release/app-release.aab"

if [ -f "$AAB_PATH" ]; then
    echo -e "${BLUE}Output:${NC}"
    ls -lh "$AAB_PATH"
    echo ""
    echo -e "${BLUE}Ready to upload to Google Play Console${NC}"
else
    echo -e "${RED}✗ AAB not found at expected location${NC}"
fi

echo ""
echo -e "${BLUE}========================================${NC}"
