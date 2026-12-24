#!/usr/bin/env python3
"""Una camara: cada vez que la cinta ejecutada (tools/maquina.py) va a pintar algo, lo pinta tambien aqui, desde los datos (tools/pinta.py),
y compara las dos pantallas punto a punto. Los cuadros que guarda son los pintados desde los datos, con el momento del MSX en que salen.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pinta as P  # noqa: E402

LETRA, FIGURA, DIBUJO, TAPA, SPRITES, GUARDA, REPONE, BARRA = 0x88C0, 0x8AC8, 0x8A39, 0x8A6A, 0x8BF7, 0x8CB3, 0x8CD3, 0xA107
LIMPIA, SIN_SPRITES, LLENA = (0x93FD, 0xA47D, 0xA52F), (0x9400, 0xA4B7, 0xA4E4, 0xB605), (0x94E8, 0x94F3, 0xA65C)
PORTADA, BARCELONA, PELEA, CALLE = 0xB580, 0xB59F, 0x945D, 0xA4C0      # donde entra el BASIC, con el fondo ya pintado
EVENTOS = (LETRA, FIGURA, DIBUJO, TAPA, SPRITES, GUARDA, REPONE, BARRA) + LIMPIA + SIN_SPRITES + LLENA + (PORTADA, BARCELONA, PELEA, CALLE)
TURNO, PASO, REPITE = 0x9531, 0xA583, 0x980A                           # un turno de la pelea, un paso de la calle, otra vida
COMPARA = (TURNO, PASO, 0xA4AF, 0xA579, 0xB5F1, 0xB596)


class Camara:
    def __init__(self, m, compara=1):
        """compara: una de cada cuantas pantallas se coteja; 0, ninguna."""
        self.m, self.p, self.cada = m, P.Pintor(), compara
        self.t, self.malas, self.vistas, self.distintos = [], [], 0, 0
        self.graba, self.ultimo, self.cuenta, self.repite = False, -99, 0, False

    def hasta(self, *finales, tope=20000):
        """Corre hasta una de esas direcciones y la devuelve; None si se acaba el tope de cuadros."""
        fin = self.m.cuadro + tope
        q = set(EVENTOS + COMPARA + (REPITE,) + finales)
        for d in q:
            self.m._para_pc[d] = 1
        try:
            while self.m.cuadro < fin:
                self.m.d.corre(min(4, fin - self.m.cuadro))
                d = self.m._parado.value
                if d < 0:
                    if self.graba and self.m.cuadro - self.ultimo >= 6:
                        self.foto()
                    continue
                d &= 0xFFFF
                if d in EVENTOS:
                    self.apunta(d)
                if d == REPITE:
                    self.repite = True                                 # 0x945D sin pasar por el BASIC
                if d in COMPARA:
                    self.cuenta += 1
                    if self.cada and self.cuenta % self.cada == 0:
                        self.compara()
                    if self.graba:
                        self.foto()
                if d in finales:
                    return d
        finally:
            for d in q:
                self.m._para_pc[d] = 0
        return None

    def foto(self):
        self.ultimo = self.m.cuadro
        self.t.append((self.m.reloj, bytes(self.p.v)))

    def apunta(self, q):
        z, p, r = self.m.z, self.p, self.m.mem
        hl, bc, de = z.h << 8 | z.l, z.b << 8 | z.c, z.d << 8 | z.e
        if q == LETRA:
            p.letra(z.l, z.b, z.c, z.a)
        elif q == FIGURA:
            p.figura(hl, z.b, z.c, z.a)
        elif q in (DIBUJO, TAPA):
            p.dibujo(hl, z.b, z.c, z.a, q == TAPA)
        elif q == SPRITES:
            p.sprites(hl, de, z.b, z.c, z.a)
        elif q == GUARDA:
            p.guarda(z.b, z.c)
        elif q == REPONE:
            p.repone(z.b, z.c)
        elif q == BARRA:
            p.barra(r[0x93B9])
        elif q in LIMPIA:
            p.limpia()
        elif q in SIN_SPRITES:
            p.sin_sprites()
        elif q in LLENA:
            p.llena(hl, bc, z.a)
        elif q == PORTADA:
            p.basic_portada()
        elif q == BARCELONA:
            p.basic_barcelona()
        elif self.repite:
            self.repite = False
        else:
            s = p.v[0x1B00:0x1B80]
            p.basic_escena((r[0x9003] - 1) % 4)
            p.v[0x1B00:0x1B80] = s

    def compara(self):
        self.vistas += 1
        a, b = self.p.indices(), self.m.indices()
        if a != b:
            d = [i for i in range(len(a)) if a[i] != b[i]]
            self.distintos += len(d)
            if len(self.malas) < 20:
                self.malas.append((self.m.cuadro, len(d), d[:8]))

    def toma(self):
        t, self.t = self.t, []
        return t


def gif(t, ruta, corte=None, escala=1, fin=None, pausa=0, minimo=2):
    """[(reloj del MSX, VRAM pintada)] a un GIF al ritmo del MSX, en centesimas acumuladas."""
    from PIL import Image
    ims, ini, ant, q = [], [], None, P.Pintor()
    for c, v in t:
        if v == ant:
            continue
        ant, q.v = v, bytearray(v)
        im = q.imagen()
        if corte:
            im = im.crop(corte)
        if escala > 1:
            im = im.resize((im.width * escala, im.height * escala), Image.NEAREST)
        cs = c * 100 / 3579545
        if ims and im.tobytes() == ims[-1].tobytes():
            continue
        if ims and cs - ini[-1] < minimo:                              # lo que dura menos de dos centesimas no cabe en un GIF
            ims[-1] = im
            continue
        ims.append(im)
        ini.append(cs)
    fin = (fin or t[-1][0]) * 100 / 3579545
    cs = [round(c - ini[0]) for c in ini + [max(fin, ini[-1] + minimo)]]
    dur = [max(2, b - a) * 10 for a, b in zip(cs, cs[1:])]
    dur[-1] += pausa * 10
    ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=dur, loop=0, optimize=False, disposal=1)
    return len(ims), sum(dur) / 1000
