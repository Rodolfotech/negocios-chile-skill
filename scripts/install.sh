#!/usr/bin/env bash
# Instala la skill y el agente de negocios en un proyecto de Claude Code.
#
# Uso:
#   ./scripts/install.sh [ruta_del_proyecto]          # por defecto: directorio actual
#   ./scripts/install.sh [ruta_del_proyecto] --force  # sobrescribe si ya existen
#   ./scripts/install.sh --global                     # instala en ~/.claude (todos los proyectos)

set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_SKILL="$SRC_DIR/.claude/skills/asistente-supervivencia-negocios"
SRC_AGENT="$SRC_DIR/.claude/agents/experto-negocios-digitales.md"

TARGET=""
FORCE=0
GLOBAL=0

for arg in "$@"; do
  case "$arg" in
    --force) FORCE=1 ;;
    --global) GLOBAL=1 ;;
    -h|--help)
      sed -n '2,8p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
      exit 0 ;;
    *) TARGET="$arg" ;;
  esac
done

if [[ "$GLOBAL" -eq 1 ]]; then
  DEST="$HOME/.claude"
else
  TARGET="${TARGET:-$PWD}"
  if [[ ! -d "$TARGET" ]]; then
    echo "Error: la ruta no existe: $TARGET" >&2
    exit 1
  fi
  DEST="$(cd "$TARGET" && pwd)/.claude"
fi

install_path() {
  local src="$1" dst="$2"
  if [[ -e "$dst" && "$FORCE" -ne 1 ]]; then
    echo "Ya existe, se omite (usa --force para reemplazar): $dst"
    return 0
  fi
  rm -rf "$dst"
  mkdir -p "$(dirname "$dst")"
  cp -r "$src" "$dst"
  echo "Instalado: $dst"
}

install_path "$SRC_SKILL" "$DEST/skills/asistente-supervivencia-negocios"
install_path "$SRC_AGENT" "$DEST/agents/experto-negocios-digitales.md"

echo
echo "Listo. Abre Claude Code en el proyecto (o reinicia si ya estaba abierto)."
echo "Skill: se activa sola con frases como 'ayúdame con mi negocio'."
echo "Agente: pídelo, por ejemplo: 'usa el experto en negocios digitales para...'."
