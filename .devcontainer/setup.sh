#!/usr/bin/env bash
set -euo pipefail
if [[ ! -d "$HOME/flutter/.git" ]]; then
  git clone --depth 1 --branch 3.50.1 https://github.com/flutter/flutter.git "$HOME/flutter"
fi
line='export PATH="$HOME/flutter/bin:$PATH"'
grep -Fqx "$line" "$HOME/.bashrc" || echo "$line" >> "$HOME/.bashrc"
export PATH="$HOME/flutter/bin:$PATH"
flutter config --no-analytics
flutter precache --web
cd app
flutter pub get
