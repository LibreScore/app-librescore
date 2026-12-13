#!/bin/bash
# Genera LibreScore-fixed.AppImage a partir del AppImage original.
# Uso: ./build_fixed_appimage.sh LibreScore.AppImage [salida.AppImage]
set -euo pipefail

ORIG="${1:?Uso: $0 LibreScore.AppImage [salida.AppImage]}"
OUT="${2:-LibreScore-fixed.AppImage}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ORIG_ABS="$(readlink -f "$ORIG")"
OUT_ABS="$(realpath -m "$OUT")"
APPIMAGETOOL="${APPIMAGETOOL:-appimagetool}"

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cd "$WORK"

# 1. Extraer el AppImage original
"$ORIG_ABS" --appimage-extract >/dev/null
cd squashfs-root

# 2. Quitar las librerías base que aporta el sistema
mkdir -p ../libs_bak
cd lib
for f in *.so*; do
    case "$f" in
        libflutter_linux_gtk.so|libapp.so|lib*_plugin.so|libstdc++.so.6|libgcc_s.so.1) ;;
        *) mv "$f" ../../libs_bak/ ;;
    esac
done
cd ..

# 3. Parchear solo el ejecutable (NO libapp.so)
patchelf --set-interpreter /lib64/ld-linux-x86-64.so.2 librescore
patchelf --set-rpath '$ORIGIN/lib' librescore

# 4. Lanzador propio
mv AppRun AppRun.orig
cp "$SCRIPT_DIR/run.sh" AppRun
chmod +x AppRun

# 5. Icono PNG (appimagetool exige PNG)
rsvg-convert -w 256 -h 256 share/icons/hicolor/scalable/apps/librescore.svg -o librescore.png
rm -f .DirIcon

# 6. Empaquetar
ARCH=x86_64 "$APPIMAGETOOL" --appimage-extract-and-run "$WORK/squashfs-root" "$OUT_ABS"
chmod +x "$OUT_ABS"
sha256sum "$OUT_ABS" > "$OUT_ABS.sha256"
echo "Creado: $OUT_ABS"
