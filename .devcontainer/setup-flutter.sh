#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  ca-certificates \
  curl \
  git \
  libglu1-mesa \
  python3 \
  unzip \
  xz-utils \
  zip
sudo rm -rf /var/lib/apt/lists/*

FLUTTER_DIR="/home/vscode/flutter"
if [ ! -d "$FLUTTER_DIR" ]; then
  META_JSON="$(curl -fsSL https://storage.googleapis.com/flutter_infra_release/releases/releases_linux.json)"
  ARCHIVE_PATH="$(python3 -c '
import json, sys
data = json.load(sys.stdin)
h = data["current_release"]["stable"]
rel = next(r for r in data["releases"] if r["hash"] == h)
print(data["base_url"] + "/" + rel["archive"])
' <<< "$META_JSON")"

  echo "Downloading Flutter SDK from: $ARCHIVE_PATH"
  curl -fsSL "$ARCHIVE_PATH" -o /tmp/flutter.tar.xz
  tar -xf /tmp/flutter.tar.xz -C /home/vscode
  rm -f /tmp/flutter.tar.xz
fi

if ! grep -q '/home/vscode/flutter/bin' /home/vscode/.bashrc; then
  echo 'export PATH="/home/vscode/flutter/bin:$PATH"' >> /home/vscode/.bashrc
fi

export PATH="/home/vscode/flutter/bin:$PATH"
flutter config --enable-web
flutter precache --web
flutter --version
dart --version
flutter doctor
