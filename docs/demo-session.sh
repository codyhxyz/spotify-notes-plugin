#!/usr/bin/env bash
# Deterministic simulated session for the spotify-notes hero GIF.
# Driven by docs/demo.tape via `vhs docs/demo.tape`.

set -e

CYAN=$'\033[36m'
YELLOW=$'\033[33m'
MAGENTA=$'\033[35m'
DIM=$'\033[2m'
BOLD=$'\033[1m'
RESET=$'\033[0m'

slow_print() {
  local text="$1"
  local delay="${2:-0.020}"
  for (( i=0; i<${#text}; i++ )); do
    printf "%s" "${text:$i:1}"
    sleep "$delay"
  done
  echo
}

# ─── Turn 1: take a note ──────────────────────────────────────────────────
printf "%s" "${DIM}you:${RESET} "
slow_print "note: that held-breath piano is killing me"
sleep 0.5

echo
printf "%s\n" "${CYAN}● Detecting current track via Spotify desktop IPC…${RESET}"
sleep 0.8
printf "%s\n" "${CYAN}  ✓ After the Storm — Mumford & Sons · Sigh No More${RESET}"
sleep 0.4
printf "%s\n" "${CYAN}● Appending to \$CLAUDE_PLUGIN_DATA/notes/4cOdK2wGLETKBW3PvgPWqT.md${RESET}"
sleep 0.7
echo
printf "%s\n" "${BOLD}Saved to After the Storm — Mumford & Sons.${RESET}"
sleep 1.6

# ─── Turn 2: recall ───────────────────────────────────────────────────────
echo
printf "%s" "${DIM}you:${RESET} "
slow_print "what have I written about this song?"
sleep 0.5

echo
printf "%s\n" "${CYAN}● Reading notes/4cOdK2wGLETKBW3PvgPWqT.md${RESET}"
sleep 0.7

cat <<EOF

${BOLD}After the Storm — Mumford & Sons${RESET}

${YELLOW}## 2026-04-17 23:42${RESET}
opens with that held-breath piano figure — keeps promising the downbeat
and refusing. marcus low in his register, tired, not preaching yet.

${YELLOW}## 2026-04-18 14:08${RESET}
[2:14] band re-enters — the moment. like dawn over a field.
not triumphant. relieved.

${YELLOW}## 2026-04-19 15:26${RESET}
that held-breath piano is killing me

EOF

sleep 3
