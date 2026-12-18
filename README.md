# Windows Aero Glass

**Version 0.9.20** · Windows 11 x64 · [Windhawk](https://windhawk.net/)

Windows Aero Glass adds desktop blur and Aero reflections to Calculator, Settings and the Windows shell. It also adds glass to the Windows Terminal tab row. Optional Windhawk Styler presets cover Settings, Start, Search, notification panels and Task View.

<p align="center">
  <img src="screenshots/calculator.jpg" width="28%" alt="Calculator in Standard mode with translucent keys over green wallpaper">
  <img src="screenshots/settings.jpg" width="67%" alt="Windows Update with wallpaper visible through Settings navigation and cards">
</p>

These light-mode screenshots show 0.7.38 with [DWMBlurGlass](https://github.com/Maplespe/DWMBlurGlass). The project started with Calculator, so the source file and Windhawk ID still use `calculator-glass`.

## Standalone Start and Search glass in 0.9.20

Install [Windows 11 Start Menu Styler](https://windhawk.net/mods/windows-11-start-menu-styler), save a copy of its settings and import [start-search-glass.json](start-search-glass.json) in **Advanced**. Enable **Transparency effects** in Windows. Both panels use WindhawkBlur with noise disabled. Neither requires Windows Aero Glass or DWMBlurGlass.

For Aero tint and reflections, update Windows Aero Glass to 0.9.20 or later **before** importing this preset. Keep **Start menu backdrop** and **Sample behind the window** enabled. The Aero backdrop temporarily overrides the preset on the same surfaces. Turn **Start menu backdrop** off to return both panels to the standalone appearance. Reopen each panel after changing modes.

## Standalone Settings glass in 0.9.19

For Settings alone, install [Windows 11 Settings Styler](https://windhawk.net/mods/windows-11-settings-styler), save a copy of its current settings and import [settings-glass.json](settings-glass.json) in **Advanced**. Enable **Transparency effects** in Windows and reopen Settings. Native acrylic blurs the desktop while the window is active and can switch to a solid theme color when it loses focus.

For the Aero appearance, install Windows Aero Glass 0.9.19 or later with **Windows Settings backdrop** enabled. The same preset works in both modes. Windows Aero Glass hides the preset’s acrylic while it supplies the window background and restores it on unload. Existing Aero users should update the mod before importing the new preset. Keep your existing DWMBlurGlass path and blur settings.

## Changes in 0.9.18

**Match DWMBlurGlass blur in Calculator and Settings** is enabled by default for the main app backgrounds. With desktop sampling enabled, CustomBlur adds `sqrt(max(0, customBlurAmount² − 30²))` to account for the blur Windows already applies. A value of 36 adds about 19.9. Values below 30 cannot reduce the existing host blur. The global slider scales both stages. With desktop sampling disabled, the brush uses the custom amount directly.

Turn matching off to set **Calculator and Settings additional blur** from 0 to 50. This also controls the fallback when CustomBlur is unavailable. Zero restores the previous preset’s blur. Tint, reflections, Calculator keys and the History and Memory animation have separate settings.

## Changes in 0.9.17

- **Calculator** now gives History and Memory the same sliding panel. The preset keeps both opaque in light mode and leaves full-window blur off. Key outlines disappear on hover and stay consistent when either panel opens.
- **Settings** uses the same tint for expanded and collapsed cards. The updated preset clears overlapping fills inside expanded rows, including the display list under **Accessibility → Magnifier → Zoom level**.
- **Task View** has an optional [Taskbar Styler preset](#task-view) with separate controls for window card blur and tint.

If you already use 0.9.8, update the mod source and reimport the Windows Aero Glass and Settings Styler presets to get these changes. You can keep your existing Start Menu Styler and Notification Center Styler presets.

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
| [Windows 11 Settings Styler](https://windhawk.net/mods/windows-11-settings-styler) | [settings-glass.json](settings-glass.json) | Standalone acrylic, navigation, cards, input fields and popups |
| [Windows 11 Start Menu Styler](https://windhawk.net/mods/windows-11-start-menu-styler) | [start-search-glass.json](start-search-glass.json) | Start, account and Power flyouts, context menus, category folders, Search and the results preview |
| [Windows 11 Notification Center Styler](https://windhawk.net/mods/windows-11-notification-center-styler) | [notification-center-glass.json](notification-center-glass.json) | Notifications, Calendar, Focus, Quick Settings, media controls and taskbar jump lists |

The presets were tested with Settings Styler 1.2.1, Start Menu Styler 1.8 and Notification Center Styler 1.8. The Stylers own the XAML diagnostics connection in their respective processes. Windows Aero Glass supplies backdrops, updates dynamic brushes and reads DWMBlurGlass colors. **Start menu backdrop** and **Windows Settings backdrop** independently control Aero integration for the two standalone presets.

**Upgrading from 0.8.8 or earlier?** Save your settings and update Windows Aero Glass before enabling Settings Styler and Start Menu Styler. If you roll back to 0.8.8, disable those two Stylers first and restore the settings saved for that version.

## Adjust the appearance

### Calculator

Open **Windows Aero Glass → Settings** and look for **Calculator (light)**. Use `#AARRGGBB` to specify opacity and color, or `#RRGGBB` for an opaque color. For example, `#88FFFFFF` is white at roughly 53% opacity. Adjust the first two digits to change opacity while keeping the hue.

| Light-mode keys | Resting | Hover | Pressed |
| --- | --- | --- | --- |
| Numbers | `#88FFFFFF` | `#C4FFFFFF` | `#62FFFFFF` |
| Operators and functions | `#66FFFFFF` | `#ACFFFFFF` | `#46FFFFFF` |
| Equals | `#A6FFFFFF` | `#DAFFFFFF` | `#78FFFFFF` |

**Key outlines** defaults to pale white (`#32FFFFFF`). Set it to `#00FFFFFF` for transparent edges. The Equals symbol is black in light mode. Dark mode uses a separate built-in palette. Reopen Calculator after changing the app theme.

#### History and Memory

With Windows animations enabled, the compact panels slide up over 260 ms and down over 180 ms. They keep the same opacity throughout the slide.

| Windhawk setting | Effect |
| --- | --- |
| History and Memory panel | Sets the light-mode fill for both compact and docked panels. The preset uses opaque white (`#FFFFFFFF`). The built-in default is translucent (`#88FFFFFF`). |
| Use menu acrylic for History and Memory | Gives the compact panels the same acrylic as the hamburger menu. |
| Calculator History and Memory blur amount | Blurs Calculator behind the sliding panel. Set it from 0 to 60. At 0, the keypad stays sharp. Higher values follow the panel’s motion. |

### Task View

The optional [Task View preset](task-view-glass.json) uses [Windows 11 Taskbar Styler](https://windhawk.net/mods/windows-11-taskbar-styler). Keep [Apply-TaskViewGlass.ps1](Apply-TaskViewGlass.ps1) and the JSON file in the same directory. The script merges Task View rules into your existing taskbar settings and saves a backup before writing changes.

From that directory, run these commands in PowerShell. The first previews the changes. The second applies them. Both examples skip the optional reflection image.

```powershell
.\Apply-TaskViewGlass.ps1 -Preview -Reflection ''
.\Apply-TaskViewGlass.ps1 -Reflection ''
```

To add a reflection, pass the path to your own PNG with `-Reflection`. Use `-CardBlur` and `-CardTintPercent` to adjust window cards independently of the background. Both accept values from 0 to 100.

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

Install [Translucent Windows 11 Context Menus](https://github.com/stephenrblake/translucent-win11-context-menus) for desktop and File Explorer right-click menus. In Windhawk, open **Aero Explorer Menus** and use **Show menu border** to control the outline. Set the same DWMBlurGlass configuration path in both mods to share the tint.

| Desktop right-click menu | File Explorer folder menu |
| :---: | :---: |
| ![Desktop menu over bamboo wallpaper](https://raw.githubusercontent.com/stephenrblake/translucent-win11-context-menus/main/screenshots/desktop.png) | ![Explorer command strip and folder actions on a shared glass background](https://raw.githubusercontent.com/stephenrblake/translucent-win11-context-menus/main/screenshots/explorer.png) |

For the Explorer window, import the [Explorer Glass preset](https://github.com/stephenrblake/translucent-win11-context-menus/blob/main/explorer-glass.json) into [Windows 11 File Explorer Styler](https://windhawk.net/mods/windows-11-file-explorer-styler). The menu mod and File Explorer Styler can run together. Taskbar and Win+X styling are separate from these presets.

## Credits and license

Adapted from [Windows 11 Settings Styler](https://github.com/ramensoftware/windhawk-mods/blob/main/mods/windows-11-settings-styler.wh.cpp) by [m417z](https://github.com/m417z). Distributed under the [GNU General Public License v3](LICENSE).
