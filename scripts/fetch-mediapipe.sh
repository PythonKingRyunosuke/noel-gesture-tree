#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="$ROOT/vendor/mediapipe"
VISION_VERSION="0.10.14"
BASE="https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@${VISION_VERSION}"
MODEL="https://storage.googleapis.com/mediapipe-models/hand_landmarker/hand_landmarker/float16/1/hand_landmarker.task"

mkdir -p "$TARGET/wasm"

curl -L --fail --retry 5 --retry-delay 2 \
  -o "$TARGET/vision_bundle.js" \
  "${BASE}/vision_bundle.mjs"
curl -L --fail --retry 5 --retry-delay 2 \
  -o "$TARGET/wasm/vision_wasm_internal.js" \
  "${BASE}/wasm/vision_wasm_internal.js"
curl -L --fail --retry 5 --retry-delay 2 \
  -o "$TARGET/wasm/vision_wasm_internal.wasm" \
  "${BASE}/wasm/vision_wasm_internal.wasm"
curl -L --fail --retry 5 --retry-delay 2 \
  -o "$TARGET/wasm/vision_wasm_nosimd_internal.js" \
  "${BASE}/wasm/vision_wasm_nosimd_internal.js"
curl -L --fail --retry 5 --retry-delay 2 \
  -o "$TARGET/wasm/vision_wasm_nosimd_internal.wasm" \
  "${BASE}/wasm/vision_wasm_nosimd_internal.wasm"
curl -L --fail --retry 5 --retry-delay 2 \
  -o "$TARGET/hand_landmarker.task" \
  "${MODEL}"

printf '{"ready":true,"source":"local-script"}\n' > "$TARGET/manifest.json"

echo "MediaPipe assets are ready in $TARGET"
