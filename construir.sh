#!/bin/sh
# Compila los tres programas en dist/. Uso: ./construir.sh [residente|transcriptor|panel ...]
set -e
cd "$(dirname "$0")"
[ $# -gt 0 ] || set -- residente transcriptor panel
for p in "$@"; do
  case $p in residente) s=dist/notas-voz.exe;; *) s=dist/notas-voz-$p.exe;; esac
  blood build "$p.main" -o "$s" &
done
wait
