# launchers/  (public — Vulkan)

The public **Vulkan** launchers, one per VRAM tier — they run on any modern GPU (AMD, Intel, NVIDIA).  The current, tested files are here.

## Launchers in this folder

Three launchers, one per VRAM tier — pick the one that matches the release you downloaded:

- `RR-AI-4GB.bat`
- `RR-AI-8GB.bat`
- `RR-AI-12GB.bat`

See `../docs/TIER-DIFFERENCES.md` for what each tier runs.

## The model payload is NOT in the repo
The launchers point at `C:\Users\Public\RenewableRevolt\` (engine + models +
webui). That folder is the **Release asset**, built by **7-zip-slicing a golden
v7.5 machine's `RenewableRevolt` folder** into volumes (see release notes), not a
downloader script and not committed to git (`.gitignore` blocks `*.gguf` etc.).

## LibreWolf detection
All three Vulkan launchers run `where librewolf.exe` first, then fall back to
`C:\Program Files\LibreWolf\librewolf.exe`, so the AI opens in LibreWolf wherever
it's installed.

## Notes
- The launchers are **authoritative** for the model set; `../docs/stack.html`
  must match them.
