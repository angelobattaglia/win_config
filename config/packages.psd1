# Apps installed by scripts\packages.ps1, from winget's community source.
#
#   Id        winget package id. Find one with: winget search <name>
#   Group     install a subset with: .\setup.ps1 -Group core,dev
#   Location  optional install folder (most installers honour it)
#   Override  optional installer arguments; these replace winget's defaults
#
# Software that is not on winget is listed in docs\software.md.
@{
    Packages = @(
        # core: everyday tools and editors
        @{ Id = 'Microsoft.WindowsTerminal';  Group = 'core' }
        @{ Id = 'Git.Git';                    Group = 'core'; Location = 'C:\Software\Git' }  # the Terminal profile expects this path
        @{ Id = 'Brave.Brave';                Group = 'core' }
        @{ Id = 'voidtools.Everything';       Group = 'core' }  # find files by name, instantly
        @{ Id = '7zip.7zip';                  Group = 'core' }
        @{ Id = 'Neovim.Neovim';              Group = 'core' }
        @{ Id = 'Microsoft.VisualStudioCode'; Group = 'core' }

        # media: players, viewers, converters
        @{ Id = 'shinchiro.mpv';              Group = 'media' }
        @{ Id = 'SumatraPDF.SumatraPDF';      Group = 'media' }
        @{ Id = 'ImageMagick.ImageMagick';    Group = 'media' }
        @{ Id = 'Gyan.FFmpeg';                Group = 'media' }
        @{ Id = 'JohnMacFarlane.Pandoc';      Group = 'media' }
        @{ Id = 'yt-dlp.yt-dlp';              Group = 'media' }
        @{ Id = 'PDFLabs.PDFtk.Free';         Group = 'media' }
        @{ Id = 'FlorianHeidenreich.Mp3tag';  Group = 'media' }
        @{ Id = 'qBittorrent.qBittorrent';    Group = 'media' }
        @{ Id = 'eMule.eMule';                Group = 'media' }

        # creative: notes, drawing, recording, 3D, music
        @{ Id = 'Xournal++.Xournal++';        Group = 'creative' }  # handwritten notes, PDF annotation
        @{ Id = 'OBSProject.OBSStudio';       Group = 'creative' }
        @{ Id = 'JGraph.Draw';                Group = 'creative' }  # draw.io
        @{ Id = 'Inkscape.Inkscape';          Group = 'creative' }
        @{ Id = 'GIMP.GIMP.3';                Group = 'creative' }
        @{ Id = 'BlenderFoundation.Blender';  Group = 'creative' }
        @{ Id = 'ArobasMusic.GuitarPro.8';    Group = 'creative' }  # needs a licence

        # dev: languages, compilers, build tools
        @{ Id = 'Python.PythonInstallManager';      Group = 'dev' }  # python.org's installer; see docs\software.md
        @{ Id = 'Anaconda.Anaconda3';               Group = 'dev' }
        @{ Id = 'RProject.R';                       Group = 'dev' }
        @{ Id = 'Amazon.Corretto.25.JDK';           Group = 'dev' }  # Java 25 LTS
        @{ Id = 'StrawberryPerl.StrawberryPerl';    Group = 'dev' }
        @{ Id = 'BrechtSanders.WinLibs.POSIX.UCRT'; Group = 'dev' }  # MinGW-w64 GCC
        @{ Id = 'Kitware.CMake';                    Group = 'dev' }
        @{ Id = 'ezwinports.make';                  Group = 'dev' }  # GNU make
        @{ Id = 'Google.PlatformTools';             Group = 'dev' }  # adb, fastboot
        @{
            # MSVC compiler and linker: needed by Rust's default toolchain and native Python wheels
            Id       = 'Microsoft.VisualStudio.BuildTools'
            Group    = 'dev'
            Override = '--wait --passive --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended'
        }

        # system: hardware info, cleanup, install media
        @{ Id = 'REALiX.HWiNFO';                        Group = 'system' }
        @{ Id = 'GeekUninstaller.GeekUninstaller';      Group = 'system' }  # uninstaller that also removes leftovers
        @{ Id = 'Wagnardsoft.DisplayDriverUninstaller'; Group = 'system' }  # DDU
        @{ Id = 'Rufus.Rufus';                          Group = 'system' }  # bootable USB drives
    )
}
