#!/bin/bash
HERE="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
export APPDIR="$HERE"

# Comandos de instalación/desinstalación: los gestiona el script setup
case "$1" in
  -h|--help|-i|--install|-u|-r|--uninstall|--remove)
    exec "$HERE/setup" "$@"
    ;;
esac

# Evita cargar los módulos de gvfs del sistema (causa del primer error)
export GIO_MODULE_DIR=/nonexistent
export GIO_USE_VFS=local
exec "$HERE/librescore" "$@"
