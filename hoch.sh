#!/bin/sh
# Lädt die Signatur hoch (Vercel, Projekt tasty-signatur). Nie Dateien löschen: das Foto steckt in jeder verschickten Mail (Versand-Schutz).
set -e
cd "$(dirname "$0")"
python3 "$HOME/Versand-Schutz/versand_schutz.py" pruefen .
npx --yes vercel@latest deploy --prod --yes
