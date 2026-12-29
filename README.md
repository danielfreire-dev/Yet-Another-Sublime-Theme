# Yet Another Sublime Theme (Mariana — Wayland Edition)

A Visual Studio Code theme built specifically for **Wayland users** (KDE Plasma / KWin), ported directly from Sublime Text's built-in `Mariana.sublime-color-scheme` (`/opt/sublime_text/Packages/Color Scheme - Default.sublime-package`) and Adaptive dark UI.

> **Target platform: KDE Plasma (KWin) on Wayland.**
>
> Every hex color in `themes/Mariana-color-theme.json` is **pre-compensated** for the piecewise sRGB → pure gamma 2.2 transfer-function mismatch in Chromium/Electron's `WaylandWpColorManagerV1` protocol under KWin 6.

> On **X11, Windows, macOS, GNOME**, or when launching VS Code with `--disable-features=WaylandWpColorManagerV1`, the dark backgrounds (`#2C353F` instead of `#303841`) will render slightly darker than stock Sublime Text Mariana.

---

## Why Color Conversion Is Needed

When VS Code runs natively on Wayland (`--ozone-platform=wayland`) under KDE/KWin 6 with Chromium's `WaylandWpColorManagerV1` enabled:

- Chromium declares sRGB buffers using the **piecewise sRGB** EOTF (linear toe `u / 12.92` up to `0.04045`, then gamma `2.4`).
- KWin applies a **pure gamma 2.2** output pipeline.
- Sublime Text renders raw `#303841` directly, while VS Code's dark surfaces get lifted brighter (e.g. `#303841` renders as `#343B44` / `#333B43`, even though VS Code's Token Inspector still reports `#303841`).

The shift is non-linear across 8-bit channels: it lifts shadows (`+2` to `+5`, peaking at `+9` near `#070707`), crosses `0` around channel value `100`, and shifts highlights above `100` by only `-1`.

### Alternative Without Color Compensation

If you prefer uncompensated sRGB hex values, you can launch VS Code with:

```bash
code --disable-features=WaylandWpColorManagerV1
```

This theme bakes the inverse transform into `themes/Mariana-color-theme.json` so VS Code matches Sublime out of the box without needing custom launch flags.

---

## Conversion Formulas

All RGB channels are normalized to `[0, 1]`. Alpha channels are preserved verbatim (not gamma-converted).

### 1. Sublime HSL → sRGB

Sublime defines `Mariana.sublime-color-scheme` variables in HSL/HSLA (`hsl(h, s%, l%)`). Each variable is converted to 8-bit sRGB hex (`#RRGGBB` / `#RRGGBBAA`).

### 2. Forward Model (What KWin/Chromium Applies)

```text
srgb_to_linear(u) =
  u / 12.92                     if u <= 0.04045
  ((u + 0.055) / 1.055) ^ 2.4   otherwise

forward(c) = round(255 * srgb_to_linear(c / 255) ^ (1 / 2.2))
```

### 3. Inverse Transform (Applied by This Extension)

```text
linear_to_srgb(v) =
  12.92 * v                     if v <= 0.0031308
  1.055 * (v ^ (1 / 2.4)) - 0.055  otherwise

inverse(c) = round(255 * linear_to_srgb((c / 255) ^ 2.2))
```

### Reproducible Python Snippet

```python
def lin_to_srgb(v: float) -> float:
    return 12.92 * v if v <= 0.0031308 else 1.055 * (v ** (1 / 2.4)) - 0.055

def inv_hex(hx: str) -> str:
    rgb = [int(hx[i:i+2], 16) for i in (1, 3, 5)]
    comp = [round(255 * lin_to_srgb((c / 255.0) ** 2.2)) for c in rgb]
    alpha = hx[7:].upper() if len(hx) == 9 else ""
    return f"#{comp[0]:02X}{comp[1]:02X}{comp[2]:02X}{alpha}"
```

---

## Color Conversion Tables

### Core Sublime Mariana Variables

