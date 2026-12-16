# Windows Aero Glass

A [Windhawk](https://windhawk.net/) mod for Windows 11 that brings desktop blur and Aero reflections to Calculator, Settings, Windows Terminal and the Windows shell.

<p align="center">
  <img src="screenshots/calculator.jpg" width="28%" alt="Calculator in Standard mode with translucent keys over a green desktop wallpaper">
  <img src="screenshots/settings.jpg" width="67%" alt="Windows Update in Settings with the wallpaper visible through the navigation pane and update cards">
</p>

The screenshots show version **0.7.38** in light mode with [DWMBlurGlass](https://github.com/Maplespe/DWMBlurGlass) configured. The mod started with Calculator, which is why the source file and Windhawk ID are still named `calculator-glass`.

## Install

1. Install Windhawk on **Windows 11 x64** and turn on **Settings → Personalization → Colors → Transparency effects**.
2. Open [calculator-glass.wh.cpp](calculator-glass.wh.cpp) and copy the entire file, including the metadata at the top.
3. In Windhawk, open **Create a new mod**, replace the sample code with the file contents, then choose **Compile Mod** and enable it.
4. Open the mod’s **Settings** tab to choose the effects you want. Reopen any apps that were already running.

If you use another Windhawk Styler for Settings, Start or Notification Center, disable the overlapping Styler before testing. These mods use XAML diagnostics in the same processes.

## What changes

| Surface | Effect |
| --- | --- |
| Calculator | Glass behind the keypad and display, with optional desktop reflections and acrylic grain removal. |
| Settings | A whole-window backdrop with adjustable light-mode card opacity. |
| Windows Terminal | Glass across the title bar and tab row. Terminal profiles still control pane opacity. |
| Start | Desktop sampling where available, with native acrylic as a fallback. |
| Quick Settings | Glass behind the tiles and media controls. Checked tiles keep the Windows accent color. |
| Notification Center | Optional reflections and desktop sampling for notifications, the calendar and Focus. |

## Match your desktop

Leave **DWMBlurGlass config.ini** blank to use the mod’s own brush settings. To use your DWMBlurGlass colors and reflection texture, enter the full path to its `data\config.ini` file. The mod watches the file for changes. Calculator and Settings keep their own blur radii.

For the calendar and Focus panel, enable **Sample behind the window**, **Notification Center Aero reflection** and **Notification Center desktop sampling**. The calendar uses the same glass brush as Quick Settings.

**Calculator-style buttons** gives Quick Settings, Focus and notification actions the translucent fill of Calculator’s **%** and **CE** keys in light mode. Turn it off to keep native button styling without changing the backdrop.

## Credits and license

Adapted from [Windows 11 Settings Styler](https://github.com/ramensoftware/windhawk-mods/blob/main/mods/windows-11-settings-styler.wh.cpp) by [m417z](https://github.com/m417z). Distributed under the [GNU General Public License v3.0](LICENSE).
