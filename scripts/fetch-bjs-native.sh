#!/usr/bin/env bash
# Download & SHA-256-verify prebuilt BJs native shared libraries
# (boxc_native + bquickjs_shim) from GitHub Releases into .blood/native/
# so BDtcg runs standalone with zero Rust or C compilation.
# Usage: ./scripts/fetch-bjs-native.sh [TAG]   (default: v0.1.3)
set -euo pipefail

TAG="${1:-${BJS_NATIVE_TAG:-v0.1.3}}"
REPO="${BJS_REPO:-six-tech/BJs}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${ROOT}/.blood/native"

case "$(uname -sm)" in
  "Linux x86_64")  TARGET="linux-x86_64" ;;
  "Darwin arm64")  TARGET="macos-arm64" ;;
  *)
    echo "Unsupported host for prebuilt fetch: $(uname -sm)" >&2
    exit 1
    ;;
esac

ARCHIVE="bjs-native-${TAG}-${TARGET}.tar.gz"
BASE="https://github.com/${REPO}/releases/download/${TAG}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

curl -fsSL "${BASE}/${ARCHIVE}" -o "${TMP}/${ARCHIVE}"
curl -fsSL "${BASE}/SHA256SUMS.txt" -o "${TMP}/SHA256SUMS.txt"
(
  cd "${TMP}"
  grep "  ${ARCHIVE}\$" SHA256SUMS.txt > archive.sha256
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum -c archive.sha256
  else
    shasum -a 256 -c archive.sha256
  fi
)

mkdir -p "${TMP}/extract" "${OUT}"
tar -xzf "${TMP}/${ARCHIVE}" -C "${TMP}/extract"
cp -f "${TMP}/extract/boxc/"* "${OUT}/"
cp -f "${TMP}/extract/bquickjs/"* "${OUT}/"
echo "Installed verified BJs native libraries (${TAG}, ${TARGET}) into ${OUT}."
