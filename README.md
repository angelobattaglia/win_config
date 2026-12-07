# win_config

My Windows 11 setup, as code. One script takes a fresh install to a working
machine (folder layout, apps, tweaks, Terminal settings), and it is safe to
re-run at any time: it only does what is still missing.

## Quick start

On a fresh machine, in PowerShell, install Git first (into `C:\Software`, where
the Terminal profile expects it):

```powershell
winget install --id Git.Git --exact --source winget --location C:\Software\Git
```

Open a new terminal so `git` is on `PATH`, then:

```powershell
git clone https://github.com/angelobattaglia/win_config C:\Git\win_config
cd C:\Git\win_config
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned   # let local scripts run
.\setup.ps1 -WhatIf                                   # preview every change
.\setup.ps1
```

Running from an elevated terminal means fewer UAC prompts during installs, but
nothing requires it. No Git yet? Download the repo as a ZIP, extract it, and
run `Get-ChildItem -Recurse | Unblock-File` in the folder before `setup.ps1`.

## What `setup.ps1` does

| Step       | What it does                                                   | Edit this                     |
| ---------- | -------------------------------------------------------------- | ----------------------------- |
| `folders`  | Creates `C:\Data`, `C:\Git` and `C:\Software`                  | `scripts\folders.ps1`         |
| `packages` | Installs about 40 apps with winget, skipping installed ones    | `config\packages.psd1`        |
| `tweaks`   | Sets per-user registry values (Sticky Keys, Explorer)          | `config\tweaks.psd1`          |
| `terminal` | Copies the Terminal settings in, backing up the old file first | `config\terminal\settings.json` |

Each step is also a script you can run on its own:

```powershell
.\setup.ps1 -Step packages -Group core,dev   # some steps, some app groups
.\scripts\packages.ps1 -List                 # which apps are installed
.\scripts\tweaks.ps1 -List                   # which tweaks are applied
.\scripts\terminal.ps1 -Pull                 # copy Terminal settings back into the repo
```

App groups: `core`, `media`, `creative`, `dev`, `system`. Every script accepts
`-WhatIf`.

## Keeping up to date

```powershell
winget upgrade --all --source winget   # update every app
.\scripts\terminal.ps1 -Pull           # after changing Terminal settings in its UI; then commit
```

To add an app, add a line to `config\packages.psd1` (find its id with
`winget search <name>`) and run `.\scripts\packages.ps1`.

## Layout

```text
setup.ps1                 runs every step
config/
  packages.psd1           apps to install, by group
  tweaks.psd1             registry values to set
  terminal/settings.json  Windows Terminal settings
scripts/                  one script per step, plus shared helpers
docs/
  software.md             manual installs, post-install notes, extensions, Android
  windows.md              how-tos: local account, BitLocker, Windows.old, hibernation
  cli-recipes.md          ffmpeg, yt-dlp, ImageMagick, pandoc, PDFtk one-liners
```

## Folder conventions

| Folder        | Holds                                          |
| ------------- | ---------------------------------------------- |
| `C:\Data`     | Personal data (optional)                       |
| `C:\Git`      | Git repositories                               |
| `C:\Software` | Programs installed outside `Program Files`     |

## Taskbar

![Pinned taskbar apps](./assets/taskbar.jpg)
