# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

SK_DecodeGame es un videojuego 3D desarrollado con Unreal Engine 5.8.

## Herramientas de desarrollo

- Abre `SK_DecodeGame.uproject` en Unreal Engine.
- Usa Visual Studio para programar en C++ los scripts y la lógica del juego. El módulo principal está en `Source/SK_DecodeGame/`.
- Usa Blender para crear y editar los objetos 3D del juego.

## Comandos (PowerShell, desde la raíz del repositorio)

Ajusta `$UE` si Unreal está instalado en otra carpeta.

```powershell
$UE = "$env:USERPROFILE\Epic Games\UE_5.8"
$Proyecto = "$PWD\SK_DecodeGame.uproject"

# Ejecutar el prototipo empaquetado sin abrir el editor
.\Jugar.bat

# Actualizar el paquete de Windows tras cambiar código o contenido y jugar
.\Jugar.bat recompilar

# Compilar para el editor (lo habitual al desarrollar)
& "$UE\Engine\Build\BatchFiles\Build.bat" SK_DecodeGameEditor Win64 Development "-Project=$Proyecto" -WaitMutex

# Compilar el juego sin editor
& "$UE\Engine\Build\BatchFiles\Build.bat" SK_DecodeGame Win64 Development "-Project=$Proyecto" -WaitMutex

# Generar la solución de Visual Studio (no se guarda en Git)
& "$UE\Engine\Build\BatchFiles\Build.bat" -projectfiles "-project=$Proyecto" -game

# Abrir el editor
& "$UE\Engine\Binaries\Win64\UnrealEditor.exe" $Proyecto
```

Cierra el editor antes de compilar por comandos: mantiene cargada la DLL del módulo y bloquea la compilación.

Todavía no hay pruebas automáticas ni linter. Cuando haya pruebas con el Automation Framework de Unreal, se ejecutan así. Pon el nombre completo para lanzar una sola, o un prefijo para lanzar un grupo:

```powershell
& "$UE\Engine\Binaries\Win64\UnrealEditor-Cmd.exe" $Proyecto --% -ExecCmds="Automation RunTest SK_DecodeGame.Grupo.Prueba;Quit" -unattended -nullrhi -nosplash -stdout
```

## Estructura

- El prototipo de tercera persona usa el mapa `/Game/ThirdPerson/Lvl_ThirdPerson`. Las clases C++ del personaje, el controlador y el modo de juego tienen sus Blueprints en `Content/ThirdPerson/Blueprints/`. Conserva las redirecciones de la plantilla en `Config/DefaultEngine.ini` mientras los assets las necesiten.
- Los dos targets, `SK_DecodeGame` (juego) y `SK_DecodeGameEditor` (editor), cargan ese mismo módulo. Las dependencias de otros módulos del motor se añaden en `Source/SK_DecodeGame/SK_DecodeGame.Build.cs`; los módulos propios nuevos se declaran también en el `.uproject`.
- La entrada usa Enhanced Input, que ya está entre las dependencias del módulo.

## Git

- Los assets binarios (`.uasset`, `.umap`, `.blend`, `.fbx`, texturas, audio) van por Git LFS según `.gitattributes`. Si añades un formato binario nuevo, regístralo ahí antes de subir el primer archivo.
- `.gitignore` excluye los `.png` y `.tga` dentro de `SourceArt/`: las texturas que deban versionarse tienen que ir en otra carpeta.
- Al abrir el proyecto, el editor añade a `Config/DefaultEngine.ini` una sección `AndroidFileServerRuntimeSettings` con un `SecurityToken`. No subas esa sección. Revisa el diff de ese archivo antes de cada commit.

## Sincronización de instrucciones

Mantén `AGENTS.md` y `CLAUDE.md` idénticos. Si modificas uno, aplica el mismo cambio al otro en la misma tarea. Antes de terminar, comprueba que ambos archivos tienen el mismo contenido.
