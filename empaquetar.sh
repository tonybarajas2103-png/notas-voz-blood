#!/bin/sh
# Arma el instalador en salida/. Uso: ./empaquetar.sh 1.0.0
# Antes: ./preparar.sh. Hace falta Inno Setup 6; si no está en el PATH, dile dónde con ISCC=.
set -e
cd "$(dirname "$0")"
VERSION=${1:?falta la versión, por ejemplo 1.0.0}
T=salida/bloice-notes
rm -rf "$T"
mkdir -p "$T" salida/crt

# Con las bibliotecas estáticas de C primero, el programa no necesita el Visual C++ Redistributable.
IFS=';'
for d in $LIB; do
  if [ -f "$d/libcmt.lib" ]; then cp "$d/libcmt.lib" salida/crt/msvcrt.lib; cp "$d/libvcruntime.lib" salida/crt/vcruntime.lib; fi
  if [ -f "$d/ucrt.lib" ]; then cp "$d/ucrt.lib" salida/crt/libucrt.lib; fi
done
unset IFS
LIB="$(cygpath -m "$PWD/salida/crt");$LIB" DESTINO="$T" ./construir.sh

cp -r dist/modelos "$T/"
cp LICENSE "$T/LICENSE.txt"
B="$(dirname "$(command -v blood)")/.."
{
  printf 'Bloice Notes incluye lo siguiente.\n\n===== TinyASR y su modelo de voz (Apache 2.0) =====\nhttps://github.com/dkaraush/tinyasr\n'
  cat .tinyasr/LICENSE
  printf '\n\n===== Silero VAD (MIT) =====\nhttps://github.com/snakers4/silero-vad\n\n'
  cat instalador/LICENSE-silero.txt
  printf '\n\n===== Blood (MIT) =====\nhttps://github.com/anomalyco/blood\n\n'
  cat "$B/LICENSE" "$B/THIRD-PARTY-NOTICES.md" "$B/UNICODE-LICENSE.txt"
} > "$T/TERCEROS.txt"

MSYS_NO_PATHCONV=1 "${ISCC:-ISCC}" /Qp "/DVersion=$VERSION" "/DOrigen=$(cygpath -w "$PWD/$T")" "/O$(cygpath -w "$PWD/salida")" instalador/bloice-notes.iss
ls -l salida/*.exe
