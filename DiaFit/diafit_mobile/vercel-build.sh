#!/usr/bin/env bash
set -euo pipefail

FLUTTER_DIR="/tmp/flutter"
if [ ! -d "$FLUTTER_DIR/.git" ]; then
  rm -rf "$FLUTTER_DIR"
  echo "Installing Flutter SDK (stable)..."
  git clone https://github.com/flutter/flutter.git -b stable --depth 1 "$FLUTTER_DIR"
fi

export PATH="$FLUTTER_DIR/bin:$PATH"
git config --global --add safe.directory "$FLUTTER_DIR" || true

flutter --version
flutter config --enable-web --no-analytics
flutter pub get

API_URL_VALUE="${API_URL:-http://localhost:5103/api}"
echo "Building DiaFit Web with API_URL=$API_URL_VALUE"
flutter build web --release --dart-define="API_URL=$API_URL_VALUE"
