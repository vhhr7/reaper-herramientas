"""Crea dist/Atajos-REAPER-estilo-Pro-Tools-<versión>.zip. Uso: python3 empaquetar.py"""
import zipfile
from pathlib import Path

VERSION = "1.2"
AQUI = Path(__file__).resolve().parent
salida = AQUI / "dist" / f"Atajos-REAPER-estilo-Pro-Tools-{VERSION}.zip"
salida.parent.mkdir(exist_ok=True)
archivos = {
    "KeyMaps/Estilo Pro Tools.ReaperKeyMap": AQUI / "KeyMaps/Estilo Pro Tools.ReaperKeyMap",
    "Scripts/PT separar clip.lua": AQUI / "Scripts/PT separar clip.lua",
    "Scripts/PT armar pistas.lua": AQUI / "Scripts/PT armar pistas.lua",
    "Scripts/PT solo XOR.lua": AQUI / "Scripts/PT solo XOR.lua",
    "Scripts/PT copiar clips.lua": AQUI / "Scripts/PT copiar clips.lua",
    "Scripts/PT cortar clips.lua": AQUI / "Scripts/PT cortar clips.lua",
    "Scripts/PT pegar clips.lua": AQUI / "Scripts/PT pegar clips.lua",
    "Scripts/PT tab siguiente.lua": AQUI / "Scripts/PT tab siguiente.lua",
    "Scripts/PT tab anterior.lua": AQUI / "Scripts/PT tab anterior.lua",
    "Scripts/PT tab a transitorios.lua": AQUI / "Scripts/PT tab a transitorios.lua",
    "Scripts/PT mover 1 cuadro atras.lua": AQUI / "Scripts/PT mover 1 cuadro atras.lua",
    "Scripts/PT mover 1 cuadro adelante.lua": AQUI / "Scripts/PT mover 1 cuadro adelante.lua",
    "Scripts/PT mover 6 cuadros atras.lua": AQUI / "Scripts/PT mover 6 cuadros atras.lua",
    "Scripts/PT mover 6 cuadros adelante.lua": AQUI / "Scripts/PT mover 6 cuadros adelante.lua",
    "LEEME.txt": AQUI / "LEEME.txt",
    "README.txt": AQUI / "README.txt",
    "LICENSE.txt": AQUI.parent / "LICENSE",
}
with zipfile.ZipFile(salida, "w", zipfile.ZIP_DEFLATED) as z:
    for nombre, origen in archivos.items():
        # Los .txt van con fin de línea de Windows para que se lean bien en cualquier sistema.
        datos = origen.read_bytes()
        if nombre.endswith(".txt"):
            datos = datos.replace(b"\n", b"\r\n")
            if not datos.isascii():
                datos = b"\xef\xbb\xbf" + datos
        info = zipfile.ZipInfo(nombre, (2026, 12, 25, 0, 0, 0))
        info.compress_type, info.external_attr = zipfile.ZIP_DEFLATED, 0o644 << 16
        z.writestr(info, datos)
print(salida)
