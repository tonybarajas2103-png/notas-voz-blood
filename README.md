# Bloice Notes

Presionas una tecla, hablas, la vuelves a presionar, y lo que dijiste queda escrito en una nota. Mientras hablas lo vas viendo en una burbuja. Funciona encima de cualquier programa, también dentro de un juego. Todo se hace en tu PC: el audio nunca sale a internet.

![Panel](docs/img/panel.png)

Está escrito en [Blood](https://github.com/anomalyco/blood) y transcribe con [TinyASR](https://github.com/dkaraush/tinyasr), el modelo de voz a texto de Telegram. Es para Windows de 64 bits; se ha probado en Windows 11.

![Burbuja](docs/img/burbuja.png)

## Instalarlo

1. Baja el instalador de la [última versión](https://github.com/tonybarajas2103-png/bloice-notes/releases/latest) y ábrelo. No pide permisos de administrador.
2. Si Windows avisa que «protegió su PC», es porque el instalador no está firmado: **Más información → Ejecutar de todas formas**.
3. Al terminar se abre el panel y ya puedes grabar.

Entiende español, inglés, italiano y portugués; de fábrica viene en español. Para quitarlo, desinstálalo como cualquier programa: tus notas y audios se quedan.

## Usarlo

1. Abre **Bloice Notes** desde el menú Inicio. Al cerrar el panel sigue esperando la tecla, sin ventana.
2. Presiona <kbd>&lt;</kbd> para empezar (un pitido agudo) y otra vez para terminar (dos graves). Mientras tanto, la burbuja de abajo de la pantalla va mostrando lo que entiende. Unos segundos después el texto está en la nota.
3. Presiona <kbd>AltGr</kbd> + <kbd>&lt;</kbd> para abrir el panel, y otra vez, o <kbd>Esc</kbd>, para cerrarlo.

**¿Tu teclado no tiene la tecla <kbd>&lt;</kbd> junto al Shift izquierdo?** Pasa en los teclados en inglés. Escoge otra en **Ajustes**, por ejemplo <kbd>F8</kbd>, o usa el botón **Grabar**.

Las dos teclas se cambian en **Ajustes**: das clic en la tecla actual y presionas la nueva, sola o combinada. Las que sirven para escribir (letras, números, espacio) solo se aceptan con Ctrl, Alt o AltGr, porque una tecla registrada deja de llegarles a los demás programas.

La tecla de grabar también responde con Shift o Ctrl presionados, para que funcione mientras corres o te agachas en un juego.

### El texto en vivo

La burbuja no recibe clics ni teclas y se cierra sola. Si el panel está abierto, el texto también sale ahí. Es un borrador: al terminar se repasa el audio completo, y eso es lo que queda en la nota. Se apaga en **Ajustes → Burbuja mientras hablas**.

Un juego en pantalla completa *exclusiva* la tapa; en ventana sin bordes sí se ve.

### El panel

- A la izquierda están las notas con su contador de apuntes. El punto cian marca la activa, que es donde caen las grabaciones.
- **Crear** hace una nota nueva y la deja activa. **Grabar en esta** activa la que estás viendo.
- Cada apunte tiene acciones rápidas: **Audio** (abre el `.wav`), **Copiar** (y **Copiar todo** arriba de la nota) y **Borrar**. **Borrar nota** pide un segundo clic. Nada se destruye: texto y audio pasan a la carpeta `.borradas`.
- **Carpeta** abre los archivos.

![Ajustes](docs/img/ajustes.png)

**Palabras propias** es para nombres y términos que el dictado escribe mal. Pon solo los que de verdad falle: con listas largas o de palabras comunes empieza a oírlas donde no están.

## Dónde queda todo

En `%USERPROFILE%\NotasVoz`, o en la carpeta que diga la variable `NOTAS_VOZ_DIR`:

| Archivo | Qué es |
| --- | --- |
| `<nota>.md` | La nota, en Markdown normal. La puedes editar con lo que quieras. |
| `audios/<nota>/<fecha>-<hora>.wav` | El audio de cada apunte. |
| `.borradas/` | Lo que quitaste, con la fecha y el motivo. |
| `.config.json` | La configuración. |
| `.notas_voz.log` | Qué ha pasado y qué ha fallado. Incluye el texto de cada apunte, también de los que borres. |

Los audios no se borran solos: cada minuto ocupa unos 2 MB.

### Configuración

El panel cambia casi todo. Esto solo se cambia en `.config.json`; después corre `bloice-notes recargar`.

| Campo | De fábrica | Qué hace |
| --- | --- | --- |
| `max_segundos` | `300` | Corta la grabación si se te olvidó pararla. De 5 a 3600. |
| `fuerza_vocabulario` | `8.0` | Cuánto se favorecen las palabras propias. En nuestras pruebas, con 6 casi no corregía y con 10 ya inventaba. |
| `idioma` | `"es"` | Idioma del dictado. Tiene que haber un modelo que lo incluya en `modelos/`. |

## Desde la consola

Sirve para que un script o un asistente lea las notas y vaya quitando lo resuelto. El programa está en `%LOCALAPPDATA%\Programs\Bloice Notes`:

```
bloice-notes abrir                          lo prende si hace falta y muestra el panel
bloice-notes pendientes                      lista los apuntes: [nota] id  texto
bloice-notes hecho <nota> <id> "<motivo>"    quita uno y apunta por qué
bloice-notes estado                          dice si está prendido y si las teclas y el micrófono sirven
bloice-notes grabar                          empieza o termina, igual que la tecla
bloice-notes recargar                        vuelve a leer la configuración
bloice-notes salir                           lo apaga
```

## Cuánto consume

| | Memoria | Procesador |
| --- | --- | --- |
| Esperando la tecla | 8 MB (4 MB propios) | 0 |
| Grabando con texto en vivo | 60 a 70 MB, más 90 MB de la burbuja | un tercio de un núcleo |
| Transcribiendo | 129 MB como máximo | unos segundos |
| Con el panel abierto | 110 MB | solo mientras se ve |

El transcriptor, la burbuja y el panel son programas aparte que se cierran al terminar. Una grabación de 82 segundos tardó unos 3 segundos en quedar escrita. En 27 notas reales en español, el texto difirió un 5.6 % de las palabras respecto a Whisper large-v3.

## Si algo falla

- **La tecla no hace nada.** Abre el panel. Si dice *Apagado*, presiona **Encender**. Si otra aplicación ya usa la tecla, abajo lo dice; cámbiala en Ajustes.
- **No graba.** Revisa que Windows permita el micrófono a las aplicaciones de escritorio, en Configuración → Privacidad y seguridad → Micrófono.
- **Se fue la luz mientras grababas.** La próxima vez que se abra, transcribe lo que alcanzó a guardar.
- **No responde dentro de un programa abierto como administrador.** Abre `bloice-notes.exe` también como administrador.

## Para desarrollar

- [Compilar desde el código](docs/compilar.md)
- [Cómo está hecho y por qué](docs/arquitectura.md)

Blood todavía está en una versión muy temprana (0.0.28) y cambia sin avisar, así que el proyecto fija esa versión exacta.

## Licencia

[MIT](LICENSE): puedes usarlo, cambiarlo y compartirlo, conservando el aviso de autoría. El instalador incluye además TinyASR, Silero VAD y Blood, cada uno con su licencia; van en `TERCEROS.txt`.

## Créditos

- [TinyASR](https://github.com/dkaraush/tinyasr) y sus modelos: Apache 2.0.
- [Silero VAD](https://github.com/snakers4/silero-vad), que detecta dónde hay voz: MIT.
- [Blood](https://github.com/anomalyco/blood): MIT.
