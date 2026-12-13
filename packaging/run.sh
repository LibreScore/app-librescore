#!/bin/bash
HERE="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
export GIO_MODULE_DIR=/nonexistent
export GIO_USE_VFS=local
exec "$HERE/librescore" "$@"
