# Kimbie Theme Setup

This document defines the configuration for a consistent **Kimbie Light** (and Kimbie Dark) environment across terminal tools and editors.

## Source of Truth
The primary sources of truth for color values are the theme files:
- **Kimbie Light (Custom)**: `~/.config/theme-kimbie-light/themes/kimbie-light-color-theme.json`
- **Kimbie Dark (Built-in)**: `/Applications/Antigravity IDE.app/Contents/Resources/app/extensions/theme-kimbie-dark/themes/kimbie-dark-color-theme.json`

## Color Palettes

### 1. Kimbie Light (Primary - High Contrast Visibility)

| Category | Element | Hex Code | Description |
| :--- | :--- | :--- | :--- |
| **Core** | Editor Background | `#fbebd4` | Pale Beige |
| | Editor Foreground | `#4a3319` | Dark Cocoa Brown (Enhanced Contrast) |
| **UI** | Sidebar Background | `#f2e0c9` | Medium Beige |
| | Status Bar Background| `#e4c6a5` | Darker Beige |
| | Highlight Foreground | `#f06431` | Accent Orange |
| | Selection Background | `#e4c6a5` | Selection Beige |
| | Line Highlight | `#e4c6a566` | Semi-transparent Beige |
| **Syntax** | Keywords | `#98676a` | Muted Red/Pink |
| | Variables | `#dc3958` | Bright Red |
| | Functions | `#8ab1b0` | Blue-Green/Cyan |
| | Classes / Types | `#f06431` | Orange |
| | Strings | `#889b4a` | Olive/Green |
| | Numbers / Constants | `#f79a32` | Yellow/Orange |
| | Comments | `#a57a4c` | Light Brown |

### 2. Kimbie Dark

| Category | Element | Hex Code | Description |
| :--- | :--- | :--- | :--- |
| **Core** | Editor Background | `#221a0f` | Dark Brown |
| | Editor Foreground | `#d3af86` | Light Beige |
| **UI** | Sidebar Background | `#362712` | Medium Brown |
| | Status Bar Background| `#423523` | Darker Brown |
| | Menu Foreground | `#CCCCCC` | Bright Grey (used for ANSI 7/White) |
| | Highlight Foreground | `#e3b583` | Bright Beige (used for Bold/ANSI 15) |
| | Selection Background | `#84613d` | Bright Brown |
| | Line Highlight | `#5e452b` | Intermediate Brown |
| **Syntax** | Keywords | `#98676a` | Muted Red/Pink |
| | Variables | `#dc3958` | Bright Red |
| | Functions | `#8ab1b0` | Blue-Green/Cyan |
| | Classes / Types | `#f06431` | Orange |
| | Strings | `#889b4a` | Olive/Green |
| | Numbers / Constants | `#f79a32` | Yellow/Orange |
| | Comments | `#a57a4c` | Light Brown |

---

## Tool Configurations

### 1. VS Code / Antigravity IDE (Managed via link.rb)
- **Theme Source**: `~/.config/theme-kimbie-light`
- **Installation**: Run `ruby ~/.config/link.rb` to automatically link the settings and the Kimbie Light theme extension to your editors.
- **Enabled Paths**:
  - `~/.vscode/extensions/custom.theme-kimbie-light-1.0.0`
  - `~/.antigravity-ide/extensions/custom.theme-kimbie-light-1.0.0`
  - `~/.antigravity/extensions/custom.theme-kimbie-light-1.0.0`

### 2. iTerm2 (Managed in Git via Dynamic Profiles)
- **Profile Files**: 
    - `~/.config/iterm2/DynamicProfiles/KimbieLight.json` (Symlinked to `~/Library/Application Support/iTerm2/DynamicProfiles/`)
    - `~/.config/iterm2/DynamicProfiles/KimbieDark.json` (Symlinked to `~/Library/Application Support/iTerm2/DynamicProfiles/`)
- **Global Settings**: `~/.config/iterm2/com.googlecode.iterm2.plist`
- **Visibility Fixes (Light Mode)**:
    - **ANSI 0 (Black)** is set to `#221a0f` (dark brown) to ensure high contrast for standard text.
    - **ANSI 7 (White)** is set to `#ebd4b9` (light beige) for TUI inverted background blocks.
    - **Foreground** is set to `#4a3319` (dark cocoa brown) to satisfy WCAG contrast ratio guidelines (>= 4.5:1).
    - **Bold Color** is set to `#d22644` (strong red-orange) for clear emphasis.

### 3. Neovim (Custom Lua)
- **File**: `~/.config/nvim/lua/plugins/kimbie_light.lua`
- **Implementation**: Background is set to `light` (`vim.o.background = "light"`). Custom highlights are manually applied using the Kimbie Light palette to ensure background transparency and color fidelity.
- Note: The Dark version (`kimbie_dark.lua`) is disabled by renaming it with a `.disabled` extension.

### 4. Fish Shell (Universal Variables)
- **Mechanism**: Colors are stored as universal variables (`set -Ux`).
- **Sync**: The `fish_color_*` variables in `~/.config/fish/fish_variables` are updated to match the Kimbie Light palette.

### 5. Starship (Prompt)
- **File**: `~/.config/starship.toml`
- **Design**:
    - Segment backgrounds are mapped to Kimbie Light UI colors (Sidebar/Status Bar BG).
    - Text color is set to `#84613d` (dark brown) for readability.

---

## Setup on New Environment

After cloning this repository, follow these steps to restore the environment:

### 1. Link Settings & Extensions
Run the setup script to symlink VS Code / Antigravity IDE configuration and custom themes:
```bash
ruby ~/.config/link.rb
```

### 2. Load Global Preferences for iTerm2
1. Open iTerm2.
2. Go to **Settings (Cmd + ,) > General**.
3. In the **Preferences** section:
    - Check **"Load preferences from a custom folder or URL"**.
    - Click **Browse** and select `~/.config/iterm2/`.
    - Check **"Save changes to folder when iTerm2 quits"**.
4. Restart iTerm2.

### 3. Set Default Profile in iTerm2
1. Go to **Settings > Profiles**.
2. Select **"Kimbie Light"** from the list.
3. Click **Other Actions... > Set as Default**.
