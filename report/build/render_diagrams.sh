#!/usr/bin/env bash
# Render semua .mmd menjadi .png. Prasyarat: Node.js
set -e
cd "$(dirname "$0")/../assets/diagrams"
for f in *.mmd; do
  npx -y @mermaid-js/mermaid-cli -i "$f" -o "${f%.mmd}.png" -s 2 -b white
done
echo "Diagram selesai dirender."
