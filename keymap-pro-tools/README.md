# Estilo Pro Tools: atajos para REAPER

Lleva a REAPER los atajos de edición de una tecla más usados en Pro Tools.
No necesita SWS ni ReaPack.

## Instalación

1. Exporta tus atajos actuales: en REAPER presiona `?` y usa el menú **Key map**.
2. En REAPER, abre **Options > Show REAPER resource path**.
3. Copia el contenido de `KeyMaps` y de `Scripts` en las carpetas del mismo nombre.
   El script va directamente en `Scripts`, sin subcarpeta: la tecla `B` depende de él.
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
| `Tab` / `Shift+Tab` | Transitorio siguiente / anterior |
| Rueda o dos dedos | Desplazar la sesión en vertical |
| `Alt` + rueda o dos dedos | Zoom horizontal |

En Mac, `Alt` es la tecla Option.

## Diferencias con Pro Tools

- `A`, `S`, `D`, `G`, `F` y `Tab` actúan sobre los clips seleccionados.
- Para `F`, la selección de tiempo debe cubrir la unión de los dos clips, y ambos
  necesitan audio de sobra a cada lado.
- Solo cambia los atajos: no añade Smart Tool, Playlists ni los modos
  Shuffle, Slip, Spot y Grid.
- Reemplaza las teclas de fábrica de repetición (`R`), cambiar de toma (`T`),
  dividir (`S`), división dinámica (`D`), agrupar (`G`) y barras de herramientas
  (`F`). Esas funciones siguen en la lista de acciones.

## Desinstalación

Restaura los atajos de fábrica desde el menú **Key map**, o importa el respaldo
del paso 1.

## Compatibilidad

Hecho con REAPER 7.86. Los atajos de teclado se probaron en Linux.

---

Pro Tools es una marca de Avid Technology, Inc. y REAPER es de Cockos Incorporated.
Este proyecto no está afiliado a ninguna de las dos empresas.
