#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
command -v flutter >/dev/null || { echo 'Install Flutter and add it to PATH first.'; exit 1; }
# Generate native wrappers in a temporary folder, preserving all supplied sources.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
flutter create --project-name royal_rivals --org com.royalrivals --platforms=android,ios,web "$tmp/royal_rivals"
for item in android ios web .metadata; do
  if [[ ! -e "$item" ]]; then cp -R "$tmp/royal_rivals/$item" .; fi
done
flutter pub get
dart format lib test
flutter analyze
flutter test
