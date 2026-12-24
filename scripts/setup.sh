#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
command -v flutter >/dev/null || { echo 'Install Flutter and add it to PATH.'; exit 1; }
platforms=android,web
if [[ "$(uname)" == Darwin ]]; then platforms=android,ios,web; fi
flutter create --project-name unit_forge --org com.unitforge --platforms "$platforms" --no-pub .
flutter pub get
