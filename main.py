"""FrameForge Elite – entry point.
FFmpeg env-vars must be set BEFORE cv2 / Qt are imported."""
import os, sys, logging, traceback, warnings
warnings.filterwarnings("ignore")

# Quiet FFmpeg (AV1 / VP9 / d3d11 log spam) and force software decode
os.environ.setdefault("OPENCV_FFMPEG_LOGLEVEL", "-8")
os.environ.setdefault("OPENCV_LOG_LEVEL", "ERROR")
os.environ.setdefault("OPENCV_FFMPEG_CAPTURE_OPTIONS", "hwaccel;none")
os.environ.setdefault("QT_ENABLE_HIGHDPI_SCALING", "1")

# Make "src" importable when frozen (PyInstaller) or run from another cwd
BASE = getattr(sys, "_MEIPASS", os.path.dirname(os.path.abspath(__file__)))
if BASE not in sys.path:
    sys.path.insert(0, BASE)

from src.constants import app_data_dir, init_cv2, APP_NAME, APP_VERSION

LOG_PATH = os.path.join(app_data_dir(), "frameforge.log")
logging.basicConfig(filename=LOG_PATH, level=logging.INFO, encoding="utf-8",
                    format="%(asctime)s %(levelname)s %(name)s: %(message)s")
log = logging.getLogger("main")

init_cv2()

# Use the Windows certificate store for HTTPS (works behind antivirus /
# corporate proxies that re-sign certificates, e.g. Avast, Zscaler).
try:
    import truststore
    truststore.inject_into_ssl()
except Exception:
    pass

from PySide6.QtCore    import Qt
from PySide6.QtGui     import QIcon
from PySide6.QtWidgets import QApplication, QMessageBox
from src.main_window   import VideoProcessingSuite


def _excepthook(etype, value, tb):
    msg = "".join(traceback.format_exception(etype, value, tb))
    log.error("Unhandled exception:\n%s", msg)
    try:
        QMessageBox.critical(None, "Unexpected error",
                             f"{value}\n\nDetails were written to:\n{LOG_PATH}")
    except Exception:
        pass


def _selftest(path: str) -> int:
    """FrameForge_Elite.exe --selftest VIDEO  → decode check, result in the log."""
    import time
    from src.video_io import HAVE_AV
    from src.constants import open_capture, video_meta
    r = open_capture(path)
    fps, n, w, h = video_meta(r)
    t = time.perf_counter(); k = 0
    while k < 10 and r.read()[0]:
        k += 1
    dt = time.perf_counter() - t
    log.info("SELFTEST backend=%s pyav=%s %dx%d fps=%.2f frames=%d decoded=%d at %.1f fps",
             getattr(r, "backend", "opencv"), HAVE_AV, w, h, fps, n, k, k / max(dt, 1e-6))
    r.release()
    return 0 if k else 1


def main():
    if len(sys.argv) > 2 and sys.argv[1] == "--selftest":
        sys.exit(_selftest(sys.argv[2]))
    sys.excepthook = _excepthook
    QApplication.setHighDpiScaleFactorRoundingPolicy(
        Qt.HighDpiScaleFactorRoundingPolicy.PassThrough)
    app = QApplication(sys.argv)
    app.setStyle("Fusion")
    app.setApplicationName(APP_NAME)
    app.setApplicationVersion(APP_VERSION)
    icon = os.path.join(BASE, "assets", "app.png")
    if os.path.isfile(icon):
        app.setWindowIcon(QIcon(icon))
    f = app.font()
    if f.pointSizeF() < 9:
        f.setPointSizeF(9); app.setFont(f)
    log.info("Starting %s %s", APP_NAME, APP_VERSION)
    win = VideoProcessingSuite()
    win.show()
    sys.exit(app.exec())


if __name__ == "__main__":
    main()
