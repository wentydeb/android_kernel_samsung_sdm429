#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
OUT=${OUT:-"$ROOT/out-419-gtowifi"}
DIST=${DIST:-"$ROOT/dist/gtowifi-4.19-experimental"}
AK3=${AK3:-"$ROOT/packaging/AnyKernel3-gtowifi"}

IMAGE="$OUT/arch/arm64/boot/Image.gz"
DTB="$OUT/arch/arm64/boot/dts/qcom/sdm429-gtowifi.dtb"
[[ -f "$IMAGE" && -f "$DTB" ]] || { echo "Missing Image.gz or sdm429-gtowifi.dtb; build first." >&2; exit 1; }
rm -rf "$DIST"
mkdir -p "$DIST"
cat "$IMAGE" "$DTB" > "$DIST/Image.gz-dtb"
sha256sum "$DIST/Image.gz-dtb" > "$DIST/IMAGE_SHA256"
cp -a "$AK3"/. "$DIST/"
(cd "$DIST" && sha256sum Image.gz-dtb > IMAGE_SHA256)
(cd "$DIST" && zip -9 -r "../Lineage-4.19-gtowifi-experimental.zip" .)
echo "Created $ROOT/dist/Lineage-4.19-gtowifi-experimental.zip"
