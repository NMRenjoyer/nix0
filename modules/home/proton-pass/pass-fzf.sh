copy_and_clear() {
  secret="$1"

  if [ -n "${WAYLAND_DISPLAY:-}" ]; then
    printf '%s' "$secret" | wl-copy
    (sleep 30 && wl-copy --clear) >/dev/null 2>&1 &
  else
    printf '%s' "$secret" | xclip -selection clipboard
    (sleep 30 && printf '' | xclip -selection clipboard) >/dev/null 2>&1 &
  fi
}

items_json="$(pass-cli item list --output json)"

selected="$(
  printf '%s' "$items_json" \
    | jq -r '.[] | [.share_id, .item_id, (.content.title // .title // "Untitled")] | @tsv' \
    | fzf --delimiter='\t' --with-nth=3.. --prompt='Proton Pass > ' --height=40% --reverse
)" || exit 0

IFS="$(printf '\t')" read -r share_id item_id title <<EOF
$selected
EOF

field="$(
  printf 'password\nusername\ntotp\n' \
    | fzf --prompt="${title} > " --height=20% --reverse
)" || exit 0

case "$field" in
  totp)
    value="$(pass-cli item totp --share-id "$share_id" --item-id "$item_id")"
    ;;
  username)
    value="$(
      pass-cli item view --share-id "$share_id" --item-id "$item_id" --output json \
        | jq -r '.content.item.Login.username // .content.username // .username // empty'
    )"
    ;;
  password)
    value="$(
      pass-cli item view --share-id "$share_id" --item-id "$item_id" --output json \
        | jq -r '.content.item.Login.password // .content.password // .password // empty'
    )"
    ;;
esac

if [ -z "${value:-}" ]; then
  printf 'No %s found for "%s".\n' "$field" "$title" >&2
  exit 1
fi

copy_and_clear "$value"
printf 'Copied %s for "%s" (clears in 30s).\n' "$field" "$title"