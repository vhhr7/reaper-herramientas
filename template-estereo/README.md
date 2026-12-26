# Plantilla Estéreo para REAPER

Una plantilla para postproducción audiovisual en estéreo: 52 pistas con submezclas,
VCA, retornos y stems de diálogo, música, efectos y M&E ya ruteados. No trae plugins.

Descarga: <https://datawava.com/herramientas/template-reaper-estereo/>

## Instalación

1. En REAPER abre **Options > Show REAPER resource path**.
2. Copia ahí la carpeta `ProjectTemplates`. Si ya existe, combínalas; no la reemplaces.
3. Crea el proyecto desde **File > Project templates > Plantilla Estereo**.
4. Guárdalo con otro nombre y elige los cuadros por segundo de tu video en
   **Project Settings**. La plantilla viene a 30.

## Entregas

| Pista | Qué lleva |
|---|---|
| Mix | Toda la mezcla y el 2pip |
| DX | Diálogo, narración y 2pip |
| MX | Música y 2pip |
| FX | Efectos, ambientes, foley y 2pip |
| M&E | Música, efectos, ambientes y foley, antes del fader y sin 2pip |

Las pistas Print graban en tiempo real; las Commit se sacan por render. La guía
completa está en [`notas.txt`](notas.txt) y en las notas del proyecto.

## Archivos

- `ProjectTemplates/Plantilla Estereo.RPP`: la plantilla.
- `notas.txt`: el texto de las notas del proyecto, en español e inglés.
- `empaquetar.py`: crea el ZIP de la descarga en `dist/`.

Hecha con REAPER 7.86 y probada en Linux. En Mac y Windows todavía no se ha probado.

La organización de pistas parte de la plantilla estéreo de postproducción que incluye
Pro Tools. Pro Tools es una marca de Avid Technology, Inc. y REAPER es de Cockos
Incorporated. Este proyecto no tiene relación con ninguna de las dos empresas.