| Variable | Sublime HSL/HSLA | Target sRGB | Stored (Wayland-Compensated) | Est. Rendered (`forward`) |
|---|---|---|---|---|
| `black` | `hsl(0, 0%, 0%)` | `#000000` | `#000000` | `#000000` |
| `blue` | `hsl(210, 50%, 60%)` | `#6699CC` | `#669ACD` | `#6699CC` |
| `blue-vibrant` | `hsl(210, 60%, 60%)` | `#5C99D6` | `#5C9AD7` | `#5C99D6` |
| `blue2` | `hsla(210, 13%, 40%, 0.7)` | `#596673B3` | `#586674B3` | `#596673B3` |
| `blue3` | `hsl(210, 15%, 22%)` | `#303841` | `#2C353F` | `#303841` |
| `blue4` | `hsl(210, 13%, 45%)` | `#647382` | `#647483` | `#647382` |
| `blue5` | `hsl(180, 36%, 54%)` | `#5FB4B4` | `#5FB5B5` | `#5FB4B4` |
| `blue6` | `hsl(221, 12%, 69%)` | `#A6ACB9` | `#A7ADBA` | `#A6ACB9` |
| `green` | `hsl(114, 31%, 68%)` | `#99C794` | `#9AC895` | `#99C794` |
| `grey` | `hsl(0, 0%, 20%)` | `#333333` | `#303030` | `#333333` |
| `orange` | `hsl(32, 93%, 66%)` | `#F9AE58` | `#F9AF57` | `#F9AE58` |
| `orange2` | `hsl(32, 85%, 55%)` | `#EE932B` | `#EF9427` | `#EF932B` |
| `orange3` | `hsl(40, 94%, 68%)` | `#FAC761` | `#FAC861` | `#FAC761` |
| `pink` | `hsl(300, 30%, 68%)` | `#C695C6` | `#C796C7` | `#C695C6` |
| `red` | `hsl(357, 79%, 65%)` | `#EC5F66` | `#ED5F66` | `#EC5F66` |
| `red2` | `hsl(13, 93%, 66%)` | `#F97B58` | `#F97C57` | `#F97B58` |
| `white` | `hsl(0, 0%, 100%)` | `#FFFFFF` | `#FFFFFF` | `#FFFFFF` |
| `white2` | `hsl(0, 0%, 97%)` | `#F7F7F7` | `#F7F7F7` | `#F7F7F7` |
| `white3` | `hsl(219, 28%, 88%)` | `#D8DEE9` | `#D9DFEA` | `#D8DEE9` |

*(Note: `blue2` alpha `0.7` is rounded half-up to `0xB3`. `grey` is not directly used in VS Code UI.)*

### Derived Adaptive UI & Translucent Colors

| Surface / Role | Target sRGB | Stored (Wayland-Compensated) |
|---|---|---|
| Editor, gutter, minimap, active tab, panel, terminal | `#303841` | `#2C353F` |
| Inactive tabs, tab bar, sidebar | `#282F37` | `#232B34` |
| Activity bar, status bar, title bar | `#242A31` | `#1F252D` |
| Active line highlight / `markup.raw` / hover | `#59667340` / `#59667344` / `#59667359` / `#59667366` | `#58667440` / `#58667444` / `#58667459` / `#58667466` |
| Panel border / inactive list selection | `#64738266` | `#64748366` |
| Indent guides (inactive) / bracket match bg | `#5FB4B440` / `#5FB4B420` | `#5FB5B540` / `#5FB5B520` |
| Find match / highlight | `#FAC76166` / `#FAC76133` | `#FAC86166` / `#FAC86133` |
| Diff inserted (text / line) | `#6BC7C726` / `#6BC7C718` | `#6BC8C826` / `#6BC8C818` |
| Diff deleted (text / line) | `#C76B7026` / `#C76B7018` | `#C86B7126` / `#C86B7118` |

### 8-Bit Quantization Note

On KDE/KWin with `WaylandWpColorManagerV1` enabled, `#303841` (`rgb(48, 56, 65)`) sits between two 8-bit red steps on the forward curve:

| Stored Editor Background | `forward(R)` | Measured with KColorChooser | Error vs `#303841` |
|---|---|---|---|
| `#2C353F` (`44, 53, 63`) | `47.84` | `#2F3841` (`47, 56, 65`) | `(-1, 0, 0)` |
| `#2D353F` (`45, 53, 63`) | `48.74` | `#313941` (`49, 57, 65`) | `(+1, +1, 0)` |

This theme uses `#2C353F`, which yields the strictly closest integer 8-bit match (`#2F3841`).

---

## VS Code TextMate Parity Adjustments

Beyond direct rules from `Mariana.sublime-color-scheme`, the theme includes targeted scope overrides to handle differences between Sublime's `.sublime-syntax` grammars and VS Code's built-in TextMate grammars:

- **JS/TS method & function calls** (e.g. `.splice()`, `.push()`): `meta.function-call entity.name.function`, `meta.function-call.{js,ts,tsx,jsx} support.function`, `support.function.method`, `variable.function` → `blue` (`#669ACD` → `#6699CC`), upright — keeping declarations like `moveZeroes` / `findMin` in `blue5` (teal).
- **Python built-ins** (e.g. `len`, `min`, `list`, `int`): `support.function.builtin.python`, `meta.function-call.python support.function.builtin.python`, `support.type.python` → `blue`, italic.
- **Python `self` / `cls`**: `variable.language.special.{self,cls}.python` and `variable.parameter.function.language.special.{self,cls}.python` → `red` (`#ED5F66` → `#EC5F66`), italic.
- **Comments**: Upright `#A7ADBA` → `#A6ACB9` (`blue6`).
- **Bracket pair colorization**: Baked-in Mariana palette (`white3` first): `#D9DFEA`, `#C796C7`, `#9AC895`, `#FAC861`, `#F9AF57`, `#5FB5B5`, `#669ACD`, with unexpected brackets in `#ED5F66`.

*(Tip: Disable `editor.semanticHighlighting.enabled` for strict TextMate parity with Sublime Text.)*

---

## Installation

Package and install with `pnpm`:

```bash
pnpm dlx @vscode/vsce package --no-dependencies
code --install-extension sublime-theme-wayland-users-1.0.0.vsix --force
```

Then select **Mariana** under **Color Theme** (`Ctrl+K Ctrl+T`).
