#!/usr/bin/env bash
# Build report/report.md -> report/Laporan_KasKu.pdf
# Prasyarat: pandoc + salah satu engine PDF (xelatex ATAU weasyprint)
set -e
cd "$(dirname "$0")/.."
if command -v xelatex >/dev/null 2>&1; then
  pandoc report.md -o Laporan_KasKu.pdf --pdf-engine=xelatex \
    --resource-path=. -V mainfont="DejaVu Sans" -V colorlinks=true
elif command -v weasyprint >/dev/null 2>&1; then
  pandoc report.md -o Laporan_KasKu.pdf --pdf-engine=weasyprint \
    --resource-path=. --css=build/style.css
else
  echo "Install xelatex atau weasyprint dulu (lihat report/README_REPORT.md)"; exit 1
fi
echo "PDF dibuat: report/Laporan_KasKu.pdf"
