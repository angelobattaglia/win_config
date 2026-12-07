# Per-user registry values applied by scripts\tweaks.ps1 (no admin needed).
#
#   Path, Name  registry key and value name
#   Type        String, DWord, QWord, ExpandString, MultiString or Binary
#   Value       the value to set; the comment says what Windows ships with
@{
    Tweaks = @(
        @{
            Description = 'Sticky Keys: disable the Shift x5 shortcut'
            Path        = 'HKCU:\Control Panel\Accessibility\StickyKeys'
            Name        = 'Flags'
            Type        = 'String'
            Value       = '506'  # default '510'; 506 clears the "hotkey active" bit
        }
        @{
            Description = 'Explorer: open to This PC instead of Home'
            Path        = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
            Name        = 'LaunchTo'
            Type        = 'DWord'
            Value       = 1      # default: not set (Home)
        }
        @{
            Description = 'Explorer: hide recent files in Home'
            Path        = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer'
            Name        = 'ShowRecent'
            Type        = 'DWord'
            Value       = 0      # default: not set (shown)
        }
        @{
            Description = 'Explorer: hide frequent folders in Quick access'
            Path        = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer'
            Name        = 'ShowFrequent'
            Type        = 'DWord'
            Value       = 0      # default: not set (shown); pinned folders stay
        }
    )
}
