import os
from PIL import Image

carpeta = r"C:\Users\nicol\OneDrive\Documentos\AGOST  DIC 2026\ARQ COMPU\Proyectos En Gowin\Proyecto_23_DAC\src"

# Cambia "imagen.png" por el nombre exacto de tu archivo PNG
ruta_png = os.path.join(carpeta, "imagen.png")
ruta_mi = os.path.join(carpeta, "memoria.mi")

def png_a_mi_gowin(origen, destino, ancho=None, alto=None):
    img = Image.open(origen).convert("RGB")
    
    if ancho and alto:
        img = img.resize((ancho, alto), Image.Resampling.NEAREST)
    
    w, h = img.size
    pixeles = list(img.getdata())
    total_pixeles = w * h
    
    with open(destino, "w", encoding="utf-8") as f:
        f.write("#File_format=Hex\n")
        f.write(f"#Address_depth={total_pixeles}\n")
        f.write("#Data_width=16\n")
        
        for r, g, b in pixeles:
            rgb565 = ((r >> 3) << 11) | ((g >> 2) << 5) | (b >> 3)
            f.write(f"{rgb565:04X}\n")

    print(f"Listo: {w}x{h} ({total_pixeles} direcciones) guardadas en:\n{destino}")

png_a_mi_gowin(ruta_png, ruta_mi)

