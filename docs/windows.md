# Windows how-tos

Things done by hand, once, or rarely. Commands marked *elevated* need an
administrator terminal (right-click Terminal > *Run as administrator*).

- [Use a local account](#use-a-local-account)
- [PowerShell execution policy](#powershell-execution-policy)
- [BitLocker and device encryption](#bitlocker-and-device-encryption)
- [Delete C:\Windows.old](#delete-cwindowsold)
- [Hibernation](#hibernation)
- [Sticky Keys](#sticky-keys)
- [Clean GPU driver reinstall (DDU)](#clean-gpu-driver-reinstall-ddu)
- [Windows Terminal: Git Bash profile](#windows-terminal-git-bash-profile)

## Use a local account

Use a local account instead of a Microsoft account.

- **Fresh install (most reliable):** create the USB stick with Rufus. After you
  pick a Windows 11 image and press *Start*, Rufus offers to remove the online
  account requirement and to create a local account with a name you choose.
- **Existing install:** **Settings > Accounts > Your info > Sign in with a
  local account instead**.

Setup-screen tricks (such as `oobe\bypassnro`) keep being removed from new
Windows builds, so don't count on them.

## PowerShell execution policy

Windows ships with scripts disabled (`Restricted`). To run local scripts such
as `setup.ps1`, no admin rights needed:

```powershell
Get-ExecutionPolicy -List                             # see what is set, per scope
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

`RemoteSigned` runs your own scripts but still blocks unsigned ones downloaded
from the internet. Avoid `Unrestricted`: it lowers that protection for the
whole machine for no gain here. For a one-off run instead:
`powershell -ExecutionPolicy Bypass -File .\setup.ps1`.

## BitLocker and device encryption

**Which editions.** BitLocker, with full management (`manage-bde`, Control
Panel), comes with Windows 11 Pro, Enterprise and Education. Home has *device
encryption*, a simplified BitLocker, on supported hardware. Since 24H2, clean
installs turn device encryption on automatically on most PCs, Home included.

**Before anything else:** make sure you have the recovery key for every
encrypted drive. Keys saved to a Microsoft account are at
<https://aka.ms/myrecoverykey>; for any drive, `manage-bde -protectors -get C:`
prints its numerical password.

**Check the state** (elevated):

```bat
manage-bde -status
```

A decrypted drive shows `Conversion Status: Fully Decrypted` and
`Percentage Encrypted: 0.0%`. In PowerShell: `Get-BitLockerVolume`.

**Turn it off** (elevated). Decrypt the data drives first, then the system
drive:

```bat
manage-bde -off D:
manage-bde -off E:
```

Wait until `manage-bde -status` shows both fully decrypted. Decryption runs in
the background; you can keep working, but don't restart until data drives are
done unless you have their recovery keys. Then:

```bat
manage-bde -off C:
```

If Windows refuses because other drives are set to unlock automatically, clear
those auto-unlock keys and retry:

```bat
manage-bde -autounlock -clearallkeys C:
manage-bde -off C:
```

On Home, use **Settings > Privacy & security > Device encryption** instead.

## Delete C:\Windows.old

After a feature update, Windows keeps the previous install in `C:\Windows.old`
so you can roll back (10 days by default) and then removes it by itself. To
remove it sooner, use **Settings > System > Storage > Temporary files >
Previous Windows installation(s)**.

If that leaves folders behind, take ownership and delete them (elevated
Command Prompt):

```bat
takeown /f C:\Windows.old /r /d y
icacls C:\Windows.old /grant *S-1-5-32-544:F /t /c /q
rmdir /s /q C:\Windows.old
```

- `/d y` answers takeown's prompts with "yes", and the letter is localized: use
  `/d s` on Italian Windows, `/d j` on German Windows.
- `*S-1-5-32-544` is the Administrators group by its SID, which works in any
  Windows language. Granting `Everyone` full control is unnecessary.

## Hibernation

Elevated:

```bat
powercfg /h off
powercfg /h on
```

`off` also deletes `C:\hiberfil.sys` (often several GB) and disables Fast
Startup, which depends on hibernation.

To show **Hibernate** in the Start menu's power options: **Control Panel >
Hardware and Sound > Power Options > Choose what the power buttons do >
Change settings that are currently unavailable**, then tick **Hibernate**.

## Sticky Keys

The `tweaks` step turns off the Shift-five-times shortcut. By hand: **Settings
> Accessibility > Keyboard > Sticky keys > Keyboard shortcut for Sticky keys**
off.

The setting lives in `HKCU\Control Panel\Accessibility\StickyKeys`, value
`Flags`, a **string**: `510` by default, `506` with the shortcut off. Setting it
to a number (`REG_DWORD`) instead, as some guides do, changes its type; the
`tweaks` step repairs that.

## Clean GPU driver reinstall (DDU)

Display Driver Uninstaller (installed by `setup.ps1`, `system` group) removes
every trace of a graphics driver.

1. Download the new driver first, then disconnect from the internet so Windows
   Update doesn't install its own driver in between.
2. Restart into Safe Mode (hold Shift while clicking **Restart** > Troubleshoot
   > Advanced options > Startup Settings > Restart > 4).
3. Run DDU, pick the GPU vendor, and choose **Clean and restart**.
4. Install the downloaded driver, then reconnect.

## Windows Terminal: Git Bash profile

`config/terminal/settings.json` already contains this profile and makes it the
default; the `terminal` step installs it. To add it to another Terminal by hand,
put this in the `profiles.list` array of Terminal's `settings.json` (**Settings >
Open JSON file**):

```json
{
    "commandline": "C:\\Software\\Git\\bin\\bash.exe -li",
    "guid": "{2ece5bfe-50ed-5f3a-ab87-5cd4baafed2b}",
    "hidden": false,
    "icon": "C:\\Software\\Git\\mingw64\\share\\git\\git-for-windows.ico",
    "name": "Git Bash",
    "startingDirectory": "%USERPROFILE%"
}
```

To make it the default profile, set `"defaultProfile"` to the same `guid`.
`bash.exe -li` starts a login shell, so `~/.bash_profile` and `~/.bashrc` load.
