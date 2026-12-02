#!/bin/sh
# 无 Homebrew / 无编译器环境一键安装 OpenGNB (macOS ARM64 预编译签名版)
# 用法: curl -fsSL https://raw.githubusercontent.com/dayuer/homebrew-tap/main/install.sh | sudo sh
set -eu

VERSION="1.6.9"
ARCHIVE_URL="https://raw.githubusercontent.com/dayuer/homebrew-tap/main/dist/opengnb-macos-arm64.tar.gz"
EXPECTED_SHA256="bc38834c3c5814a50e5113675ea06f06435ddce7d2a06f88c7db1258e0e61034"
PREFIX="${PREFIX:-/usr/local}"
BIN_DIR="$PREFIX/bin"

OS="$(uname -s)"
ARCH="$(uname -m)"
if [ "$OS" != "Darwin" ] || [ "$ARCH" != "arm64" ]; then
  echo "error: prebuilt package only supports macOS arm64 (detected $OS/$ARCH)." >&2
  echo "Use Homebrew (brew install dayuer/tap/opengnb) or build from https://github.com/opengnb/opengnb." >&2
  exit 1
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Downloading OpenGNB $VERSION (macOS arm64)..."
curl -fsSL "$ARCHIVE_URL" -o "$TMP_DIR/opengnb-macos-arm64.tar.gz"

ACTUAL_SHA256="$(shasum -a 256 "$TMP_DIR/opengnb-macos-arm64.tar.gz" | awk '{print $1}')"
if [ "$ACTUAL_SHA256" != "$EXPECTED_SHA256" ]; then
  echo "error: SHA-256 mismatch!" >&2
  echo "  expected: $EXPECTED_SHA256" >&2
  echo "  actual:   $ACTUAL_SHA256" >&2
  exit 1
fi

tar -xzf "$TMP_DIR/opengnb-macos-arm64.tar.gz" -C "$TMP_DIR"
mkdir -p "$BIN_DIR"
for tool in gnb gnb_ctl gnb_crypto gnb_es; do
  install -m 0755 "$TMP_DIR/opengnb-$VERSION-macos-arm64/bin/$tool" "$BIN_DIR/$tool"
done

echo "Installed OpenGNB $VERSION to $BIN_DIR:"
"$BIN_DIR/gnb" --version | head -n 1
