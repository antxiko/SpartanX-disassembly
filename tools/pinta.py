#!/usr/bin/env python3
"""Las pantallas de Spartan X pintadas con los datos de la cinta y las mismas reglas que sus rutinas, sin ejecutar nada.

Pintor() es una VRAM de SCREEN 2. Sus ordenes son las del juego -letra (0x88C0), figura (0x8AC8), dibujo (0x8A39), sprites (0x8BF7),
barra (0xA107), guarda y repone (0x8CB3, 0x8CD3)- y las del BASIC: LINE, PAINT y las cajas, punto a punto como los pone la BIOS.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from formatos import G  # noqa: E402

PALETA = [(0, 0, 0), (0, 0, 0), (33, 200, 66), (94, 220, 120), (84, 85, 237), (125, 118, 252), (212, 82, 77), (66, 235, 245),
          (252, 85, 84), (255, 121, 120), (212, 193, 84), (230, 206, 128), (33, 176, 59), (201, 91, 186), (204, 204, 204), (255, 255, 255)]
FIGURAS, LETRAS, SAT, SPR, COL = 0xAA00, 0x8D10, 0x1B00, 0x3800, 0x2000


def trazos(a):
    """La lista de puntos que hay en a, como la lee la linea 180 del BASIC: [[(x, y)...]...] y donde acaba."""
    r = []
    while True:
        t, a = [tuple(G(a, 2))], a + 2
        while True:
            x, y = G(a, 2)
            a += 2
            if y in (0xF0, 0xFF):
                break
            t.append((x, y))
        r.append(t)
        if y == 0xFF:
            return r, a


def letreros(a):
    """[(color, x, y, letras)] desde a, y donde acaba (0x889A)."""
    r = []
    while True:
        c, x, y = G(a, 3)
        f = a + 3
        while G(f)[0] not in (0xC2, 0xB5):
            f += 1
        r.append((c, x, y, G(a + 3, f - a - 3)))
        a = f + 1
        if G(f)[0] == 0xB5:
            return r, a


class Pintor:
    def __init__(self):
        self.v = bytearray(0x4000)
        self.fondo = bytearray(160)
        self.limpia()

    # ------------------------------------------------------------ la BIOS
    def limpia(self):
        """INIGRP, con COLOR 15,0,0."""
        v = self.v
        v[0:0x1800], v[0x2000:0x3800] = bytes(0x1800), bytes(0x1800)
        v[0x1800:0x1B00] = bytes(range(256)) * 3
        self.sin_sprites()

    def sin_sprites(self):
        """CLRSPR."""
        self.v[SPR:SPR + 0x800] = bytes(0x800)
        for i in range(32):
            self.v[SAT + 4 * i], self.v[SAT + 4 * i + 2], self.v[SAT + 4 * i + 3] = 209, 4 * i, 15

    def pon(self, d, b):
        for i, x in enumerate(b):
            self.v[d + i & 0x3FFF] = x

    def llena(self, d, n, x):
        self.pon(d, bytes([x]) * n)

    # ------------------------------------------------------------ el BASIC
    def cls(self):
        self.llena(0, 0x1800, 0)
        self.llena(COL, 0x1800, 0)

    def punto(self, d, m, c):
        """SETC (0x186C de la BIOS): los puntos m del byte d, de color c."""
        p, k = self.v[d], self.v[d + COL]
        if c == k & 15:
            self.v[d] = p & ~m & 255
        elif c == k >> 4:
            self.v[d] = p | m
        elif p | m == 255:
            self.v[d], self.v[d + COL] = p & ~m & 255, k & 0xF0 | c
        else:
            self.v[d], self.v[d + COL] = p | m, c << 4 | k & 15

    def tira(self, x, y, n, c):
        """NSETCX (0x1809): n puntos seguidos; los bytes enteros, de fondo."""
        while n:
            d, b = (y >> 3) << 8 | x & 0xF8 | y & 7, x & 7
            k = min(8 - b, n)
            if k == 8:
                self.v[d], self.v[d + COL] = 0, c
            else:
                self.punto(d, (255 >> b) & (255 << 8 - b - k) & 255, c)
            x, n = x + k, n - k

    def raya(self, x1, y1, x2, y2, c):
        """LINE (0x593C): empieza por el punto de mas arriba y, a igual altura, por el primero."""
        if y2 < y1:
            x1, y1, x2, y2 = x2, y2, x1, y1
        dx, dy, sx = abs(x2 - x1), y2 - y1, 1 if x2 >= x1 else -1
        mayor, menor = max(dx, dy), min(dx, dy)
        e, x, y = mayor // 2, x1, y1
        for _ in range(mayor + 1):
            self.punto((y >> 3) << 8 | x & 0xF8 | y & 7, 0x80 >> (x & 7), c)
            e += menor
            if e >= mayor:
                e -= mayor
                if dy >= dx:
                    x += sx
                else:
                    y += 1
            if dy >= dx:
                y += 1
            else:
                x += sx

    def caja(self, x1, y1, x2, y2, c):
        x1, x2, y1, y2 = min(x1, x2), max(x1, x2), min(y1, y2), max(y1, y2)
        for y in range(y1, y2 + 1):
            self.tira(x1, y, x2 - x1 + 1, c)

    def color(self, x, y):
        d = (y >> 3) << 8 | x & 0xF8 | y & 7
        k = self.v[d + COL]
        return k >> 4 if self.v[d] & 0x80 >> (x & 7) else k & 15

    def rellena(self, x, y, c):
        """PAINT hasta el borde de su propio color."""
        cola = [(x, y)]
        while cola:
            x, y = cola.pop()
            if self.color(x, y) == c:
                continue
            a = x
            while a and self.color(a - 1, y) != c:
                a -= 1
            b = x
            while b < 255 and self.color(b + 1, y) != c:
                b += 1
            self.tira(a, y, b - a + 1, c)
            for z in (y - 1, y + 1):
                if 0 <= z < 192:
                    cola += [(q, z) for q in range(a, b + 1) if self.color(q, z) != c]

    def lista(self, a, c):
        """GOSUB 180."""
        r, a = trazos(a)
        for t in r:
            for p, q in zip(t, t[1:]):
                self.raya(*p, *q, c)
        return a

    def basic_portada(self):
        """Linea 110, hasta USR1."""
        self.limpia()
        self.lista(0x8580, 8)
        for x in (20, 60, 80, 95, 105, 130, 165, 180, 200):
            self.rellena(x, 43, 8)

    def basic_barcelona(self):
        """Linea 110, detras de USR1."""
        self.cls()
        self.caja(0, 16, 255, 136, 7)
        self.caja(255, 136, 0, 191, 11)

    def basic_escena(self, ss):
        """Lineas 150 y 160: 0, la calle; 1 a 3, los pisos."""
        self.cls()
        if not ss:
            self.caja(0, 0, 255, 63, 7)
            self.caja(0, 64, 255, 191, 3)
            self.lista(0x87F6, 11)
            self.rellena(128, 65, 11)
            return
        a = self.lista(0x86B4, 15)
        if ss < 3:
            a = self.lista(self.lista(a, 0), 15)
            if ss == 2:
                self.lista(self.lista(a, 0), 10)

    # ------------------------------------------------------------ el juego, en casillas
    def _casillas(self, g, ancho, alto, d, corrida, baja, color):
        """g, filas de `ancho` casillas de 8 bytes; corridas media casilla a la derecha, hacia abajo, o las dos."""
        for f in range(alto):
            for k in range(ancho):
                for i in range(8):
                    b = g[(f * ancho + k) * 8 + i]
                    j = i + 4 if baja else i
                    a = d + f * 256 + k * 8 + (j & 7) + (256 if j > 7 else 0)
                    if corrida:
                        self.v[a] = self.v[a] & 0xF0 | b >> 4
                        self.v[a + 8] = b << 4 & 0xF0
                        self.v[a + 8 + COL] = color
                    else:
                        self.v[a] = b
                    self.v[a + COL] = color

    def letra(self, n, b, c, color):
        self._casillas(G(LETRAS + 8 * (n - 0x20), 8), 1, 1, (c >> 1) << 8 | (b >> 1) << 3, b & 1, c & 1, color)

    def letrero(self, a):
        for color, b, c, t in letreros(a)[0]:
            for i, n in enumerate(t):
                self.letra(n, b + 2 * i & 255, c, color)

    def numero(self, v, b, c, color, cifras=5):
        """0x9361 (cinco cifras y un 0) y 0x9383 (dos)."""
        if cifras == 5:
            self.letra(0x30, b + 10, c, color)
        for i in range(cifras):
            self.letra(0x30 + v // 10 ** (cifras - 1 - i) % 10, b + 2 * i, c, color)

    def figura(self, n, b, c, color):
        self._casillas(G(FIGURAS + 128 * n, 128), 4, 4, (c >> 1) << 8 | (b >> 1) << 3, b & 1, c & 1, color)

    def dibujo(self, a, col, fila, color, borra=False):
        w, h = G(a, 2)
        g = G(a + 2, w * h * 8)
        for f in range(h):
            d = (fila + f) * 256 + col * 8
            self.pon(d, bytes(w * 8) if borra else g[f * w * 8:(f + 1) * w * 8])
            self.llena(d + COL, w * 8, color)

    def guarda(self, b, c):
        d = c * 256 + (b >> 1) * 8
        self.fondo = bytearray(b"".join(self.v[d + 256 * f:d + 256 * f + 40] for f in range(4)))

    def repone(self, b, c):
        d = c * 256 + (b >> 1) * 8
        for f in range(4):
            self.pon(d + 256 * f, self.fondo[40 * f:40 * f + 40])

    def barra(self, e):
        """0xA107: una raya por cada 5 de energia, desde abajo."""
        for f in range(0x13, 0x18):
            self.llena(f << 8 | 0x18, 32, 0)
        for r in range(e // 5):
            y = 191 - r
            for k in range(4):
                self.v[(y >> 3) << 8 | 0x18 + 8 * k | y & 7] = 255

    def marcador(self, puntos, record, piso, vidas):
        """0x92FF."""
        self.numero(puntos, 0x18, 0x28, 0xB0)
        self.numero(record, 0x30, 0x28, 0xB0)
        self.numero(piso, 0x18, 0x2E, 0xF0, 2)
        for i in range(4):
            self.letra(0x66 + i, 0x28 + 2 * i, 0x2E, 0x70 if i < vidas else 0)

    def adornos(self, piso):
        """0x9492 a 0x94FF: puertas, lamparas, el marcador y PONYCA."""
        self.figura(0x53, 0x06, 0x14, 0xF0)
        if piso < 3:
            self.figura(0x53, 0x32, 0x07, 0xF0)
            if piso == 2:
                self.figura(0x82, 0x1C, 0x01, 0xF0)
        else:
            for n, b, c in ((0x80, 0x1C, 0x10), (0x81, 0x12, 0x15), (0x81, 0x26, 0x15), (0x82, 0x0E, 0x01), (0x82, 0x2C, 0x01)):
                self.figura(n, b, c, 0xF0)
        self.llena(0x3300, 0x500, 0x20)
        self.llena(0x3700, 0x100, 0x80)
        self.figura(0x83, 0x34, 0x28, 0x80)
        self.letrero(0x9038)

    # ------------------------------------------------------------ el juego, en sprites
    def sprites(self, n, grupo, b, c, color):
        """0x8BF7: una figura en cuatro sprites; b y c, en puntos."""
        g = G(FIGURAS + 128 * n, 128) if color and c != 0xD0 else bytes(128)   # no se ve, y el juego no cuida que figura pide
        d = SPR + 128 * grupo
        for q, (f, k) in enumerate(((0, 0), (0, 2), (2, 0), (2, 2))):  # en la figura, los cuartos; en el sprite, por columnas
            for col in range(2):
                for fil in range(2):
                    o = 32 * (f + fil) + 8 * (k + col)
                    self.pon(d + 32 * q + 16 * col + 8 * fil, g[o:o + 8])
            a = SAT + 16 * grupo + 4 * q
            self.pon(a, bytes([c + 8 * f & 255, b + 8 * k & 255, 16 * grupo + 4 * q, color]))

    # ------------------------------------------------------------ lo que se ve
    def indices(self, con_sprites=True):
        """256 x 192 indices de color, como los pinta el TMS9918 (cuatro sprites por linea)."""
        import numpy as np
        v = self.v
        w = np.frombuffer(bytes(v), np.uint8)
        n = w[0x1800:0x1B00].astype(int) + np.repeat(np.arange(3), 256) * 256
        q = (n[:, None] * 8 + np.arange(8)).reshape(24, 32, 8).transpose(0, 2, 1).reshape(192, 32)
        bits = np.unpackbits(w[q], axis=1)
        c = np.repeat(w[COL + q], 8, axis=1)
        o = bytearray(np.where(bits, c >> 4, c & 15).astype(np.uint8).tobytes())
        if con_sprites:
            for y in range(192):
                puesto, n = set(), 0
                for s in range(32):
                    sy, sx, sp, sc = v[SAT + 4 * s:SAT + 4 * s + 4]
                    if sy == 208:
                        break
                    f = y - sy - 1 & 255
                    if f > 15:
                        continue
                    n += 1
                    if n > 4:
                        break
                    if not sc & 15:
                        continue
                    a = SPR + 8 * (sp & 0xFC) + f
                    w = v[a] << 8 | v[a + 16]
                    x0 = sx - (32 if sc & 0x80 else 0)
                    for x in range(16):
                        if w & 0x8000 >> x and 0 <= x0 + x < 256 and x0 + x not in puesto:
                            puesto.add(x0 + x)
                            o[y * 256 + x0 + x] = sc & 15
        return bytes(o)

    def imagen(self, con_sprites=True):
        return imagen(self.indices(con_sprites))


def imagen(ix, ancho=256):
    from PIL import Image
    im = Image.frombytes("P", (ancho, len(ix) // ancho), ix)
    im.putpalette([v for c in PALETA for v in c] + [0] * 720)
    return im
