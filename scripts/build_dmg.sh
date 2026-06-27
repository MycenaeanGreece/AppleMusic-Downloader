#!/bin/bash
# Build AppleMusicDownloader.app and package as DMG
# Prerequisites:
#   - Xcode 16+ installed
#   - Full Xcode (not just Command Line Tools)
#   - macOS 14.0+

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PROJECT_FILE="$PROJECT_DIR/AppleMusicDownloader.xcodeproj"
SCHEME="AppleMusicDownloader"
CONFIG="Release"
BUILD_DIR="$PROJECT_DIR/build"
ARCHIVE_PATH="$BUILD_DIR/AppleMusicDownloader.xcarchive"
APP_PATH="$BUILD_DIR/$CONFIG/AppleMusicDownloader.app"
DMG_NAME="AppleMusicDownloader"
DMG_PATH="$BUILD_DIR/$DMG_NAME.dmg"
DMG_TEMP="$BUILD_DIR/dmg_temp"

echo "===== 0. Clean previous build ====="
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"

echo ""
echo "===== 1. Sync gamdl backend ====="
# Ensure gamdl Python package is inside PythonBackend for bundling
BACKEND_DIR="$PROJECT_DIR/Resources/PythonBackend"
rm -rf "$BACKEND_DIR/gamdl"
cp -R "$PROJECT_DIR/gamdl" "$BACKEND_DIR/gamdl"
echo "gamdl synced to $BACKEND_DIR/gamdl"

echo ""
echo "===== 2. Install Python dependencies ====="
pip3 install --target "$BACKEND_DIR/site-packages" --no-deps click colorama inquirerpy m3u8 mutagen pillow pywidevine pyyaml termcolor yt-dlp requests protobuf urllib3 certifi charset-normalizer idna wcwidth pfzy 2>&1 | tail -5
echo "Dependencies installed to $BACKEND_DIR/site-packages"

echo ""
echo "===== 3. Ensure Tools directory exists ====="
TOOLS_DIR="$PROJECT_DIR/Resources/Tools"
mkdir -p "$TOOLS_DIR"
echo "Tools dir: $TOOLS_DIR"

echo ""
echo "===== 4. Build Release archive ====="
xcodebuild archive \
    -project "$PROJECT_FILE" \
    -scheme "$SCHEME" \
    -configuration "$CONFIG" \
    -archivePath "$ARCHIVE_PATH" \
    -destination "generic/platform=macOS" \
    CODE_SIGN_IDENTITY="-" \
    CODE_SIGN_STYLE="Manual" \
    DEVELOPMENT_TEAM="" \
    CODE_SIGNING_REQUIRED=NO \
    CODE_SIGNING_ALLOWED=NO \
    OTHER_CODE_SIGN_FLAGS="--no-sign" \
    | xcpretty || xcodebuild archive \
    -project "$PROJECT_FILE" \
    -scheme "$SCHEME" \
    -configuration "$CONFIG" \
    -archivePath "$ARCHIVE_PATH" \
    -destination "generic/platform=macOS" \
    CODE_SIGN_IDENTITY="-" \
    CODE_SIGN_STYLE="Manual" \
    DEVELOPMENT_TEAM="" \
    CODE_SIGNING_REQUIRED=NO \
    CODE_SIGNING_ALLOWED=NO

echo ""

# Find the .app inside the archive
ARCHIVE_APP="$ARCHIVE_PATH/Products/Applications/AppleMusicDownloader.app"
if [ -d "$ARCHIVE_APP" ]; then
    echo "===== 2b. Copy .app from archive ====="
    cp -R "$ARCHIVE_APP" "$APP_PATH"
else
    echo "===== 2b. Build directly to get .app ====="
    # Fallback: build directly
    xcodebuild build \
        -project "$PROJECT_FILE" \
        -scheme "$SCHEME" \
        -configuration "$CONFIG" \
        -derivedDataPath "$BUILD_DIR/DerivedData" \
        CODE_SIGN_IDENTITY="-" \
        CODE_SIGN_STYLE="Manual" \
        DEVELOPMENT_TEAM="" \
        CODE_SIGNING_REQUIRED=NO \
        CODE_SIGNING_ALLOWED=NO

    DERIVED_APP=$(find "$BUILD_DIR/DerivedData" -name "*.app" -type d | head -1)
    if [ -z "$DERIVED_APP" ] || [ ! -d "$DERIVED_APP" ]; then
        echo "ERROR: Could not find built .app"
        exit 1
    fi
    cp -R "$DERIVED_APP" "$APP_PATH"
fi

echo ""
echo "===== 3. Verify .app structure ====="
echo "App: $APP_PATH"
echo "Contents:"
ls -la "$APP_PATH/Contents/"
echo "Resources:"
ls -la "$APP_PATH/Contents/Resources/" 2>/dev/null || echo "  (no explicit Resources)"

echo ""
echo "===== 4. Create DMG ====="
rm -rf "$DMG_TEMP"
mkdir -p "$DMG_TEMP"

# Copy .app to temp DMG folder
cp -R "$APP_PATH" "$DMG_TEMP/"

# Create Applications symlink for drag-to-install
ln -s /Applications "$DMG_TEMP/Applications"

# Create the DMG
hdiutil create \
    -volname "$DMG_NAME" \
    -srcfolder "$DMG_TEMP" \
    -ov \
    -format UDZO \
    -imagekey zlib-level=9 \
    "$DMG_PATH"

echo ""
echo "===== 5. Cleanup temp ====="
rm -rf "$DMG_TEMP"

echo ""
echo "===== COMPLETE ====="
echo "DMG created at: $DMG_PATH"
echo "Size: $(du -h "$DMG_PATH" | cut -f1)"
