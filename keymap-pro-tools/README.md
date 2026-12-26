# Estilo Pro Tools: atajos para REAPER

Lleva a REAPER los atajos de edición de una tecla más usados en Pro Tools.
No necesita SWS ni ReaPack.

## Instalación

1. Exporta tus atajos actuales: en REAPER presiona `?` y usa el menú **Key map**.
2. En REAPER, abre **Options > Show REAPER resource path**.
3. Copia el contenido de `KeyMaps` y de `Scripts` en las carpetas del mismo nombre.
   Los scripts van directamente en `Scripts`, sin subcarpeta: `B`, `Shift+S`, `Shift+R`, `Tab`, mover por cuadros y copiar, cortar y pegar dependen de ellos.
4. Vuelve a la lista de acciones (`?`), menú **Key map**, elige importar y
   selecciona `Estilo Pro Tools.ReaperKeyMap`.

## Atajos

| Tecla | Qué hace |
|---|---|
| `R` / `T` | Alejar / acercar el zoom horizontal |
| `B` | Separar en la selección de tiempo o razor edit; si no hay, en el cursor |
| `A` / `S` | Recortar el inicio / final del clip hasta el cursor |
| `D` / `G` | Fade desde el inicio hasta el cursor / desde el cursor hasta el final |
| `F` | Crossfade en la selección de tiempo |
| `Tab` / `Shift+Tab` | Transitorio o borde de clip siguiente / anterior, en las pistas seleccionadas |
| `Ctrl+Tab` (en Mac, `Cmd+Option+Tab`) | Activar o apagar «Tab a transitorios»; apagado, `Tab` para solo en los bordes de clip |
| `,` / `.` | Mover un cuadro atrás / adelante los clips seleccionados o, si no hay, el cursor |
| `M` / `/` | Lo mismo, seis cuadros |
| `Enter` numérico | Crear un marcador |
| `Ctrl+C` / `Ctrl+X` / `Ctrl+V` | Copiar, cortar y pegar clips: con `;` o `P` se pegan en otra pista, en el mismo lugar |
| `Ctrl+D` | Duplicar los clips |
| `Ctrl+M` | Mutear los clips |
| `Ctrl+G` | Agrupar los clips |
| `P` / `;` | Pista anterior / siguiente |
| `Shift+P` / `Shift+;` | Sumar la pista de arriba / abajo a la selección |
| `Shift+↑` / `Shift+↓` | Lo mismo con las flechas; también con `Ctrl+Shift` |
| `Enter` | Volver al inicio |
| `Ctrl+=` | Mostrar u ocultar la mezcladora |
| `Shift+S` | Solo X-OR de las pistas seleccionadas: cancela el solo anterior |
| `Shift+M` | Mute de las pistas seleccionadas |
| `Shift+R` | Armar las pistas seleccionadas para grabar |
| `Shift+I` | Cambiar el monitoreo de entrada de las pistas seleccionadas |
| Rueda o dos dedos | Desplazar la sesión en vertical |
| `Alt` + rueda o dos dedos | Zoom horizontal |

En Mac, `Alt` es Option y `Ctrl` es Cmd.

## Diferencias con Pro Tools

- `A`, `S`, `D`, `G` y `F` actúan sobre los clips seleccionados.
- `Shift+S`, `Shift+M`, `Shift+R` y `Shift+I` actúan sobre las pistas seleccionadas.
- `Shift+S` trabaja en modo X-OR. Para acumular solos, asigna `Shift+S` a la acción
  `Track: Solo/unsolo tracks`. Los clics en el botón de solo siguen acumulando;
  con `Ctrl+Alt` + clic, REAPER también cancela los demás.
- Al copiar o cortar clips, el cursor va al inicio del primero y se selecciona su
  pista. Si haces clic en otro punto antes de pegar, se pegan ahí.
- Al pegar clips de varias pistas: si seleccionas al menos tantas pistas de destino
  como pistas de origen, van en orden a esas pistas, sin dejar huecos. Si no,
  conservan la separación original.
- Los cuadros dependen de los cuadros por segundo del proyecto (Project Settings).
  REAPER usa 30 si no los cambias.
- `Shift+I` recorre los modos de monitoreo de REAPER, incluido el automático;
  no es un simple encendido y apagado.
- Para `F`, la selección de tiempo debe cubrir la unión de los dos clips, y ambos
  necesitan audio de sobra a cada lado.
- Solo cambia los atajos: no añade Smart Tool, Playlists ni los modos
  Shuffle, Slip, Spot y Grid.
- Reemplaza las teclas de fábrica de repetición (`R`), cambiar de toma (`T`),
  dividir (`S`), división dinámica (`D`), agrupar (`G`) y barras de herramientas
  (`F`). También las de dividir en la selección (`Shift+S`), insertar o editar
  marcador (`Shift+M`) y crear región (`Shift+R`),
  la mezcladora (`Ctrl+M`, ahora en `Ctrl+=`), seleccionar los clips del grupo
  (`Ctrl+G`), la envolvente de paneo (`P`), reproducir o pausar (`Enter`), y el zoom de
  las formas de onda (`Shift+↑/↓`) y vertical (`Ctrl+Shift+↑/↓`, que sigue en
  `Page Up/Down`). Esas funciones siguen en la lista de acciones.

## Desinstalación

Restaura los atajos de fábrica desde el menú **Key map**, o importa el respaldo
del paso 1.

## Compatibilidad

Hecho con REAPER 7.86. Los atajos de teclado se probaron en Linux.

---

Pro Tools es una marca de Avid Technology, Inc. y REAPER es de Cockos Incorporated.
Este proyecto no está afiliado a ninguna de las dos empresas.
