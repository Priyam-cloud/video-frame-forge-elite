# PyInstaller spec – single-file, windowed, no console.
# Build with build_exe.bat (it sets FF_LITE=1 for the variant without ffmpeg).
import os
from PyInstaller.utils.hooks import collect_data_files

LITE = os.environ.get("FF_LITE") == "1"
datas = [("assets/app.png", "assets"), ("assets/app.ico", "assets")]
binaries = []
hidden = ["av", "av.video", "av.audio"]
if not LITE:
    try:
        datas += collect_data_files("imageio_ffmpeg", includes=["binaries/*"])
        hidden += ["imageio_ffmpeg"]
    except Exception:
        pass

excludes = [
    "tkinter", "PyQt5", "PyQt6", "matplotlib", "scipy", "pandas", "IPython",
    "jupyter", "notebook", "pytest", "moviepy", "PIL", "certifi.tests",
    "PySide6.QtWebEngineCore", "PySide6.QtWebEngineWidgets", "PySide6.QtQml",
    "PySide6.QtQuick", "PySide6.Qt3DCore", "PySide6.QtMultimedia", "PySide6.QtPdf",
    "PySide6.QtCharts", "PySide6.QtDataVisualization", "PySide6.QtNetwork",
    "PySide6.QtSql", "PySide6.QtTest", "PySide6.QtXml", "PySide6.QtOpenGL",
    "PySide6.QtSvg", "PySide6.QtDBus",
]
if LITE:
    excludes.append("imageio_ffmpeg")

a = Analysis(["main.py"], pathex=["."], binaries=binaries, datas=datas,
             hiddenimports=hidden, excludes=excludes, noarchive=False, optimize=1)
pyz = PYZ(a.pure)
exe = EXE(pyz, a.scripts, a.binaries, a.datas, [],
          name="FrameForge_Elite_Lite" if LITE else "FrameForge_Elite",
          icon="assets/app.ico", console=False, upx=False, strip=False,
          debug=False, runtime_tmpdir=None, disable_windowed_traceback=False)
