# RR AI — Changelog

Newest first.  Versioning follows Semantic Versioning (MAJOR.MINOR.PATCH); the version is the GitHub Release tag.

## v1.0.2 — 2026-12-21

### Added
- `docs/stack.html` now carries a lockstep stamp (`<!-- RR AI Stack · content v1.0.2 · lockstep: renewablerevolt.org/stack.html -->`) pinning its model/machine matrix to the published `renewablerevolt.org/stack.html` copy.  Matrix payload (model rows, machine columns, per-cell counts) confirmed identical to the website copy at content v1.0.2; page chrome is not part of the lockstep.

### Unchanged (by design)
- Help-desk content version stays 1.5 (help-desk prose did not change).  Factual "offline" capability copy is retained per the shipped offline-configured product; the header tagpill remains **Private · Open · No Subscriptions**.

## v1.0.1 — 2026-12-19

### Changed
- Brand tagline: the header tagpill in `docs/stack.html` now reads **Private · Open · No Subscriptions** (was "Offline").  "Open" holds for every machine regardless of connectivity (FOSS stack, open models, open license, no lock-in) and survives the planned remote/web-access rev, where "Offline" would contradict it.

### Unchanged (by design)
- Factual "offline" capability copy (README, the stack.html meta description, the privacy note) is accurate for the shipped offline-configured product and is left as-is; it is queued for rescoping when the web-access rev lands.  Content version stays 1.5 (help-desk prose did not change).

## v1.0.0 — 2026-12-10

First formal versioned release of the RR AI local-AI stack.

### Added
- Three public Vulkan launchers (4 GB / 8 GB / 12 GB VRAM tiers), GPU-agnostic (AMD, Intel, NVIDIA): on-machine chat, vision, and image generation.
- Help-desk documentation and tier / compatibility docs.

### Changed
- `RR-AI-4GB.bat`: menu option [2] launches the image model directly instead of a one-item submenu (build stamp 2026-12-10).
- Launchers README scoped to public content; internal build detail moved to a private reference.

### Notes
- Supersedes the informal `v1.0` tag with standard 3-part SemVer.
