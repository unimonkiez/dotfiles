#!/usr/bin/env bash

readonly STATUS_ICONS="🔄 ⏳ 🔔 ✅"

icon_for_state() {
  case "$1" in
    working) echo "🔄" ;;
    waiting) echo "🔔" ;;
    done) echo "✅" ;;
    clear) echo "" ;;
    *) echo "unknown state: $1" >&2; exit 1 ;;
  esac
}

own_tab_field() {
  zellij action list-panes -j \
    | jq -r --argjson pane "$ZELLIJ_PANE_ID" --arg field "$1" \
      '.[] | select(.is_plugin == false and .id == $pane) | .[$field]'
}

strip_status_icon() {
  local name="$1"
  for icon in $STATUS_ICONS; do
    name="${name#"$icon "}"
  done
  echo "$name"
}

compose_tab_name() {
  local icon="$1" base="$2"
  if [ -z "$icon" ]; then echo "$base"; else echo "$icon $base"; fi
}

is_plugin_tool_call() {
  jq -e '(.tool_use_id // "") | startswith("toolu_plugin_")' >/dev/null
}

main() {
  [ -n "$ZELLIJ" ] && [ -n "$ZELLIJ_PANE_ID" ] || exit 0
  is_plugin_tool_call && exit 0
  local icon tab_id base
  icon="$(icon_for_state "$1")"
  tab_id="$(own_tab_field tab_id)"
  [ -n "$tab_id" ] || exit 0
  base="$(strip_status_icon "$(own_tab_field tab_name)")"
  zellij action rename-tab-by-id "$tab_id" "$(compose_tab_name "$icon" "$base")"
}

main "$@"
