# Windows Aero Glass

**Version 0.9.8** · Windows 11 x64 · [Windhawk](https://windhawk.net/)

Windows Aero Glass adds desktop blur and Aero reflections to Calculator, Settings and the Windows shell. It also adds glass to the Windows Terminal tab row. Three optional Windhawk Stylers handle the controls inside Settings, Start, Search and the notification panels.

<p align="center">
  <img src="screenshots/calculator.jpg" width="28%" alt="Calculator in Standard mode with translucent keys over green wallpaper">
  <img src="screenshots/settings.jpg" width="67%" alt="Windows Update with wallpaper visible through Settings navigation and cards">
</p>

These light-mode screenshots show 0.7.38 with [DWMBlurGlass](https://github.com/Maplespe/DWMBlurGlass). The project started with Calculator, so the source file and Windhawk ID still use `calculator-glass`.

## Install

1. Install Windhawk and enable **Settings → Personalization → Colors → Transparency effects**.
2. Copy the entire [calculator-glass.wh.cpp](calculator-glass.wh.cpp) file. In Windhawk, choose **Create a new mod**, replace the sample code, compile it and enable it.
3. For the keypad styling and reflection settings used here, import [windows-aero-glass.json](windows-aero-glass.json) into **Windows Aero Glass**. This step is optional. Save your existing settings first. Importing a full preset replaces them.
4. If you use DWMBlurGlass, set **DWMBlurGlass config.ini** to the full path of your `data\config.ini` file **after** importing. The preset leaves this path blank. Enable reflections in DWMBlurGlass to use its texture.
5. Install the optional Stylers below for the surfaces you want. Reopen the affected apps or panels after applying settings.

## Which preset goes where?

Open the corresponding mod’s **Advanced** tab in Windhawk, back up its current settings, then paste the JSON into its settings editor and save. Each file belongs to one mod. The official Stylers work without source changes.

| Windhawk mod | Settings file | What it controls |
| --- | --- | --- |
| Windows Aero Glass | [windows-aero-glass.json](windows-aero-glass.json) | Calculator keys and navigation pane, app backdrops, Terminal tab row, tint sync and reflections |
| [Windows 11 Settings Styler](https://windhawk.net/mods/windows-11-settings-styler) | [settings-glass.json](settings-glass.json) | Navigation, page backgrounds, cards, input fields and popups |
| [Windows 11 Start Menu Styler](https://windhawk.net/mods/windows-11-start-menu-styler) | [start-search-glass.json](start-search-glass.json) | Start, account and Power flyouts, context menus, category folders, Search and the results preview |
| [Windows 11 Notification Center Styler](https://windhawk.net/mods/windows-11-notification-center-styler) | [notification-center-glass.json](notification-center-glass.json) | Notifications, Calendar, Focus, Quick Settings, media controls and taskbar jump lists |

The presets were tested with Settings Styler 1.2.1, Start Menu Styler 1.8 and Notification Center Styler 1.8. The Stylers own the XAML diagnostics connection in their respective processes. Windows Aero Glass supplies backdrops, updates dynamic brushes and reads DWMBlurGlass colors. Keep **Windows Settings backdrop** and **Start menu backdrop** enabled when using those presets.

**Upgrading from 0.8.8 or earlier?** Save your settings and update Windows Aero Glass before enabling Settings Styler and Start Menu Styler. If you roll back to 0.8.8, disable those two Stylers first and restore the settings saved for that version.

## Adjust the appearance

### Calculator

Open **Windows Aero Glass → Settings** and look for **Calculator (light)**. Use `#AARRGGBB` to specify opacity and color, or `#RRGGBB` for an opaque color. For example, `#88FFFFFF` is white at roughly 53% opacity. Adjust the first two digits to change opacity while keeping the hue.

| Light-mode keys | Resting | Hover | Pressed |
| --- | --- | --- | --- |
| Numbers | `#88FFFFFF` | `#C4FFFFFF` | `#62FFFFFF` |
| Operators and functions | `#66FFFFFF` | `#ACFFFFFF` | `#46FFFFFF` |
| Equals | `#A6FFFFFF` | `#DAFFFFFF` | `#78FFFFFF` |

**Key outlines** defaults to pale white (`#32FFFFFF`). Set it to `#00FFFFFF` for transparent edges. **History panel** controls the fill on the compact History popup and the docked History column. Reopen Calculator after changing the app theme. Dark mode uses a separate built-in palette.

### Settings, Start and Terminal

- **Settings** uses `AeroSettingsCard@Light` and `AeroSettingsCard@Dark` in Settings Styler. The light fill defaults to `#52FFFFFF` (32% white).
- **Start and Search** use a shared `AeroStartMenuTint` for profile, Power and context menus. Hover and selection fills use half their usual opacity. The Start preset includes JavaScript that styles the web-based Search preview and result highlights. It respects forced colors.
- **Windows Terminal** uses glass behind the title bar and tabs. Each Terminal profile still controls its own pane opacity.

### Notifications and jump lists

**Sync Notification Center Styler tint** updates `AeroNCPanel` and `AeroNCJump` with the active light and dark colors from DWMBlurGlass. The Styler preset uses a blur amount of 36 for panels and 33 for jump lists. Without a configuration path, the preset uses its own tints.

**Aero reflections on shell panels** applies the DWMBlurGlass texture to Notifications, Calendar, Quick Settings and media controls. Jump lists use a single blurred background without a reflection layer.

**Repair collapsed pinned folders in taskbar jump lists** restores the width of pinned rows that Windows sometimes collapses. It works independently of tint sync.

**Dismiss jump list content and glass together** keeps the opening animation and hides the list immediately on dismissal. If the pointer starts on the taskbar and moves at least 36 logical pixels along it for 40 ms, the mod hides the list early to avoid a transparent frame when switching to a thumbnail preview. If Windows keeps the list open, the mod restores it after 700 ms. Turn this setting off for the native closing animation. The blur can disappear before that animation finishes.

## Desktop and File Explorer

Install [Aero Explorer Menus](https://github.com/stephenrblake/aero-explorer-menus) for desktop and File Explorer right-click menus. Its **Show menu border** switch controls the outline. Set the same DWMBlurGlass configuration path in both mods to share the tint.

For the Explorer window, import the [Explorer Glass preset](https://github.com/stephenrblake/aero-explorer-menus/blob/main/explorer-glass.json) into [Windows 11 File Explorer Styler](https://windhawk.net/mods/windows-11-file-explorer-styler). The menu mod and File Explorer Styler can run together. Taskbar and Win+X styling are separate from these presets.

## Credits and license

Adapted from [Windows 11 Settings Styler](https://github.com/ramensoftware/windhawk-mods/blob/main/mods/windows-11-settings-styler.wh.cpp) by [m417z](https://github.com/m417z). Distributed under the [GNU General Public License v3](LICENSE).
