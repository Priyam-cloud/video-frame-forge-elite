<div align="center">

# 🔨 FrameForge Elite

### Extract frames · Download videos · Classify & annotate — in one fast Windows app

[![Python](https://img.shields.io/badge/Python-3.9%2B-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://python.org)
[![PySide6](https://img.shields.io/badge/GUI-PySide6-41CD52?style=for-the-badge)](https://doc.qt.io/qtforpython-6/)
[![Platform](https://img.shields.io/badge/Platform-Windows%2010%2F11-0078D6?style=for-the-badge&logo=windows)](https://microsoft.com/windows)
[![Version](https://img.shields.io/badge/Version-1.0%20(first%20public%20release)-FB8C00?style=for-the-badge)](https://github.com/)
[![License](https://img.shields.io/badge/License-MIT-success?style=for-the-badge)](LICENSE)

**One app that replaces three tedious manual workflows for video annotators, ML dataset builders, and CCTV analysts.**

[🚀 Quick Start](#-quick-start) · [✨ Features](#-features) · [🛠️ Setup Guide](#️-full-setup-guide) · [⌨️ Shortcuts](#️-keyboard-shortcuts) · [🏗️ Architecture](#️-project-structure)

</div>

> 📸 **Screenshots:** Add your app screenshots here — `Extractor` tab, `Classifier` tab, and `Downloader` tab.
> *(Tip: take a clean screenshot of each tab and drop it in an `assets/screenshots/` folder, then link it here.)*

---

## 💡 Why FrameForge Elite?

Anyone who has prepared a video dataset knows the pain:

- ❌ Scrubbing through hours of footage in a normal player to grab the *exact* frame you need
- ❌ Downloading dozens of video links one-by-one in a browser (no resume, no retry, no queue)
- ❌ Sorting thousands of clips into *Empty / Activity* folders by hand, with no shortcuts and no undo

**FrameForge Elite fixes all three in a single, keyboard-first desktop app** — with a frame-accurate player, a resumable bulk downloader, and a hotkey-driven classifier/annotator built for people who label data all day.

| Module | What it does | Who it's for |
|--------|-------------|--------------|
| 📷 **Frame Extractor** | Pull exact frames / clips from any video, 9 different ways | Dataset builders, ML engineers |
| ⬇️ **Bulk Downloader** | Paste 100 URLs, download them in parallel with resume + retry | Annotators, researchers |
| 🏷️ **Classifier & Annotator** | Sort videos with hotkeys `1–9`, annotate objects/interactions, export CSV | Annotation teams, QC reviewers |

---

## 🚀 Quick Start

| What you want | Do this |
|---------------|---------|
| **Just use the app** (no Python needed) | Download `FrameForge_Elite.exe` from Releases → double-click it. Done. |
| **Run from source** | Double-click `run.bat` — first run auto-installs everything |
| **Rebuild the `.exe`** | Double-click `build_exe.bat` (`build_exe.bat lite` = smaller, no FFmpeg) |
| **See an error?** | Run `run.bat debug`, or open `%APPDATA%\FrameForgeElite\frameforge.log` |
| **Check decoding on a PC** | `FrameForge_Elite.exe --selftest "C:\path\video.mp4"` → result in the log |

> The `.exe` is fully self-contained (Python, Qt, FFmpeg and codecs bundled). The machine that *runs* it needs nothing installed.

---

## ✨ Features

### 📷 Frame Extractor — 9 extraction modes

Load a folder, several files, or just **drag & drop**. Choose **Process: current / selected / all**.

| Mode | Example input | Result |
|------|--------------|--------|
| All frames (every Nth) | start/end + N | Every Nth frame in the window |
| Every N seconds | `2.5` | One frame every 2.5 s |
| Single frame at each timestamp | ``1:23``, `01:02:03.5`, `95.25` | One frame per timestamp |
| All frames in the second | `2:30` | Every frame from 2:30.000 → 2:30.999 |
| ± window around a timestamp | `2:30`, before/after ms | Every frame in that window |
| Frame numbers | `10, 25, 100-200` | Exactly those frames |
| Time ranges | `2:30-2:33` per line | All (or every Nth) frames inside each range |
| Scene-change detection | threshold slider | A frame whenever the picture changes |
| **Clips** | `2:30-2:45` per line | `.mp4` clip per range — accurate re-encode with audio, or instant stream-copy |

- **📷 Save frame `[S]`** — saves exactly the frame on screen at full resolution, anytime
- **`+ Timestamp [T]`** adds the current time (or frame #) to your list · `Q` / `W` set start / end
- **Output your way:** JPG / PNG / WebP / BMP / TIFF · quality · resize · crop · rotate · flip · grayscale
- **Smart file naming:** template language `{video} {frame:06d} {time} {ms} {sec}` · sub-folder per video · skip existing
- ⚡ **Speed:** PyAV (FFmpeg + dav1d) multi-threaded decoding is **~6× faster than OpenCV** on AV1
  (e.g. 4608×2160 AV1: **33 s → 5 s per video**). Smart seeking decodes forward instead of re-seeking
  on files with few keyframes, and images are written across multiple CPU cores.

### ▶️ Frame-accurate video player (Extractor & Classifier)

- Decoding runs on a **background thread** — the window never freezes, even on 4K AV1 with one keyframe per file
- **Frame caching** — stepping/scrubbing back to already-seen frames is instant
- Plays at true speed (**0.1× – 16×**) · click-to-seek bar · first/last frame · ±5 s / ±10 s jumps
- Frame-step with `,` / `.` (mouse wheel too) · loop · go-to `1:23.5` or `#2490` · fullscreen (`F`, Esc to exit)
- Range & timestamp markers drawn right on the seek bar · `⏳ Decoding frame N…` badge on far jumps

### ⬇️ Bulk Downloader

- Paste **many URLs at once** in any format — lines, commas, CSV, HTML, JSON — from clipboard, drag & drop,
  `.txt/.csv/.json/.m3u` files, or a whole folder of link lists
- `URL | name.mp4` sets a custom file name · duplicates auto-ignored
- **Parallel downloads + multiple connections per large file** · resume via `.part` files · auto-retries · skip existing
- Queue table with live progress, size & speed · Pause/Stop · Retry failed · Remove · Clear finished
- Export failed/all URLs · right-click → open folder / copy URL · numbered naming · keep URL folder structure
- 🔒 HTTPS uses the **Windows certificate store**, so it works behind antivirus HTTPS scanning (Avast etc.).
  (Leave **Verify SSL** unticked only if you trust the network.)

### 🏷️ Classifier & Annotator

- Categories default to **Empty / Activity** — edit to any list of up to 9 · hotkeys `1–9`, `E`, `A`
- **Move, copy, or only record** the video — the annotation file moves with it · **Undo `[U]`**
- Video list with status, unclassified filter & search · remembers exactly where you stopped
- **Object annotations:** class + interaction + attribute with start–end (`Q`/`W`/`S`) ·
  click a row to jump there · double-click to edit · autosaved to `Annotated\<video>.txt` · **export everything to CSV**

---

## 🛠️ Full Setup Guide

### Prerequisites

| Requirement | Details |
|-------------|---------|
| **OS** | Windows 10 / 11 (64-bit) |
| **Python** | 3.9 or newer — only needed to *run from source* or *build* the `.exe` · tick **"Add Python to PATH"** during install from [python.org](https://www.python.org/downloads/) |
| **Internet** | First run only (downloads dependencies, ~1–3 min) |
| **Disk** | ~800 MB for `.venv` + dependencies; the built `.exe` is ~157 MB |

### Option A — One-click setup (recommended)

```bat
setup.bat      :: creates .venv, installs all dependencies, runs a self-test
run.bat        :: launches the app (first run auto-runs setup for you)
```

`setup.bat` is resilient: if installation fails behind an antivirus/corporate proxy that re-signs
TLS certificates, it automatically retries using the Windows certificate store and trusted PyPI hosts.

### Option B — Manual setup

```powershell
py -3.11 -m venv .venv
.venv\Scripts\Activate.ps1
pip install --upgrade pip
pip install -r requirements.txt
python main.py
```

> macOS / Linux: the GUI core is cross-platform Qt, but the one-click scripts and `.exe` build target
> Windows. On macOS/Linux use Option B (`source .venv/bin/activate`) and run `python main.py`.

### Dependencies (`requirements.txt`)

| Package | Purpose |
|---------|---------|
| `PySide6-Essentials` | Qt desktop GUI |
| `opencv-python` | Image processing / fallback video decoding |
| `numpy` | Frame arrays & transforms |
| `av` (PyAV) | Fast multi-threaded FFmpeg decoding (dav1d for AV1) |
| `requests` + `truststore` | Downloads via Windows certificate store |
| `imageio-ffmpeg` | Bundled FFmpeg for frame-accurate clip export **with audio** |

### Building a shareable `.exe`

```bat
build_exe.bat        :: full build — includes FFmpeg (clip export with audio)
build_exe.bat lite   :: smaller build without FFmpeg (~30% smaller)
```

Output: `dist\FrameForge_Elite.exe` — a single file. Copy it to any Windows PC and double-click;
no Python, no pip, no install. Build takes ~2–5 minutes on first run (PyInstaller is installed by the script).

### Troubleshooting

| Symptom | Fix |
|---------|-----|
| `Python 3.9+ was not found` | Install Python from python.org, tick **"Add Python to PATH"**, re-open the terminal |
| Dependency install fails (SSL/cert errors) | You’re behind Avast/Zscaler/proxy — `setup.bat` already retries 3 ways; check internet, then re-run |
| App window never appears | Run `run.bat debug` and read the console + `%APPDATA%\FrameForgeElite\frameforge.log` |
| "Decoding" is slow / wrong frames | Run `FrameForge_Elite.exe --selftest "path\to\video.mp4"` and check `backend=` in the log (should say `pyav`) |
| Download fails with SSL errors | Keep **Verify SSL** on (uses Windows store); untick only on trusted networks |
| Antivirus flags the `.exe` | PyInstaller one-file builds can false-positive — rebuild from source, or allowlist the file |

---

## ⌨️ Keyboard Shortcuts

> Press **`F1`** inside the app any time to see this list.

| Key | Action | Key | Action |
|-----|--------|-----|--------|
| `Space` | Play / pause | `Home` / `End` | First / last frame |
| `←` / `→` | ∓ 5 s | `Ctrl+←/→` | ∓ 10 s |
| `,` / `.` | Step 1 frame | `<` / `>` | Step 10 frames |
| `[` / `]` | Speed down / up | `F` | Fullscreen |
| `PgUp` / `PgDn` | Prev / next video | `Q` / `W` | Set start / end point |
| `S` | Save frame / add annotation | `T` | Add timestamp marker |
| `1–9`, `E`, `A` | Classify | `N` / `P` | Next / prev video |
| `U` | Undo classification | | |

---

## 🏗️ Project Structure

```
FrameForge_Elite/
├── main.py                  # Entry point (FFmpeg env, logging, self-test CLI)
├── requirements.txt
├── setup.bat / run.bat      # One-click Windows setup & launch
├── build_exe.bat            # Builds the single-file .exe (PyInstaller)
├── FrameForge_Elite.spec    # PyInstaller specification
├── assets/                  # app.ico / app.png
├── src/
│   ├── constants.py         # Palette, styles, time/frame parsers, class taxonomy
│   ├── video_io.py          # PyAV reader with smart forward-decode seeking
│   ├── cv_player.py         # Threaded frame-accurate player + cache (871 lines)
│   ├── extractor_worker.py  # Multi-core frame/clip extraction engine
│   ├── downloader_worker.py # Parallel resumable download manager
│   ├── tab_extractor.py     # Frame Extractor UI
│   ├── tab_downloader.py    # Downloader UI
│   ├── tab_classifier.py    # Classifier & annotator UI
│   ├── main_window.py       # Main window shell (3 tabs)
│   └── widgets.py           # Shared Qt widgets
└── docs/
    ├── INTERVIEW_GUIDE.md   # Explain this project in interviews (Q&A bank)
    ├── CASE_STUDY.md        # Resume / portfolio case study
    └── ANNOUNCEMENT_POSTS.md# Launch post drafts (LinkedIn / X / GitHub Release)
```

**Design highlights:** background-thread decoding so the UI never freezes · LRU frame cache ·
PyAV/dav1d with forward-decode seeking for sparse-keyframe files · Windows cert-store HTTPS ·
single-exe distribution with zero install on the target machine.

---

## 🗺️ Roadmap

- [ ] macOS / Linux builds
- [ ] Auto-download of FFmpeg at runtime (drop the size of the full build)
- [ ] Plugin hook for ML pre-labelling (model-assisted annotation)
- [ ] Project files (save/restore a whole annotation session)
- [ ] Dark theme

See [docs/INTERVIEW_GUIDE.md](docs/INTERVIEW_GUIDE.md) for the full story behind v1.0.

---

## 🤝 Contributing

Issues and pull requests are welcome! Please open an issue describing the bug/feature first.
For local dev: `setup.bat` → `run.bat debug` (console + log visible).

## 🔒 Privacy note

This repo contains **code only** — no videos, frames, annotations, or personal/client data.
`.gitignore` blocks media files, downloads, annotation outputs, logs, and internal notes by default.
Please don't commit your own project data either.

## 📄 License

MIT — do whatever you like, attribution appreciated.

---

<div align="center">

**Built for the people who label the world's datasets. ⭐ Star this repo if it saves you hours.**

</div>
