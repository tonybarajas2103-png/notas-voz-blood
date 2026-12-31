#!/bin/sh
# Compila los programas en dist/ (o en $DESTINO). Uso: ./construir.sh [residente|transcriptor|panel|burbuja ...]
set -e
cd "$(dirname "$0")"
[ $# -gt 0 ] || set -- residente transcriptor panel burbuja
D=${DESTINO:-dist}
for p in "$@"; do
  case $p in residente) s=$D/bloice-notes.exe;; *) s=$D/bloice-notes-$p.exe;; esac
  blood build --release --opt 3 "$p.main" -o "$s" &
done
wait
