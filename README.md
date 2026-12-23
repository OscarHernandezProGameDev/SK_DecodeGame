# SK_DecodeGame

Prototipo en tercera persona para Windows con Unreal Engine 5.8 y C++.

Haz doble clic en **Jugar.bat** para abrir el juego en una ventana de 1280 × 720. Usa WASD para moverte, el ratón para girar la cámara, la barra espaciadora para saltar y Esc para salir.

## Actualizar el juego

El BAT abre la última versión empaquetada en `Build/Prototipo/Windows/`. Si falta el ejecutable, compila el proyecto y prepara el contenido. Esta primera ejecución requiere Unreal Engine 5.8, Visual Studio con C++ y los archivos de Git LFS. Si Unreal está en otra ubicación, define `UE_ROOT` con la ruta de la carpeta `UE_5.8`.

Tras cambiar código o contenido, cierra el juego y el editor y ejecuta `.\Jugar.bat recompilar` desde PowerShell en la raíz del proyecto. Para jugar en otro equipo, copia la carpeta `Windows` completa y abre `SK_DecodeGame.exe`.
