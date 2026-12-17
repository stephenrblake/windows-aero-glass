# Install the preset or update its shared reflection and glass. Use -Preview to
# export and validate the merged JSON without changing the running mod.
[CmdletBinding()]
param(
    [switch]$Preview,
    [switch]$Reload,
    [string]$Reflection = "$env:USERPROFILE\Pictures\AeroPeek.png",
    [string]$OutputDirectory = "$env:TEMP\WindowsAeroGlass",
    [string]$WindhawkCli = "$env:ProgramFiles\Windhawk\windhawk-cli.exe",
    [ValidateRange(0, 100)][int]$CardBlur,
    [switch]$NoCardTint,
    [ValidateRange(0, 100)][int]$CardTintPercent
)
$ErrorActionPreference = 'Stop'
$mod = 'windows-11-taskbar-styler'

function Invoke-StylerCommand([string[]]$Arguments, [switch]$ModCommand) {
    if (!$ModCommand) { $Arguments = @('settings') + $Arguments }
    $json = & $WindhawkCli mod @Arguments --json
    $result = $json | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0 -or !$result.success) {
        throw "Windhawk could not complete $($Arguments[0]). $($result.error.message)"
    }
    return $result.data
}

function Get-StylerHosts {
    # Check the module in this desktop session. A registry read alone can't
    # distinguish a new instance from the one still drawing the old style.
    $session = (Get-Process -Id $PID).SessionId
    foreach ($process in Get-Process -Name explorer -ErrorAction SilentlyContinue) {
        if ($process.SessionId -ne $session) { continue }
        try {
            if ($process.Modules.ModuleName -like 'windows-11-taskbar-styler_*.dll') {
                $process.Id
            }
        } catch { Write-Verbose "Cannot check Explorer process $($process.Id)." }
    }
}

function Restart-TaskbarStyler {
    $config = (Invoke-StylerCommand @('config', 'get', $mod) -ModCommand).config
    if ($config.disabled -ne $false) {
        throw 'Taskbar Styler is not enabled. Its enabled state was left unchanged.'
    }
    $hostsBefore = @(Get-StylerHosts)
    $unloaded = $false
    try {
        $null = Invoke-StylerCommand @('disable', $mod) -ModCommand
        Start-Sleep -Milliseconds 1200
        if ($hostsBefore.Count) {
            for ($i = 0; $i -lt 30; $i++) {
                if (!@(Get-StylerHosts).Count) { $unloaded = $true; break }
                Start-Sleep -Milliseconds 200
            }
        }
    } finally {
        # Always restore the enabled state, even if the module check fails.
        $null = Invoke-StylerCommand @('enable', $mod) -ModCommand
    }
    if (!$unloaded) {
        Write-Warning 'Taskbar Styler was re-enabled, but its unload could not be verified in Explorer.'
        return
    }
    for ($i = 0; $i -lt 40; $i++) {
        $loaded = @(Get-StylerHosts)
        if ($loaded.Count) {
            Write-Output "Verified Taskbar Styler unloaded and reloaded in Explorer (PID $($loaded -join ', '))."
            return
        }
        Start-Sleep -Milliseconds 200
    }
    Write-Warning 'Taskbar Styler is enabled but its DLL has not reappeared in Explorer.'
}

