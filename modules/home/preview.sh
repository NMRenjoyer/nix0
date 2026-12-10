#!/usr/bin/env sh
# ~/.config/lf/preview

file_path="$1"
width="${2:-80}"
height="${3:-24}"

try_cmd() {
  cmd="$1"
  shift
  command -v "$cmd" >/dev/null 2>&1 || return 0
  "$cmd" "$@"
}

mime="$(try_cmd file -Lb --mime-type "$file_path")"

case "${mime}:${file_path}" in
  image/*)
    try_cmd chafa -s "${width}x${height}" --animate off "$file_path"
    ;;
  text/*|application/json:*|application/xml:*|*.md|*.nix|*.toml|*.yaml|*.yml)
    try_cmd bat --style=plain --color=always --paging=never --terminal-width="$width" "$file_path"
    ;;
  application/pdf:*|*.pdf)
    try_cmd pdftotext -l 3 -q "$file_path" - | head -n "$height"
    ;;
  *.tar.gz|*.tgz)
    try_cmd tar -tzf "$file_path" | head -n "$height"
    ;;
  *.zip)
    try_cmd unzip -l "$file_path" | head -n "$height"
    ;;
esac