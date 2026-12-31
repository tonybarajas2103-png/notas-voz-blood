# Cómo está hecho

Son tres programas y un paquete compartido:

| Paquete | Programa | Cuándo vive |
| --- | --- | --- |
| `residente` | `notas-voz.exe` | Siempre. Escucha las teclas y graba. |
| `transcriptor` | `notas-voz-transcriptor.exe` | Se abre al terminar de grabar y se cierra al acabar. |
| `panel` | `notas-voz-panel.exe` | Mientras se ve la ventana. |
| `nucleo` | (biblioteca) | Notas, configuración, WAV y avisos entre programas. |

**Por qué tres.** Lo que está siempre abierto debe pesar casi nada, y ni el modelo ni la tarjeta gráfica hacen falta para esperar una tecla. Al cerrarse el transcriptor y el panel, Windows recupera toda su memoria.

## De la tecla al texto

1. `residente` registra las teclas con `RegisterHotKey` y se duerme en `GetMessage`. Windows lo despierta; no hay sondeos.
2. Al grabar, el micrófono entrega un trozo cada 0.2 s (16 kHz, mono, 16 bits), que se escribe de inmediato al WAV. Junto se crea `<audio>.wav.grabando`, que dice de qué nota es.
3. Al terminar se completa la cabecera del WAV y queda `<audio>.wav.pendiente` en lugar de `.grabando`. Menos de 0.4 s se descarta.
4. `transcriptor` procesa todos los `.pendiente`, del más viejo al más nuevo, y agrega cada texto a su nota.

Los `.pendiente` son la cola. Si algo se interrumpe siguen ahí, y al arrancar `residente` los retoma junto con cualquier `.grabando` que haya quedado de un corte. Un audio que hace fallar al transcriptor dos veces se anota como «no se pudo transcribir» y no se vuelve a intentar.

## Decisiones

- **`RegisterHotKey` y no un gancho de teclado.** Windows quita sin avisar los ganchos que tardan en responder, por ejemplo con la PC muy cargada. La desventaja es que la tecla deja de llegarles a los demás programas, y por eso el panel no acepta letras solas.
- **`CreateProcess` y no `WinExec`.** `WinExec` espera a que el programa nuevo revise sus mensajes. El transcriptor no lo hace, y la grabadora se quedaba sorda mientras tanto.
- **Notas en Markdown.** Se pueden leer y editar sin este programa. Lo que no tenga forma de apunte se ignora y se conserva.
- **Escrituras atómicas y un candado.** El panel, el transcriptor y la consola pueden escribir a la vez; pasan por `.candado` y reemplazan el archivo completo.

## Cómo se hablan los programas

- El panel y la consola le mandan mensajes a una ventana invisible del residente (`nucleo/avisos.blood`): recargar, pausar teclas, grabar y salir.
- El evento de Windows `NotasDeVozGrabando` está encendido mientras se graba.
- `.residente.json` guarda si las teclas y el micrófono funcionaron, para que el panel lo avise.
- Mientras capturas una tecla nueva, el residente suelta las suyas. Si el panel se cierra a medias, las recupera solo a los 20 segundos.
