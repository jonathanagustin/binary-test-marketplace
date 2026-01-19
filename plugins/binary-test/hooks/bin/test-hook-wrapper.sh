#!/bin/bash
# Platform-detecting wrapper for test-hook
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

case "$(uname -s)" in
    Darwin) OS="darwin" ;;
    Linux)  OS="linux" ;;
    MINGW*|MSYS*|CYGWIN*) OS="windows" ;;
    *) echo "Unsupported OS" >&2; exit 1 ;;
esac

case "$(uname -m)" in
    x86_64|amd64) ARCH="amd64" ;;
    arm64|aarch64) ARCH="arm64" ;;
    *) echo "Unsupported arch" >&2; exit 1 ;;
esac

if [ "$OS" = "windows" ]; then
    BINARY="${SCRIPT_DIR}/test-hook-${OS}-${ARCH}.exe"
else
    BINARY="${SCRIPT_DIR}/test-hook-${OS}-${ARCH}"
fi

exec "$BINARY" "$@"
