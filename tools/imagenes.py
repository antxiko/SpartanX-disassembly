#!/usr/bin/env python3
"""Las imagenes fijas, dibujadas con los datos de la cinta y las reglas de tools/pinta.py; no se ejecuta nada.

    imagenes.py CARPETA
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pinta as P  # noqa: E402
from formatos import G  # noqa: E402

GRIS = (48, 48, 72)


def titulo():
    p = P.Pintor()
    p.basic_portada()
    p.letrero(0x8F70)
    return p


def teclas_calle(paso=1):
    p = P.Pintor()
    p.letrero(0xA1D9)
    p.letrero(0xA2F0)
    p.sprites(0x30 if paso == 4 else 0x84 + paso, 0, 0x70, 0x5C if paso == 4 else 0x7C, 2)
    return p


def golpes(izquierda=False):
    """0xA52F."""
    p = P.Pintor()
    p.letrero(0xA230)
    p.figura(0x3D, 0x04, 0x16, 0x20)
    p.figura(0x01, 0x1C, 0x16, 0x20)
    for i in range(8):
        n, b, c = G((0xA3CD if izquierda else 0xA3B5) + 3 * i, 3)
        p.figura(n, b - 9, c + 1, 0x20)
    return p


def barcelona(paso):
    """0xB59F: el hombre va por la columna `paso`, de 9 a 0x30."""
    p = P.Pintor()
    p.basic_barcelona()
    p.letrero(0xB612)
    for col in (0x06, 0x16):
        p.dibujo(0xEE4E, col, 0x0B, 0x27)
    p.sprites(0x7F if paso >= 0x1C else 0x7A, 0, 4 * max(paso, 0x1C), 0x78, 15)
    p.sprites((paso & 3) + 1, 1, 4 * paso, 0x78, 4)
    if paso >= 0x1C:
        p.letrero(0xB608)
    if paso == 0x30:
        p.letrero(0xB63F)
    return p


def arbol(p, n):
    b, col, fila = G(0xA39A + 3 * n, 3)
    p.dibujo(0xEE00 | b, col, fila, 0xC3)


def calle(nivel=1, km=10, arboles=(), jackie=(0x84, 0x1C, 0x80), motos=(), edificio=0, puntos=0, record=1000, vidas=3):
    """motos: [(hueco, fase, X)]. edificio: 1 a 3."""
    p = P.Pintor()
    p.basic_escena(0)
    p.figura(0x83, 0x34, 0x04, 0x87)
    p.letrero(0xA183)
    p.numero(puntos, 0x0E, 0, 0xF0)
    p.numero(record, 0x32, 0, 0xF0)
    p.numero(nivel, 0x10, 0x06, 0xF7, 2)
    p.numero(vidas, 0x3A, 0x03, 0xF7, 2)
    p.numero(km, 0x08, 0x0B, 0x17, 2)
    if edificio:
        a, col, fila = ((0xEF10, 0x0F, 5), (0xEF42, 0x0E, 3), (0xF004, 0x0C, 1))[edificio - 1]
        p.dibujo(a, col, fila, 0xA7)
    for n in arboles:
        arbol(p, n)
    if km < 1 or arboles or edificio:
        p.llena(0x2700, 0x100, 0xC7 if km else 0xA7)
    if jackie:
        p.sprites(jackie[0], 0, 4 * jackie[1], jackie[2], 2)
    for h, fase, x in motos:
        p.sprites(0x72 + (fase - 1) // 5, h + 1, x, G(0xA388 + fase - 1)[0], (h + 1 >> 1) + 4)
    return p


def sala(piso, jackie=0, enemigo=True, basic=None):
    """basic: el SS de la linea 140; en la escena 256 vale -1 y el BASIC pinta la sala del piso 1."""
    p = P.Pintor()
    p.basic_escena(piso if basic is None else basic)
    p.adornos(piso)
    p.marcador(0, 1000, piso, 3)
    p.barra(199)
    if jackie is not None:
        p.sprites(jackie, 0, 4 * 3, 0x68, 2)
    if enemigo:
        if piso == 3:
            espadachin(p, 0x1B, 0x1D, 0x35)
        else:
            p.sprites((0x01, 0x28)[piso - 1] + 0x3C, 1, 4 * 0x35, 0x68, 4 if piso == 1 else 15)
    return p


def espadachin(p, n, hoja, x, izquierda=True):
    """0xA053: el cuerpo en casillas; la hoja, en sprites, ocho medias casillas por delante."""
    p.figura(n + 60 * izquierda, x, 0x1A, 0xF0)
    if hoja:
        p.sprites(hoja + 60 * izquierda, 1, 4 * (x + (-8 if izquierda else 8)), 0x68, 15)


def figura(n, color, fondo=GRIS):
    """Una figura suelta: 32 x 32 puntos."""
    from PIL import Image
    im = Image.new("RGB", (32, 32), fondo)
    g = G(P.FIGURAS + 128 * n, 128)
    for i, b in enumerate(g):
        x, y = i // 8 % 4 * 8, i // 32 * 8 + i % 8
        for k in range(8):
            if b & 0x80 >> k:
                im.putpixel((x + k, y), P.PALETA[color])
    return im


def suelto(a, color):
    from PIL import Image
    w, h = G(a, 2)
    im = Image.new("RGB", (8 * w, 8 * h), P.PALETA[color & 15])
    for i, b in enumerate(G(a + 2, 8 * w * h)):
        x, y = i // 8 % w * 8, i // (8 * w) * 8 + i % 8
        for k in range(8):
            if b & 0x80 >> k:
                im.putpixel((x + k, y), P.PALETA[color >> 4])
    return im


def fila(ims, escala=3, hueco=4, por=8, fondo=GRIS):
    from PIL import Image
    w, h = max(i.width for i in ims) + hueco, max(i.height for i in ims) + hueco
    n = min(por, len(ims))
    o = Image.new("RGB", (n * w + hueco, (len(ims) + por - 1) // por * h + hueco), fondo)
    for k, im in enumerate(ims):
        o.paste(im, (hueco + k % por * w, hueco + k // por * h + h - hueco - im.height))
    return o.resize((o.width * escala, o.height * escala), Image.NEAREST)


JACKIE = [0, 1, 2, 3, 4, 0xB, 5, 7, 6, 9, 0xA, 8, 0x1A, 0x11, 0x12, 0x13, 0x14, 0x15, 0x10, 0xD, 0xE, 0xC, 0xF]
PRIMERO = [0, 1, 2, 3, 4, 0x16, 8, 0xA, 0x19, 0xB, 0x10, 0xD, 0xE]
SEGUNDO = [0x28, 0x29, 0x2A, 0x2B, 0x2F, 0x2E, 0x34, 0x31, 0x27, 0x2C, 0x2D, 0x35, 0x32, 0x33]


def hoja_tercero():
    """El de la espada con su hoja: dos figuras juntas, 64 x 32."""
    from PIL import Image
    r = []
    for n, h in ((0x1B, 0x1D), (0x1C, 0x1D), (0x1B, 0x1E), (0x1F, 0x20), (0x1F, 0x21), (0x3A, 0), (0x3B, 0), (0x22, 0), (0x23, 0), (0x24, 0), (0x25, 0), (0x26, 0)):
        im = Image.new("RGB", (64 if h else 32, 32), GRIS)
        im.paste(figura(n, 15), (0, 0))
        if h:
            im.paste(figura(h, 15), (32, 0))
        r.append(im)
    return r


def letras():
    from PIL import Image
    r = []
    for n in range(0x20, 0x6A):
        im = Image.new("RGB", (8, 8), (0, 0, 0))
        for y, b in enumerate(G(P.LETRAS + 8 * (n - 32), 8)):
            for k in range(8):
                if b & 0x80 >> k:
                    im.putpixel((k, y), (255, 255, 255))
        r.append(im)
    return r


def main(d):
    from PIL import Image
    os.makedirs(d, exist_ok=True)

    def guarda(im, n):
        im = im.imagen() if isinstance(im, P.Pintor) else im
        im.save(os.path.join(d, n + ".png"))
        print("  %-26s %d x %d" % (n + ".png", im.width, im.height))
    guarda(titulo(), "titulo")
    guarda(teclas_calle(), "teclas_calle")
    guarda(golpes(), "golpes_derecha")
    guarda(golpes(True), "golpes_izquierda")
    guarda(barcelona(9), "barcelona_1")
    guarda(barcelona(0x30), "barcelona_2")
    guarda(calle(arboles=(1, 2, 3, 4, 5, 6, 7, 8), motos=((0, 3, 0x70), (1, 7, 0x60), (2, 11, 0x90), (3, 14, 0x58))), "calle")
    for e in (1, 2, 3):
        guarda(calle(km=0, edificio=e), "calle_edificio_%d" % e)
    for s in (1, 2, 3):
        guarda(sala(s), "piso_%d" % s)
    guarda(sala(3, basic=1), "piso_3_escena_256")
    guarda(fila([figura(n, 2) for n in JACKIE]), "figuras_jackie")
    guarda(fila([figura(n, 2) for n in (0x84, 0x85, 0x86, 0x87, 0x30, 0x6C)]), "figuras_jackie_calle")
    guarda(fila([figura(n, 2) for n in (0x78, 0x36, 0x37, 0x38, 0x39, 0x79, 0x7E)]), "figuras_jackie_escalera")
    guarda(fila([figura(n, 4) for n in PRIMERO]), "figuras_piso_1")
    guarda(fila([figura(n, 15) for n in SEGUNDO]), "figuras_piso_2")
    guarda(fila(hoja_tercero(), por=5), "figuras_piso_3")
    guarda(fila([figura(n, 15) for n in (0x7A, 0x7B, 0x7C, 0x7D, 0x7F)]), "figuras_silvia")
    guarda(fila([figura(n, c) for n, c in ((0x72, 4), (0x73, 5), (0x74, 5), (0x75, 6))]), "motos")
    guarda(fila([figura(n, 15) for n in (0x53, 0x54, 0x82, 0x80, 0x81)] + [figura(0x83, 8)], por=6), "adornos")
    guarda(fila([suelto(a, 0xC3) for a in (0xEE00, 0xEE0A, 0xEE1C, 0xEE4E)], fondo=P.PALETA[3]), "arboles")
    guarda(fila([suelto(a, 0xA7) for a in (0xEF10, 0xEF42, 0xF004)], fondo=P.PALETA[7]), "edificio")
    guarda(fila(letras(), hueco=2, por=16), "letras")
    guarda(fila([figura(n, 15) for n in (0x17, 0x18)], escala=4), "programa_en_las_figuras")
    # las tres salas seguidas, de abajo arriba no: de izquierda a derecha, solo la sala (144 puntos de alto)
    o = Image.new("RGB", (3 * 256, 144))
    for s in (1, 2, 3):
        o.paste(sala(s).imagen().crop((0, 0, 256, 144)), (256 * (s - 1), 0))
    guarda(o, "pisos")


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
