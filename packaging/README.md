# Build de LibreScore para Ubuntu 26.04

El AppImage oficial no arranca en Ubuntu 26.04 (ventana negra, `Failed to start Flutter renderer`). Este script lo corrige usando las librerías base del sistema.

## Dependencias del sistema (ejecución)

    sudo apt install libgtk-3-0t64 libglib2.0-0t64 libgl1 libgl1-mesa-dri \
        libegl1 libegl-mesa0 libepoxy0 libwayland-client0 libx11-6 libfuse2t64

## Dependencias para construir

    sudo apt install patchelf librsvg2-bin
    # y appimagetool: https://github.com/AppImage/appimagetool/releases

## Construir

    ./build_fixed_appimage.sh LibreScore.AppImage LibreScore-fixed.AppImage

Usa el AppImage original, no el ya parcheado. Si `appimagetool` no está en el PATH:

    APPIMAGETOOL=/ruta/a/appimagetool-x86_64.AppImage ./build_fixed_appimage.sh LibreScore.AppImage

## Notas

- No modifiques `libapp.so`: parchearlo rompe el snapshot de Dart.
- El AppImage resultante no se incluye en el repositorio; se publica en Releases.
