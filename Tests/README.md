# Tests

The test suites of the full AppImage, CI runs them for every pull request and push of master (see
`.github/workflows/ci.yml`), so an update of a bundled tool can't break a tool, plugin or job that depends on it. They
run in a desktop-like Ubuntu 22.04 without any of the bundled tools (`Dockerfile`), the oldest system the AppImage
supports, so missing libraries show up. The frames suite runs in Ubuntu 24.04 with the software drivers of Vulkan and
OpenCL (`Dockerfile.gpu`), the OpenCL driver PoCL of 22.04 can't run NNEDI3CL. The ui suite runs in Arch Linux with the
newest GTK, openbox, sway, KWin and GNOME Shell (`Dockerfile.ui`), its packages come from the Arch Linux Archive of the
day its base image was built. The media of the tests are generated with the bundled tools (`container/media.sh`).

```sh
Tests/run.sh <AppImage> <suite>...
```

| Suite | Tests |
|---|---|
| `static` | the libraries and symbols of every bundled file, that every AviSynth+ and VapourSynth plugin loads and has the functions StaxRipLinux calls, that every executable starts |
| `tools` | a small real job of every bundled tool: encoders, the encoders of FFmpeg that the profiles use, audio encoders, muxers, demuxers, the HDR tools, the frame servers, the plugins no filter profile uses |
| `options` | that the encoders know every switch the options of their StaxRipLinux profiles can pass: a switch their help doesn't name must not be rejected as unknown, so removed or renamed switches show up |
| `frames` | every default filter profile of both frame servers, with every option of its menus, renders frames of the script StaxRipLinux generates for it, Vulkan and OpenCL with the software drivers lavapipe and PoCL |
| `pipelines` | StaxRipLinux jobs: every encoder profile with both frame servers, every muxer, every source filter with every source it can open, every audio encoder with the decoders, downmixing and normalization, and features like multi-pass encoding, chunks, cutting, cropping, deinterlacing, hard subtitles, HDR10, Dolby Vision, VFR and a second encode of the same source with the files the first one left in the temp folder |
| `ui` | StaxRipLinux on X11 with openbox and on Wayland with sway, KWin and GNOME Shell, driven by the pointer like by a user: every menu and submenu of the main menu opens, also the ones StaxRipLinux fills when they open, and closes again without a GTK critical or a GTK grab left behind, a script runs from Tools > Scripts and shows its message, Copy Message of an error copies it to the clipboard of the desktop, a process started in a dialog shows the processing window above the dialog, its Abort button works, and the dialog stays, OCR to SRT converts two selected bitmap subtitles, on sway a process runs while the only monitor is disconnected and StaxRipLinux works once it's back |

`all` runs them all. `pipelines:<n>/<count>` runs every count-th job, CI splits them into six parallel jobs.
KWin runs in a window of sway with software compositing and GNOME Shell runs headless, so the ui suite needs no GPU.
`container/ui.sh` moves and clicks the pointer with xdotool on X11, swaymsg on sway, the fake input protocol of KWin
(`container/input.c`) and the Eval API of GNOME Shell, `container/ui.ps1` runs PowerShell in StaxRipLinux to find the
widgets and their positions. `container/pgs.py` writes the PGS subtitles of the OCR test. Failed ui tests save
renders of the windows to `Tests/.work/out/ui-*.png`.
`pipelines.py` generates the jobs from the profiles StaxRipLinux has (`container/inventory.ps1`), so new profiles are
tested automatically, and checks the targets with ffprobe: codec, frames, size, audio tracks, subtitles, HDR10 and
Dolby Vision.

The results are in `Tests/.work/results/<suite>.tsv`, `report.py` summarizes them. `known-issues.txt` lists the
failures the tests expect with their reasons, and mostly with the error they expect, so another error of the same test
still fails. A known issue that passes again is reported so the list stays current. Every other failure fails CI. To debug a test, `Tests/.work` keeps the scripts of the frame tests with their errors,
the results, logs and screenshots of the jobs, and

```sh
docker run --rm -v <AppImage>:/app.AppImage:ro -v $PWD/Tests/container:/t:ro -v $PWD/Tests/.work:/work \
    <image of run.sh> bash /t/staxrip.sh script /work/<script>.ps1
```

runs a PowerShell script in a StaxRipLinux session with the media in `/tmp/media`.
