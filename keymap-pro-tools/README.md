# Estilo Pro Tools: atajos para REAPER

Un paquete para editar en REAPER como en una sesión de postproducción de Pro Tools:
un key map y 14 scripts cortos. No necesita SWS ni ReaPack.

Descarga: <https://datawava.com/herramientas/atajos-reaper/>

## Instalación

1. Guarda tus atajos: en REAPER presiona `?`, abre el menú **Key map** y expórtalos.
2. Abre **Options > Show REAPER resource path**.
3. Copia ahí las carpetas `KeyMaps` y `Scripts` del ZIP. Combínalas con las que ya
   existen; no las reemplaces. Los scripts van directamente en `Scripts`, sin
   subcarpeta: varias teclas dependen de ellos.
4. Presiona `?` otra vez, abre **Key map**, elige importar y selecciona
   `Estilo Pro Tools.ReaperKeyMap`.
5. Opcional: en la lista de acciones busca `PT seleccionar clips arrastrando` y
   ejecútala una vez. Para apagarla, ejecútala de nuevo.

## Atajos

En Mac, `Ctrl` es Cmd y `Alt` es Option.

### Editar clips

| Tecla | Qué hace |
|---|---|
| `B` | Separar en la selección de tiempo o razor edit; si no hay, en el cursor |
| `A` / `S` | Recortar el inicio / final hasta el cursor |
| `D` / `G` | Fade desde el inicio hasta el cursor / desde el cursor hasta el final |
| `F` | Crossfade en la selección de tiempo |
| `Ctrl+D` / `Ctrl+M` / `Ctrl+G` | Duplicar / mutear / agrupar |
| `,` / `.` | Mover los clips un cuadro atrás / adelante; sin clips seleccionados, el cursor |
| `M` / `/` | Lo mismo, seis cuadros |

### Copiar y pegar

| Tecla | Qué hace |
|---|---|
| `Ctrl+C` / `Ctrl+X` / `Ctrl+V` | Copiar, cortar y pegar en otra pista, en la misma posición |

Copia, baja con `;` y pega. Si los clips vienen de pistas separadas y seleccionas al
menos el mismo número de pistas de destino, van en orden a esas pistas, sin huecos.
Con menos destinos conservan la separación original.

### Moverse

| Tecla | Qué hace |
|---|---|
| `Tab` / `Shift+Tab` | Transitorio o borde de clip siguiente / anterior, en las pistas seleccionadas |
| `Ctrl+Tab` (en Mac, `Cmd+Option+Tab`) | Activar o apagar «Tab a transitorios» |
| `R` / `T` | Alejar / acercar el zoom horizontal |
| Rueda / `Alt` + rueda | Desplazar en vertical / zoom horizontal |
| `Enter` | Volver al inicio |
| `Enter` numérico | Crear un marcador |

### Pistas y mezcla

| Tecla | Qué hace |
|---|---|
| `P` / `;` | Pista anterior / siguiente |
| `Shift+P` / `Shift+;`, o `Shift+↑` / `Shift+↓` | Sumar la pista de arriba / abajo a la selección |
| `Shift+S` | Solo X-OR: cancela el solo anterior |
| `Shift+M` / `Shift+R` | Mute / armar para grabar |
| `Shift+I` | Cambiar el monitoreo de entrada |
| `Ctrl+=` | Mostrar u ocultar la mezcladora |

`Ctrl+Shift+↑` / `Ctrl+Shift+↓` también suman pistas a la selección.

## Antes de usarlos

- `A`, `S`, `D`, `G` y `F` actúan sobre los clips seleccionados; los atajos con
  `Shift` y letra, y `Tab`, sobre las pistas seleccionadas.
- Para `F`, la selección de tiempo debe cubrir la unión de los dos clips, y ambos
  necesitan audio de sobra a cada lado.
- Para elegir la pista de destino con el mouse, haz clic en su panel. Un clic en la
  zona de los clips mueve el cursor, y se pega ahí.
- Los cuadros dependen del proyecto (**File > Project Settings**). REAPER usa 30 si
  no los cambias.
- Para acumular solos, asigna `Shift+S` a `Track: Solo/unsolo tracks`. Los clics en
  el botón de solo siguen acumulando; `Ctrl+Alt` + clic cancela los demás.
- `Shift+I` recorre los modos de monitoreo de REAPER, incluido el automático.
- No añade Smart Tool, Playlists ni los modos Shuffle, Slip, Spot y Grid.

### Teclas de fábrica que cambian

Estas funciones siguen en la lista de acciones, donde puedes darles otra tecla:

- **Letras:** repetición (`R`), cambiar de toma (`T`), dividir (`S`), división
  dinámica (`D`), agrupar (`G`), barras de herramientas (`F`), marcador (`M`) y
  envolvente de paneo (`P`).
- **Con `Shift`:** dividir en la selección (`S`), insertar o editar marcador (`M`),
  crear región (`R`) y zoom de las formas de onda (`↑` / `↓`).
- **Con `Ctrl`:** mezcladora (`M`), seleccionar los clips del grupo (`G`), transitorio
  más cercano (`Tab`) y zoom vertical (`Ctrl+Shift+↑/↓`, que sigue en `Page Up/Down`).
- **Otras:** reproducir o pausar (`Enter`; usa la barra espaciadora) y mover la
  selección de tiempo (`,` y `.`).

## Desinstalación

Restaura los atajos de fábrica desde el menú **Key map**, o importa el respaldo del
paso 1. Si activaste la selección arrastrando, ejecuta antes su acción otra vez.

## Compatibilidad

Hecho con REAPER 7.86 y probado en Linux. En Mac y Windows todavía no se ha probado.

## Novedades

- **1.2:** copiar y pegar en la misma posición y en pistas contiguas, `Tab` a
  transitorios o bordes, movimiento por cuadros, selección de varias pistas,
  marcador en `Enter` numérico y selección de clips arrastrando.
- **1.1:** solo X-OR, mute, armar, monitoreo, clips, pistas y mezcladora.
- **1.0:** zoom, separar, recortar, fades, crossfade y transitorios.

---

Pro Tools es una marca de Avid Technology, Inc. y REAPER es de Cockos Incorporated.
Este proyecto no está afiliado a ninguna de las dos empresas.
