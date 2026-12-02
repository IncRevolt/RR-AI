# What differs between the 8 GB and 12 GB launchers

Both ship the same flagship — **Bonsai 2 27B, with vision**. They differ in two
ways: **where the vision projector runs**, and **how much headroom** the card has.

## Vision: CPU on 8 GB, GPU on 12 GB

The original prototype ran everything on the GPU. Sending the vision projector to
the **CPU** (`--no-mmproj-offload`) was added **only** to fit the 27B + vision on
an **8 GB** card. The **12 GB** launcher (build **2026-11-02a**) puts the
projector **back on the GPU**, where image reading is much faster.

| | **8 GB** (10-13b) | **12 GB** (11-02a) |
|---|---|---|
| Vision projector | **CPU** (`--no-mmproj-offload`) | **GPU** (flag removed) |
| Image read speed | ~**45 s** (measured, i7-6800K) | **much faster** — GPU; measure on the card |
| 27B context | 8K + quantized KV (`-c 8192 -ctk/-ctv q8_0`) | 16K + full KV (`-c 16384`) |
| Coding model | Qwen2.5-Coder **7B** | Qwen2.5-Coder **14B** |
| Image models | 4 (DreamShaper, Realistic Vision, SDXL, Juggernaut) | 5 (+ Z-Image Turbo) |

Text chat is brisk on every tier regardless.
