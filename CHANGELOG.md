# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] — 2026-04-19

### Added
- Initial release: one skill (`spotify-notes`) that detects the Spotify track
  you're currently listening to (via AppleScript on macOS or `playerctl` on
  Linux), appends timestamped notes to a per-track markdown file, and answers
  questions like "what have I written about this song" or "list songs I've
  annotated" without an OAuth round-trip.
