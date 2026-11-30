#!/usr/bin/env bash
# Example local backup. Set a real source and destination before use.
set -euo pipefail

SOURCE_DIR="${1:-}"
DEST_DIR="${2:-}"

if [[ -z "$SOURCE_DIR" || -z "$DEST_DIR" ]]; then
  echo "Usage: $0 /path/to/source /path/to/backup-directory" >&2
  exit 2
fi

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "Source directory does not exist: $SOURCE_DIR" >&2
  exit 1
fi

mkdir -p "$DEST_DIR"
archive_name="$(basename "$SOURCE_DIR")-$(date +%Y%m%d-%H%M%S).tar.gz"
tar -czf "$DEST_DIR/$archive_name" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"
echo "Created: $DEST_DIR/$archive_name"
