"""Cek jumlah halaman PDF. Pakai: python report/build/check_pages.py"""
import sys, pathlib
try:
    from pypdf import PdfReader
except ImportError:
    sys.exit("Jalankan: pip install pypdf")
pdf = pathlib.Path(__file__).resolve().parents[1] / "Laporan_KasKu.pdf"
n = len(PdfReader(str(pdf)).pages)
print(f"Jumlah halaman: {n}")
sys.exit(0 if n <= 5 else 1)
