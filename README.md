# The Legend of Edgar - Nintendo 3DS port (work in progress)

A port of Parallel Realities' GPL game *The Legend of Edgar* (v1.38) to the 3DS, using SDL2.
**This has never been compiled or run on a real console yet** - expect to fix a few build errors and tune the controls.

## What changed from the original
- SD card paths: saves/settings go to `sdmc:/3ds/edgar/saves/`, game data is read from `sdmc:/3ds/edgar/`
- Software renderer + automatic scaling of the 640x480 game to the top screen (letterboxed to 320x240)
- D-pad support (SDL reports it as a hat), 3DS CPU speed-up on New 3DS, memory settings (`src/system/n3ds.c`)
- New: `makefile.3ds`, CIA config (`3ds/app.rsf`), CI workflow, SDL2 build script

## 1. Build the .cia
- **GitHub (easiest):** create a repo, upload this whole folder, open *Actions* -> *Build Edgar for 3DS* -> Run workflow. Download the `Edgar3DS` artifact (`edgar.cia`, `edgar.3dsx`, `sdcard-extras/`).
- **Docker:** `./build.sh`
- If a step fails, send me the log. The first build is the most likely to need tweaks (SDL library options, tool download links).

## 2. Put the game data on the SD card
The art, music and levels are NOT in this zip. From your original Edgar download (the `edgar-master` folder) copy these 5 folders:

    data  gfx  music  sound  font

into `SD:/3ds/edgar/` so you end up with e.g. `SD:/3ds/edgar/gfx/...`. Also copy the `locale` folder from the build artifact's `sdcard-extras/` to `SD:/3ds/edgar/locale/` (translations; optional for English).
This is ~200 MB with thousands of files, so copying takes a while.

## 3. Install
Copy `edgar.cia` to the SD card and install it with FBI. For sound you need `SD:/3ds/dspfirm.cdc` (dump it once with the DSP1 homebrew app).
Or launch `edgar.3dsx` from the Homebrew Launcher.

## Controls / known limits
- Circle Pad or D-pad moves. Button numbers are guesses - open the in-game **Options -> Controls** and rebind if needed (the choice is saved).
- Rendering is done on the CPU. It is meant for a **New 3DS**; on an Old 3DS it will probably run in slow motion because the game logic is tied to the frame rate.
- Audio quality defaults to 22050 Hz. Keep it there.
- The bottom screen is unused for now. Planned: map/inventory there.

## License
GPL-2.0-or-later (see COPYING). If you share the .cia you must also share this source code. Check the license of the game data (art/music) before redistributing it.
