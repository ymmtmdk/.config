# Kimbie Theme Setup

This document defines the configuration for a consistent **Kimbie Dark** and **Kimbie Light** environment across terminal tools and editors.

## Source of Truth
The primary sources of truth for color values are the theme files:
- **Kimbie Dark (Built-in)**: `/Applications/Antigravity IDE.app/Contents/Resources/app/extensions/theme-kimbie-dark/themes/kimbie-dark-color-theme.json`
- **Kimbie Light (Custom)**: `~/.config/theme-kimbie-light/themes/kimbie-light-color-theme.json`

## Color Palettes

### 1. Kimbie Dark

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

### 2. Kimbie Light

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

---

## Tool Configurations

### 1. VS Code / Antigravity IDE (Managed via link.rb)
- **Theme Source**: `~/.config/theme-kimbie-light`
- **Installation**: Run `ruby ~/.config/link.rb` to automatically link the settings and the Kimbie Light theme extension to your editors.
- **Enabled Paths**:
  - `~/.vscode/extensions/custom.theme-kimbie-light-1.0.0`
  - `~/.antigravity-ide/extensions/custom.theme-kimbie-light-1.0.0`
  - `~/.antigravity/extensions/custom.theme-kimbie-light-1.0.0`

### 2. iTerm2 (Managed in Git)
- **Profile File**: `~/.config/iterm2/DynamicProfiles/KimbieDark.json` (Symlinked to `~/Library/Application Support/iTerm2/DynamicProfiles/`)
- **Global Settings**: `~/.config/iterm2/com.googlecode.iterm2.plist` (Converted to XML for better diffs)
- **Git Management**: 
    - Settings are automatically saved to the repo's `.plist` when iTerm2 is configured to "Load preferences from a custom folder".
    - The Dynamic Profile JSON allows for easy color adjustments directly in the repo.
- **Visibility Fixes**:
    - **ANSI 7 (White)** is set to `#CCCCCC` to ensure "Dim" text (like headers in `gh run list`) remains visible.
    - **Bold Color** is set to `#e3b583` to differentiate emphasized text from the background.
    - **ANSI 0/8 (Black)** use the Line Highlight/Comment colors to avoid being invisible against the background.

### 3. Neovim (Custom Lua)
- **File**: `~/.config/nvim/lua/plugins/kimbie_dark.lua`
- **Implementation**: A manual highlight setup using Lua to ensure exact color fidelity and **background transparency**.
- **Transparency**: `Normal`, `SignColumn`, `LineNr`, and other UI elements have `bg = "NONE"` to inherit the terminal's background.

### 4. Fish Shell (Universal Variables)
- **Mechanism**: Colors are stored as universal variables (`set -Ux`).
- **Sync**: The `fish_color_*` variables are manually mapped to the syntax colors listed above. The `base16-fish-shell` plugin was used for initialization but removed to keep the config clean; the variables persist.

### 5. Starship (Prompt)
- **File**: `~/.config/starship.toml`
- **Design**:
    - Segment backgrounds are mapped to UI colors (Sidebar/Status Bar BG).
    - Success/Error symbols use the String (Green) and Variable (Red) hex codes.

---

## Setup on New Environment

After cloning this repository, follow these steps to restore the environment:

### 1. Link Settings & Extensions
Run the setup script to symlink VS Code / Antigravity IDE configuration and custom themes:
```bash
ruby ~/.config/link.rb
```

### 2. Link Dynamic Profile
Run the following command to link the profile from the repo to iTerm2's search path:
```bash
mkdir -p ~/Library/Application\ Support/iTerm2/DynamicProfiles
ln -sf ~/.config/iterm2/DynamicProfiles/KimbieDark.json ~/Library/Application\ Support/iTerm2/DynamicProfiles/KimbieDark.json
```

### 3. Load Global Preferences
1. Open iTerm2.
2. Go to **Settings (Cmd + ,) > General**.
3. In the **Preferences** section:
    - Check **"Load preferences from a custom folder or URL"**.
    - Click **Browse** and select `~/.config/iterm2/`.
    - Check **"Save changes to folder when iTerm2 quits"**.
4. Restart iTerm2.

### 4. Set Default Profile
1. Go to **Settings > Profiles**.
2. Select **"Kimbie Dark"** from the list.
3. Click **Other Actions... > Set as Default**.

---

## Maintenance
To adjust the theme, reference the hex codes in the tables above and update the respective config files. For Neovim, all colors are defined in a single table at the top of the `kimbie_dark.lua` file.
