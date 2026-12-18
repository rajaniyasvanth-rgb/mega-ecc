#!/usr/bin/env bash

BASE_DIR="$HOME/mega-ecc"

case "$1" in
  stats)
    echo "Agents: $(find "$BASE_DIR/agents" -name "*.md" | wc -l)"
    echo "Skills: $(find "$BASE_DIR/skills" -name "*.md" | wc -l)"
    ;;
  search)
    shift
    grep -rn -i "$*" "$BASE_DIR/agents" "$BASE_DIR/skills" | grep "^.*:# \[" | head -n 25
    ;;
  load)
    shift
    OUT="$BASE_DIR/ACTIVE_PROMPT.md"
    echo "# UNIVERSAL MEGA-ECC ACTIVE CONFIGURATION" > "$OUT"
    for id in "$@"; do
      FILE=$(find "$BASE_DIR/agents" "$BASE_DIR/skills" -name "$id.md" | head -n 1)
      if [ -n "$FILE" ]; then
        echo "" >> "$OUT"
        cat "$FILE" >> "$OUT"
        echo "---" >> "$OUT"
        echo "Loaded: $id"
      else
        echo "Not found: $id"
      fi
    done
    (command -v aplay >/dev/null && aplay -q "$BASE_DIR/assets/notify.wav" &) || \
    (command -v paplay >/dev/null && paplay "$BASE_DIR/assets/notify.wav" &) || true
    (command -v xclip >/dev/null && xclip -selection clipboard < "$OUT") || \
    (command -v termux-clipboard-set >/dev/null && termux-clipboard-set < "$OUT") || true
    echo "Saved to $OUT!"
    ;;
  *)
    echo "Usage:"
    echo "  mecc stats"
    echo "  mecc search <keyword>"
    echo "  mecc load <agent-001> <skill-0001> ..."
    ;;
esac
