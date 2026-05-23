# Kimbie Theme Setup (Hybrid Configuration)

This document defines the configuration for a consistent hybrid environment where the **IDE** uses **Kimbie Light** and the **Terminal** tools use **Kimbie Dark**.

## Source of Truth
The primary sources of truth for color values are the theme files:
- **IDE (Kimbie Light - Custom)**: `~/.config/theme-kimbie-light/themes/kimbie-light-color-theme.json`
- **Terminal (Kimbie Dark - Built-in)**: `/Applications/Antigravity IDE.app/Contents/Resources/app/extensions/theme-kimbie-dark/themes/kimbie-dark-color-theme.json`

## Color Palettes

### 1. Kimbie Light (IDE / Editor Only)

| Category | Element | Hex Code | Description |
| :--- | :--- | :--- | :--- |
| **Core** | Editor Background | `#fbebd4` | Pale Beige |
| | Editor Foreground | `#84613d` | Dark Brown |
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

### 2. Kimbie Dark (Terminal / iTerm2 / Neovim)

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

### 1. VS Code / Antigravity IDE (Kimbie Light Theme)
- **Theme Source**: `~/.config/theme-kimbie-light`
- **Installation**: Run `ruby ~/.config/link.rb` to automatically link the settings and the Kimbie Light theme extension to your editors.
- **Enabled Paths**:
  - `~/.vscode/extensions/custom.theme-kimbie-light-1.0.0`
  - `~/.antigravity-ide/extensions/custom.theme-kimbie-light-1.0.0`
  - `~/.antigravity/extensions/custom.theme-kimbie-light-1.0.0`

### 2. iTerm2 (Kimbie Dark Theme)
- **Profile File**: `~/.config/iterm2/DynamicProfiles/KimbieDark.json` (Symlinked to `~/Library/Application Support/iTerm2/DynamicProfiles/`)
- **Global Settings**: `~/.config/iterm2/com.googlecode.iterm2.plist`
- **Visibility Fixes**:
    - **ANSI 7 (White)** is set to `#CCCCCC` to ensure "Dim" text remains visible.
    - **Bold Color** is set to `#e3b583` to differentiate emphasized text.
    - **ANSI 0/8 (Black)** use the Line Highlight/Comment colors to avoid being invisible against the background.

### 3. Neovim (Kimbie Dark Theme)
- **File**: `~/.config/nvim/lua/plugins/kimbie_dark.lua`
- **Implementation**: Background is set to `dark` (`vim.o.background = "dark"`). Custom highlights are manually applied using the Kimbie Dark palette to ensure background transparency and color fidelity.

### 4. Fish Shell (Kimbie Dark Theme)
- **Mechanism**: Colors are stored as universal variables.
- **Sync**: The `fish_color_*` variables in `~/.config/fish/fish_variables` are updated to match the Kimbie Dark palette.

### 5. Starship (Kimbie Dark Theme)
- **File**: `~/.config/starship.toml`
- **Design**: Segment backgrounds are mapped to Kimbie Dark UI colors (Sidebar/Status Bar BG).

---

## Setup on New Environment

After cloning this repository, follow these steps to restore the environment:

### 1. Link Settings & Extensions
Run the setup script to symlink VS Code / Antigravity IDE configuration and custom themes:
```bash
ruby ~/.config/link.rb
```

### 2. Set Default Profile in iTerm2
1. Open iTerm2.
2. Go to **Settings > Profiles**.
3. Select **"Kimbie Dark"** from the list.
4. Click **Other Actions... > Set as Default**.
