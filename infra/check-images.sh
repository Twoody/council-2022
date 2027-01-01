#!/bin/bash
# Fails if the build in dist/ loads an image from Firebase Storage, which needs a paid plan,
# or names one in /assets/imgs/ that isn't there. Run after `npm run build`.
set -euo pipefail
if grep -rl firebasestorage.googleapis.com dist; then echo "❌ loads from Firebase Storage"; exit 1; fi
images=$(grep -rhoE '/assets/imgs/[A-Za-z0-9_.-]+' dist --include='*.css' --include='*.js' | sort -u)
while read -r f; do [ -f "dist$f" ] || { echo "❌ missing: $f"; exit 1; }; done <<< "$images"
echo "✅ $(wc -l <<< "$images" | tr -d ' ') images"