$utf8 = [Text.UTF8Encoding]::new($false)
$oldEncoding = [Console]::OutputEncoding
try {
    [Console]::OutputEncoding = $utf8
    $before = (Invoke-StylerCommand @('get', $mod)).settings
    $settings = [ordered]@{}
    $next = @{controlStyles = 0; themeResourceVariables = 0}
    $targets = @{}
    $installed = $false
    foreach ($item in $before.PSObject.Properties) {
        if ($item.Value -match '^AeroViewTint@') { $installed = $true }
        if ($item.Name -match '^controlStyles\[(\d+)\]\.target$') {
            $targets[$item.Value] = [int]$Matches[1]
        }
        $settings.Add($item.Name, $item.Value)
        if ($item.Name -match '^(controlStyles|themeResourceVariables)\[(\d+)\]') {
            $group = $Matches[1]
            $next[$group] = [Math]::Max($next[$group], 1 + [int]$Matches[2])
        }
    }

    $preset = Get-Content -LiteralPath "$PSScriptRoot\task-view-glass.json" -Encoding UTF8 -Raw | ConvertFrom-Json
    # A single brush replaces each card's tint. The shared blur, reflection
    # and theme colors stay independent of these optional card adjustments.
    foreach ($style in $preset.PSObject.Properties) {
        if ($style.Name -notmatch '^controlStyles\[(2|6|8)\]\.styles' -or
            $style.Value -notlike 'Background*:=<WindhawkBlur *') { continue }
        if ($PSBoundParameters.ContainsKey('CardBlur')) {
            $style.Value = $style.Value -replace 'BlurAmount="[0-9]+"', ('BlurAmount="{0}"' -f $CardBlur)
        }
        if ($NoCardTint -or $PSBoundParameters.ContainsKey('CardTintPercent')) {
            $opacity = if ($NoCardTint) { '0' } else { ($CardTintPercent / 100.0).ToString([cultureinfo]::InvariantCulture) }
            $style.Value = $style.Value -replace 'TintOpacity="[0-9.]+"', ('TintOpacity="{0}"' -f $opacity)
        }
    }
    if ($Reflection -and (Test-Path -LiteralPath $Reflection -PathType Leaf)) {
        $uri = [Uri]::new((Get-Item -LiteralPath $Reflection).FullName)
        $source = [Security.SecurityElement]::Escape($uri.AbsoluteUri)
        # This empty Border spans both Task View rows. OuterBorderEdge keeps
        # the blur under its entire surface, leaving the border brush free to
        # draw one image across its measured width, behind the preview cards.
        $preset.'controlStyles[0].styles[3]' = 'BorderThickness={{AeroViewBackdropWidth}},0,0,0'
        $preset.'controlStyles[0].styles[4]' = 'BorderBrush:=<ImageBrush ImageSource="{0}" Stretch="Fill" Opacity="1"/>' -f $source
    } elseif ($Reflection) {
        throw "Reflection file missing at $Reflection. Specify -Reflection with the path to AeroPeek.png."
    }

    # Match by selector so unrelated styles keep their indices.
    $updates = @{}
    if ($installed) {
        $freeIndex = $next.controlStyles
        foreach ($n in 0, 1, 2, 4, 6, 8, 11, 12) {
            $target = $preset."controlStyles[$n].target"
            if ($targets.ContainsKey($target)) {
                $updates[$n] = $targets[$target]
            } elseif ($n -eq 1 -and $targets.ContainsKey('Grid#RootGridElement > * > Border#VirtualDesktopBarBackground')) {
                $updates[$n] = $targets['Grid#RootGridElement > * > Border#VirtualDesktopBarBackground']
            } elseif ($n -in 11, 12) {
                $updates[$n] = $freeIndex
                $freeIndex++
            } else {
                throw "Cannot identify the installed Task View rule for $target"
            }
        }
    }
    $changes = @{}
    foreach ($item in $preset.PSObject.Properties) {
        if ($item.Name -notmatch '^(controlStyles|themeResourceVariables)\[(\d+)\](.*)$') {
            throw "Unexpected preset key $($item.Name)"
        }
        $group = $Matches[1]
        $n = [int]$Matches[2]
        $suffix = $Matches[3]
        $index = $next[$group] + $n
        if ($installed) {
            if ($group -ne 'controlStyles' -or !$updates.ContainsKey($n)) { continue }
            $index = $updates[$n]
            # Preserve the frame geometry, hover outlines and focus treatment.
            if ($n -eq 2 -and $suffix -notin '.styles[2]', '.styles[3]', '.styles[4]', '.styles[6]', '.styles[7]', '.styles[8]') { continue }
            if ($n -in 6, 8 -and $suffix -in '.styles[0]', '.styles[1]') { continue }
            if ($n -eq 4 -and $suffix -ne '.styles[0]') { continue }
        }
        $key = "$group[$index]$suffix"
        if ($settings[$key] -cne $item.Value) {
            $changes[$key] = $item.Value
            $settings[$key] = $item.Value
        }
    }
    # The old image ended at the bottom of the window list, creating a seam.
    $listTarget = 'Grid#RootGridElement > WindowsInternal.ComposableShell.Experiences.Switcher.SwitchItemList#SwitchItemListControl'
    if ($installed -and $targets.ContainsKey($listTarget)) {
        $key = "controlStyles[$($targets[$listTarget])].styles[0]"
        if ($settings[$key] -like 'Background:=<ImageBrush ImageSource="*" Stretch="Fill" Opacity="1"/>') {
            $settings[$key] = 'Background=Transparent'
            $changes[$key] = $settings[$key]
        }
    }
    if (!$changes.Count) {
        Write-Output 'The stored settings already match the preset.'
        if ($Reload -and !$Preview) { Restart-TaskbarStyler }
        return
    }

    $folder = [IO.Directory]::CreateDirectory($OutputDirectory).FullName
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss-fff'
    $backup = Join-Path $folder "TaskbarStyler-before-$stamp.json"
    $merged = Join-Path $folder "TaskbarStyler-Aero-$stamp.json"
    [IO.File]::WriteAllText($backup, ($before | ConvertTo-Json -Depth 5), $utf8)
    [IO.File]::WriteAllText($merged, ($settings | ConvertTo-Json -Depth 5), $utf8)
    Write-Output "Backup saved to $backup"
    Write-Output "Merged settings saved to $merged"

    $check = Invoke-StylerCommand @('write', $mod, $merged, '--dry-run')
    if ($check.changes.Count -ne $changes.Count) { throw 'Settings changed during validation. Nothing was written.' }
    foreach ($change in $check.changes) {
        if (!$changes.ContainsKey($change.key) -or $changes[$change.key] -cne $change.value -or
            $change.previousValue -cne $before.($change.key)) {
            throw "Unexpected change to $($change.key). Nothing was written."
        }
    }
    Write-Output "Windhawk validated $($changes.Count) settings changes."
    if (!$Preview) {
        $null = Invoke-StylerCommand @('write', $mod, $merged)
        $verify = Invoke-StylerCommand @('write', $mod, $merged, '--dry-run')
        if ($verify.changes.Count) { throw "Settings verification failed. Backup saved to $backup" }
        Write-Output 'Verified the saved Task View settings.'
        if ($Reload) { Restart-TaskbarStyler }
    }
} finally {
    [Console]::OutputEncoding = $oldEncoding
}
