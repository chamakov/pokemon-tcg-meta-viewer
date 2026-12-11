#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ARCHIVE="${ROOT_DIR}/dist/pokemon-tcg-meta-viewer.zip"
VIEWER_DIR="${ROOT_DIR}/viewer"
PORT="${PORT:-8080}"

usage() {
  cat <<'EOF'
Pokémon TCG Meta Viewer — Local Launcher (ES / EN)

Uso / Usage:
  ./launch.sh            Extrae (si hace falta) y abre el dashboard en el navegador / Extract & open locally
  ./launch.sh --serve    Extrae y levanta servidor local HTTP en http://localhost:8080 / Extract & serve via HTTP
  ./launch.sh --extract  Solo extrae el paquete en ./viewer/ / Extract only into ./viewer/
  ./launch.sh --pack     Re-comprime ./viewer/ en dist/pokemon-tcg-meta-viewer.zip / Re-pack ./viewer/
  ./launch.sh --clean    Elimina la carpeta extraída ./viewer/ para ahorrar espacio / Remove extracted ./viewer/
EOF
}

extract_bundle() {
  if [[ ! -f "${ARCHIVE}" ]]; then
    echo "Error: Archive not found at ${ARCHIVE}" >&2
    exit 1
  fi
  if [[ ! -f "${VIEWER_DIR}/index.html" ]]; then
    echo "Extrayendo / Extracting ${ARCHIVE} -> ${VIEWER_DIR} ..."
    rm -rf "${VIEWER_DIR}"
    mkdir -p "${VIEWER_DIR}"
    unzip -q "${ARCHIVE}" -d "${VIEWER_DIR}"
    echo "Listo / Ready: ${VIEWER_DIR}/index.html"
  fi
}

open_url() {
  local target="$1"
  if command -v open >/dev/null 2>&1; then
    open "${target}"
  elif command -v xdg-open >/dev/null 2>&1; then
    xdg-open "${target}" >/dev/null 2>&1 &
  else
    echo "Abre manualmente en tu navegador / Open in browser: ${target}"
  fi
}

case "${1:-}" in
  -h|--help)
    usage
    ;;
  --clean)
    rm -rf "${VIEWER_DIR}"
    echo "Carpeta ./viewer/ eliminada / Removed ./viewer/."
    ;;
  --extract)
    rm -rf "${VIEWER_DIR}"
    extract_bundle
    ;;
  --pack)
    if [[ ! -f "${VIEWER_DIR}/index.html" ]]; then
      echo "Error: ./viewer/index.html no existe / does not exist." >&2
      exit 1
    fi
    mkdir -p "${ROOT_DIR}/dist"
    (cd "${VIEWER_DIR}" && zip -qr -9 "${ARCHIVE}" .)
    echo "Paquete comprimido / Packed: ${ARCHIVE}"
    ;;
  --serve)
    extract_bundle
    if ! command -v python3 >/dev/null 2>&1; then
      echo "python3 no encontrado; abriendo archivo local / python3 not found, opening file directly..."
      open_url "${VIEWER_DIR}/index.html"
      exit 0
    fi
    echo "Sirviendo localmente en / Serving locally at http://localhost:${PORT} (Ctrl+C para detener / Ctrl+C to stop)"
    (sleep 1 && open_url "http://localhost:${PORT}/") &
    python3 -m http.server -d "${VIEWER_DIR}" "${PORT}"
    ;;
  "")
    extract_bundle
    open_url "${VIEWER_DIR}/index.html"
    ;;
  *)
    echo "Opción desconocida / Unknown option: $1" >&2
    usage
    exit 1
    ;;
esac
