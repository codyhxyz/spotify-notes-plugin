// marketing/og.config.mjs — configuration for the og-card skill.
//
// Edit these fields, then run:
//   ${CLAUDE_PLUGIN_ROOT}/skills/og-card/scripts/render.sh marketing/og.config.mjs
//
// Output lands at `assets/og.png` (1200×630, the standard social-preview size
// used by Twitter / Slack / iMessage / LinkedIn / GitHub's social-preview slot).

export default {
  name: "spotify-notes",
  label: "Claude plugin",
  taglineLine1: "A song journal",
  taglineLine2: "for your terminal.",
  subtitle: "Timestamped notes on the song you're playing — no auth, no context switch.",
  footer: "github.com/codyhxyz/spotify-notes-plugin",
  theme: "dark",
  accent: "#1DB954",
};
