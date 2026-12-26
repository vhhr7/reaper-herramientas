"""Crea dist/Plantilla-Estereo-REAPER-<versión>.zip. Uso: python3 empaquetar.py"""
import zipfile
from pathlib import Path

VERSION = "1.0"
AQUI = Path(__file__).resolve().parent
salida = AQUI / "dist" / f"Plantilla-Estereo-REAPER-{VERSION}.zip"
salida.parent.mkdir(exist_ok=True)
archivos = {
    "ProjectTemplates/Plantilla Estereo.RPP": AQUI / "ProjectTemplates/Plantilla Estereo.RPP",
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
        info = zipfile.ZipInfo(nombre, (2026, 12, 26, 0, 0, 0))
        info.compress_type, info.external_attr = zipfile.ZIP_DEFLATED, 0o644 << 16
        z.writestr(info, datos)
print(salida)
