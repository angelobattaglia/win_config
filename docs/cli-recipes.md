# Command-line recipes

One-liners for the command-line tools that `setup.ps1` installs, written for
PowerShell. They work as-is in Git Bash too.

## yt-dlp

```powershell
# Audio only, as mp3
yt-dlp --extract-audio --audio-format mp3 "https://www.youtube.com/watch?v=VIDEO_ID"

# A whole playlist as numbered mp3s
yt-dlp --extract-audio --audio-format mp3 -o "%(playlist_index)02d - %(title)s.%(ext)s" "PLAYLIST_URL"

# Best quality video, saved as mp4
yt-dlp --merge-output-format mp4 "URL"
```

yt-dlp uses ffmpeg to convert and merge. Update it with
`winget upgrade yt-dlp.yt-dlp` when downloads start failing: sites change often.

## ffmpeg

```powershell
# Convert between formats (mkv to mp4 here; works for most pairs)
ffmpeg -i in.mkv out.mp4

# Same, without re-encoding: instant and lossless, when the codecs fit the new container
ffmpeg -i in.mkv -c copy out.mp4

# Extract the audio track as mp3
ffmpeg -i in.mp4 -vn -c:a libmp3lame -q:a 2 out.mp3

# Cut from 1:00 to 2:30 without re-encoding (cuts land on the nearest keyframes)
ffmpeg -i in.mp4 -ss 00:01:00 -to 00:02:30 -c copy clip.mp4
```

## ImageMagick

```powershell
magick in.png out.jpg                 # convert
magick in.jpg -resize 50% out.jpg     # resize by percentage
magick in.jpg -resize 1920x out.jpg   # resize to 1920 px wide, keeping aspect ratio
magick mogrify -format jpg *.png      # convert every png in the folder, keeping originals
```

## pandoc

```powershell
pandoc notes.md -o notes.docx
pandoc notes.md -o notes.html --standalone
pandoc notes.md -o notes.pdf          # needs a LaTeX install (TeX Live)
```

## PDFtk

```powershell
pdftk a.pdf b.pdf cat output merged.pdf          # merge
pdftk in.pdf cat 1-3 5 output pages.pdf          # keep pages 1-3 and 5
pdftk in.pdf cat 1-endeast output rotated.pdf    # rotate every page 90 degrees clockwise
pdftk in.pdf burst                               # one file per page
```

## winget

```powershell
winget search <name>                    # find a package id
winget upgrade                          # list available updates
winget upgrade --all --source winget    # install them
winget list --source winget             # what winget can manage on this machine
```
