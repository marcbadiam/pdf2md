#!/usr/bin/env bash
set -euo pipefail

# collect api key interactively to avoid storing it in command history.
read -r -s -p "enter gemini api key: " API_KEY_INPUT
echo

# stop early if no key was provided.
if [ -z "$API_KEY_INPUT" ]; then
  echo "error: api key is required"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_SCRIPT="$SCRIPT_DIR/pdf2md.py"

# verify required project files before attempting installation.
if [ ! -f "$SOURCE_SCRIPT" ]; then
  echo "error: pdf2md.py not found in $SCRIPT_DIR"
  exit 1
fi

# resolve shell rc file and persist the api key export.
CONFIG_FILE="$HOME/.$(basename "$SHELL")rc"
echo "export MY_GEMINI_API_KEY='$API_KEY_INPUT'" >> "$CONFIG_FILE"
echo "key added to $CONFIG_FILE"

# load the updated rc file for this shell session.
# this affects only the current script process when setup.sh is executed normally.
source "$CONFIG_FILE"
echo "read test: $MY_GEMINI_API_KEY"

TARGET_NAME="pdf2md"
SYSTEM_TARGET_DIR="/usr/local/bin"
USER_TARGET_DIR="$HOME/.local/bin"

# prefer system-wide install and fall back to user-local bin when permission is denied.
if [ -w "$SYSTEM_TARGET_DIR" ]; then
  INSTALL_DIR="$SYSTEM_TARGET_DIR"
else
  INSTALL_DIR="$USER_TARGET_DIR"
  mkdir -p "$INSTALL_DIR"
fi

install -m 755 "$SOURCE_SCRIPT" "$INSTALL_DIR/$TARGET_NAME"
echo "installed command at $INSTALL_DIR/$TARGET_NAME"

# report path hint when user-local bin is selected.
if [ "$INSTALL_DIR" = "$USER_TARGET_DIR" ]; then
  case ":$PATH:" in
    *":$USER_TARGET_DIR:"*)
      ;;
    *)
      echo "warning: $USER_TARGET_DIR is not in PATH"
      echo "add this line to your shell rc file: export PATH=\"$USER_TARGET_DIR:\$PATH\""
      ;;
  esac
fi

echo "setup complete"
