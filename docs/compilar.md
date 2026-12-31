# Compilar

## Lo que hace falta

- [Blood](https://github.com/anomalyco/blood/releases) **0.0.28** exactamente.
- Clang y `lld-link`, de [LLVM](https://github.com/llvm/llvm-project/releases) (se probó con 23.1.7).
- Las bibliotecas de MSVC y el SDK de Windows. Vienen con las Build Tools de Visual Studio. También se pueden bajar sin instalar nada con [xwin](https://github.com/Jake-Shadle/xwin), aceptando la licencia de Microsoft.
- Rust, para el objetivo `x86_64-pc-windows-msvc`. Solo se usa para TinyASR.
- Git Bash, para los scripts.

`blood`, `clang` y `cargo` deben estar en el `PATH`. Si usas xwin, las variables `INCLUDE` y `LIB` tienen que apuntar a lo que bajó.

## Pasos

```sh
./preparar.sh     # una vez: baja y compila TinyASR y deja el modelo en dist/modelos
./construir.sh    # compila los programas en dist/
```

La carpeta `dist` ya se puede copiar a donde quieras. Los cuatro programas y `modelos` tienen que quedar juntos.

`./construir.sh panel` compila uno solo, y `DESTINO=otra/carpeta ./construir.sh` los deja en otro lado. Windows no deja reemplazar un programa abierto: ciérralo antes (`bloice-notes salir`).

Para otro idioma, dale a `preparar.sh` el nombre de su [modelo](https://github.com/dkaraush/tinyasr/tree/main/models), por ejemplo `./preparar.sh fr-de`, y pon `"idioma": "fr"` en la configuración.

## Armar el instalador

Con [Inno Setup 6](https://jrsoftware.org/isinfo.php) instalado:

```sh
./empaquetar.sh 1.0.0                         # deja el instalador en salida/
ISCC=C:/ruta/a/ISCC.exe ./empaquetar.sh 1.0.0 # si ISCC no está en el PATH
```

Enlaza las bibliotecas de C dentro de los programas. Los que salen de `./construir.sh` a secas no las llevan: en otra PC pueden pedir el [Visual C++ Redistributable](https://aka.ms/vs/17/release/vc_redist.x64.exe).

## Probar

```sh
blood check          # tipos y permisos de todo
blood test nucleo    # notas, borrado y archivos WAV
```

Para probar sin tocar tus notas, usa otra carpeta y otras teclas:

```sh
mkdir -p /c/prueba && export NOTAS_VOZ_DIR=C:/prueba
echo '{"grabar":{"vk":135,"mods":0},"panel":{"vk":134,"mods":0}}' > /c/prueba/.config.json   # F24 y F23
./dist/bloice-notes.exe
```

El panel se puede dibujar a un archivo sin abrir la ventana:

```sh
./dist/bloice-notes-panel.exe --captura panel.png
./dist/bloice-notes-panel.exe --captura ajustes.png ajustes
./dist/bloice-notes-burbuja.exe --captura burbuja.png
```
