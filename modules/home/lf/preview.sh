file_path="${1:-}"
width="${2:-80}"
height="${3:-24}"

[ -n "$file_path" ] || exit 0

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
    try_cmd bat --theme=ansi --style=plain --color=always --paging=never --terminal-width="$width" "$file_path"
    ;;
  application/pdf:*|*.pdf)
    try_cmd pdftoppm -png -f 1 -r 72 -singlefile "$file_path" | try_cmd chafa -s "${width}x${height}" --animate off - || true
    ;;
  *.tar.gz|*.tgz)
    try_cmd tar -tzf "$file_path" | head -n "$height" || true
    ;;
  *.zip)
    try_cmd unzip -l "$file_path" | head -n "$height" || true
    ;;
esac
