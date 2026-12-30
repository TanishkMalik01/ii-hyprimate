# ii-hyprimate

`ii-p3drovfx` extension that adds GPU/WASM window physics (Liquid, Cloth, Paper, Shred, Swarm, Bubble, Smoke, Construction, and experimental Burn) and 3D workspace transitions (Rotation, Cube, and experimental Planet Hop / Lava) via the [Hyprimate](https://github.com/JustinBacher/hyprimate) Hyprland plugin.

## Supported Versions

- **`ii-p3drovfx` Extension API:** `1` (requires `ii-p3drovfx` `dev` with Settings → Hyprland → Extensions)
- **Hyprland:** `>= 0.57.0` (Lua configuration backend)
- **Lua:** matches the series Hyprland links (supports `5.4` and `5.5` via patch `0003`)
- **Build tools & libraries:** `git`, `cmake` (`>= 3.25`), `ninja`, C++26 compiler (GCC 16+ or Clang 19+), `pkg-config`, Lua development headers matching Hyprland, EGL, OpenGL ES 3.0 (`glesv2`), and Hyprland plugin headers (`hyprpm update` or distro `hyprland-devel`)

## Install

1. Open **Settings → Hyprland → Extensions** in `ii-p3drovfx`.
2. Paste `https://github.com/TanishkMalik01/ii-hyprimate` (or a local clone path) and click **Install**.
3. Turn **Hyprimate** **On**.
4. Open **Configure** and click **Build & activate** (install missing build dependencies first with **Install dependencies** if prompted).
5. Enable **Enable Hyprimate window animations** and/or **Enable Hyprimate workspace transitions**, then pick a style.

> **Window Animations note:** Because extensions do not override shell animation styles, if **Settings → Windows → Window Animations** is set to **Slide** (or **Off**), switch it to **Scale** so Hyprimate opening animations receive valid on-screen geometry.

> **Turning off & back on:** Turning the extension off runs `scripts/hyprimate/build-hyprimate-plugin.sh --unload`, which removes the enabled marker and unloads the plugin. When turning the extension back on later, click **Activate** (or **Build & activate**) once from **Configure** to load the plugin again.

## What It Runs & Installs Outside Its Folder

- **At service start (`Service.qml`):**
  - Runs `scripts/hyprimate/build-hyprimate-plugin.sh --autoload` (no-op unless `~/.local/share/ii/hyprimate/enabled` exists and the installed `.so` matches the running Hyprland ABI).
  - Writes `~/.local/share/hyprimate/config.lua` atomically and applies settings via `hyprctl eval` at startup, whenever extension settings change, and on `hyprlandReloaded()` (nothing is added to `execs.lua` or `general.lua`).
- **On disable / remove (`cleanup` in `extension.json`):**
  - Runs `bash scripts/hyprimate/build-hyprimate-plugin.sh --unload`, removing `~/.local/share/ii/hyprimate/enabled`, unloading `hyprimate.so`, and reloading Hyprland if it was loaded.
- **On build (`Build & activate` / `Update`):**
  - Builds in `~/.cache/quickshell-ii/hyprimate-build/src` (pinned commit `6830311243bb9f50ae8bd23c26694ca61424845a`; never touches `~/.local/src/hyprimate`).
  - Installs plugin files to:
    - `~/.local/lib/hyprimate.so`
    - `~/.local/lib/wasmtime/`
    - `~/.local/share/hyprimate/`
  - Stores ABI metadata and enabled marker in `~/.local/share/ii/hyprimate/`.
  - Settings are stored by `ii-p3drovfx` in `~/.config/illogical-impulse/extensions/hyprimate.json`.
- **Wobble & hyprpm safety:** `decoration.wobble.enabled` is disabled only while loading Hyprimate and restored if loading fails. If `hyprpm` also enables `hyprimate`, the UI offers **Disable in hyprpm** to prevent dual-loading.
- **Failed load handling:** `hyprctl plugin load` exits `0` even on failure; the script checks `hyprctl plugin list`, removes the enabled marker, restores wobble, and returns non-zero (`1`).

## Upstream Pin & Vendored Patches

`scripts/hyprimate/build-hyprimate-plugin.sh` checks out pinned upstream `JustinBacher/hyprimate` commit `6830311243bb9f50ae8bd23c26694ca61424845a` before applying `integrations/hyprimate/patches/*.patch`:

- `0001-fix-cloth-open-pacing-and-terminal-close.patch` — pre-unmap snapshots for clients like `foot`, close animations for maximized windows (`kitty`), and faster Cloth open pacing ([JustinBacher/hyprimate#14](https://github.com/JustinBacher/hyprimate/pull/14)).
- `0002-natural-asymmetric-burn.patch` — faster, asymmetric, randomized spread for **Burn** ([JustinBacher/hyprimate#15](https://github.com/JustinBacher/hyprimate/pull/15)).
- `0003-accept-host-lua-5.4.patch` — accept Lua `5.4` in upstream's CMake probe for distros that link Hyprland with Lua 5.4 (contributed by P3DROVFX).
- `0004-ignore-gl-errors-queued-by-others.patch` — clear GL errors queued by the compositor or other plugins on entry via `gl_enter` (contributed by P3DROVFX).
- `0005-smoke-cursor-drop-and-direction.patch` — starts closing **Smoke** on the cursor's side and honours explicit smoke open/close direction (`bottom`/Down, `top`/Up, `left`, `right`, `inside`) for both head routing and fluid buoyancy/drift.
- `0006-add-shred-window-effect.patch` — adds the **Shred** (`bundled:wasm-shred`) window style that slices closing windows into curling vertical paper strips and reassembles them into a single sheet on open.
- `0007-shred-move-and-drag-physics.patch` — adds spring-damper **Move/Drag** physics to **Shred** so dragged and moved windows separate into floating, grab-anchored paper strips that flutter and fuse back into a flat sheet at rest.
- `0008-add-page-turn-workspace-effect.patch` — adds the **Page** (`bundled:page`) book page-turn workspace transition inspired by Funtouch OS, with `curl` (cylindrical peel with paper backing and shadows) and `flip` (center-spine open-book flip) variants.
- `0009-per-event-window-style-mashup.patch` — adds `window.{open,close,move,resize}.style` (`inherit`, `none`, or any built-in style) so users can mix different animations per window event while preserving Swarm sprites, natural move settling, and native Hyprland bypass.

## Styles

- **Window animations (8 stable, 1 experimental + Mashup):** Liquid, Cloth, Paper, Shred, Swarm (`Spider`, `Cat`, `Bird`), Bubble, Smoke, Construction, Burn *(Experimental / WIP)*, and **Mashup** (pick a separate animation or **Native (None)** for Open, Close, Drag & Move, and Resize).
- **Workspace transitions (3 stable, 2 experimental):** Rotation, Cube, Page Turn, and Planet Hop / Lava *(Experimental / WIP)*.

Work-in-progress styles stay hidden until **Show experimental styles** is toggled on.

## CLI Reference

| Command | Purpose |
| --- | --- |
| `scripts/hyprimate/build-hyprimate-plugin.sh` | Build and install to `~/.local` without loading |
| `scripts/hyprimate/build-hyprimate-plugin.sh --build-and-activate` | Build, install, safely unload previous `.so`, mark enabled, and load (`--rebuild` alias) |
| `scripts/hyprimate/build-hyprimate-plugin.sh --update` | Sync to pinned upstream commit, rebuild, and reload |
| `scripts/hyprimate/build-hyprimate-plugin.sh --load` | Enable autoload marker, disable wobble while loading, load `.so`, and apply `config.lua` |
| `scripts/hyprimate/build-hyprimate-plugin.sh --unload` | Remove autoload marker and unload plugin |
| `scripts/hyprimate/build-hyprimate-plugin.sh --autoload` | Startup loader (no-op unless enabled marker exists and ABI matches) |
| `scripts/hyprimate/build-hyprimate-plugin.sh --install-deps` | Run the distro install command for missing prerequisites |
| `scripts/hyprimate/build-hyprimate-plugin.sh --status` | Human-readable status summary |
| `scripts/hyprimate/build-hyprimate-plugin.sh --status-json` | Machine-readable JSON status consumed by `HyprimateSetup.qml` |
| `scripts/hyprimate/build-hyprimate-plugin.sh --disable-hyprpm` | Disable `hyprimate` in `hyprpm` to prevent duplicate loads |

## Testing

```bash
node --test tests/hyprland_hyprimate.test.cjs
bash -n scripts/hyprimate/build-hyprimate-plugin.sh
```

## Removing Completely

Turn off and remove the extension in **Settings → Hyprland → Extensions**, then optionally remove installed binaries, state, and cached sources:

```bash
rm -rf ~/.local/lib/hyprimate.so ~/.local/lib/wasmtime \
       ~/.local/share/hyprimate ~/.local/share/ii/hyprimate \
       ~/.cache/quickshell-ii/hyprimate-build
```
