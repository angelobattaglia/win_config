# Software

The apps that `setup.ps1` installs are listed, by group, in
[`config/packages.psd1`](../config/packages.psd1). This page covers the rest:
software that winget can't install, what to do after installing, and things
that aren't Windows apps.

## Manual installs

Not on winget, or it needs an account to download.

| App                            | Get it from                                               |
| ------------------------------ | --------------------------------------------------------- |
| TeX Live                       | <https://www.tug.org/texlive/windows.html>                |
| Tiny C Compiler (tcc)          | <https://bellard.org/tcc/>                                |
| Ardour (audio workstation)     | <https://ardour.org/>                                     |
| CDBurnerXP                     | <https://cdburnerxp.se/>                                  |
| Autodesk Inventor              | Autodesk Account: <https://manage.autodesk.com/>          |
| AutoCAD Electrical             | Autodesk Account: <https://manage.autodesk.com/>          |

## After installing

**Python.** `setup.ps1` installs the Python Install Manager, python.org's
recommended way to get Python on Windows. It provides `py` and `python`: run
`py` once and it offers to install the latest Python; `py install <version>`
adds another and `py list` shows what's installed. `pip` comes with every
runtime (`py -m pip`), so there is no need for `get-pip.py`.

If `python` opens the Microsoft Store instead, turn off the Store's *App
Installer* `python.exe` and `python3.exe` entries in **Settings > Apps >
Advanced app settings > App execution aliases**
([background](https://superuser.com/questions/1770299/override-windows-store-open-action-when-launching-python-in-powershell)).

**MkDocs.** A Python package, not an app: `py -m pip install mkdocs`.

**Build Tools for Visual Studio.** Installed with only the *Desktop development
with C++* workload: the MSVC compiler and `link.exe`. That is what Rust's
default Windows toolchain needs (it fails with `linker 'link.exe' not found`
without it), and what Python packages with C extensions compile against.

**Compilers on `PATH`.** WinLibs provides `gcc`, `g++` and `mingw32-make`;
`ezwinports.make` provides `make`. Open a new terminal after installing so
`PATH` changes apply.

**Git Bash in Windows Terminal.** Already set up by the `terminal` step, as the
default profile. See [windows.md](windows.md#windows-terminal-git-bash-profile)
to add it by hand.

## Browser extensions

- I don't care about cookies: hides cookie banners. It was sold to Avast in
  2022; the community fork *I still don't care about cookies* does the same.
- Unhook: hides YouTube recommendations, Shorts, comments.
- Shazam: identify music playing in a tab.
- Instagram story hider, Insta feed eradicator: hide the stories bar and feed.

## Android

- [F-Droid](https://f-droid.org/): app store for free and open-source apps.
- Shizuku: lets apps use ADB-level system APIs without root.
- Canta: uninstalls preinstalled apps without root (through Shizuku).
- [Minimalist Phone](https://www.minimalistphone.com/): distraction-free launcher.
- adb and fastboot: installed by `setup.ps1` (`Google.PlatformTools`, `dev` group).

## Third-party Windows scripts

These make sweeping changes. Read what they do before running one, and prefer
their interactive or "default" modes.

- [Win11Debloat](https://github.com/Raphire/Win11Debloat): removes preinstalled
  apps, telemetry and UI clutter.
- [Sophia Script](https://github.com/farag2/Sophia-Script-for-Windows): a large,
  documented collection of Windows 10/11 tweaks.
- [Windows10Debloater](https://github.com/Sycnex/Windows10Debloater): the
  Windows 10 predecessor of the above.
- [tiny11builder](https://github.com/ntdevlabs/tiny11builder): builds a trimmed
  Windows 11 install image.
- [NotCPUCores](https://github.com/rcmaehl/NotCPUCores): dedicates CPU cores to
  a game or app.
