#!/bin/sh
# Baja TinyASR (solo el código y el modelo de español), lo compila y deja todo en su lugar.
# Hace falta una vez, antes de ./construir.sh. Necesita git, cargo y el enlazador de MSVC (o lld-link).
set -e
cd "$(dirname "$0")"
VERSION=c2e03f26442ab2e4b9e14c3919a85eede2f86d84
MODELO=${1:-en-es-it-pt}
if [ ! -d .tinyasr/.git ]; then
  # Clon parcial: el repositorio completo trae más de 1 GB de modelos de otros idiomas.
  git clone --quiet --filter=blob:none --no-checkout https://github.com/dkaraush/tinyasr .tinyasr
fi
# Por la entrada estándar: como argumentos, Git Bash convertiría "/src/" en una ruta de Windows.
printf '%s\n' '/src/' '/include/' '/Cargo.*' '/LICENSE' "/models/$MODELO.tzf.gz" '/models/silero_vad.onnx.gz' |
  git -C .tinyasr sparse-checkout set --no-cone --stdin
git -C .tinyasr -c advice.detachedHead=false checkout --quiet "$VERSION"
(cd .tinyasr && cargo build --release --features c-api)
mkdir -p transcriptor/vendor/lib dist/modelos
cp .tinyasr/target/release/tinyasr.lib transcriptor/vendor/lib/
gunzip -c ".tinyasr/models/$MODELO.tzf.gz" > "dist/modelos/$MODELO.tzf"
gunzip -c .tinyasr/models/silero_vad.onnx.gz > dist/modelos/silero_vad.onnx
echo "listo: ahora ./construir.sh"
