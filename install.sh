#!/bin/sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
source_file="$repo_dir/config.toml"
target_dir="${HERDR_CONFIG_DIR:-$HOME/.config/herdr}"
target_file="$target_dir/config.toml"

if [ ! -f "$source_file" ]; then
  echo "Missing config.toml next to install.sh" >&2
  exit 1
fi

mkdir -p "$target_dir"

if [ -f "$target_file" ] && ! cmp -s "$source_file" "$target_file"; then
  timestamp=$(date +%Y%m%d%H%M%S)
  backup_file="$target_file.bak.$timestamp"
  cp "$target_file" "$backup_file"
  echo "Backed up existing config to $backup_file"
fi

cp "$source_file" "$target_file"
echo "Installed Herdr config to $target_file"
