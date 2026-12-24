#!/usr/bin/env python3
"""La partida: solo teclas. Una letra por turno (0x9531, la pelea) o por paso (0xA583, la calle): "." nada, "1" a "8" la direccion como la
da GTSTCK y "F" la barra. El juego no mira el reloj para nada: con las mismas letras sale siempre la misma partida.

    partida.py busca N      busca las N primeras escenas y las deja en tools/partida_final.txt
    partida.py juega        las juega en la maquina entera y cuenta como va

El buscador trabaja en una copia del juego sin esperas ni dibujo (los parches de abajo); la partida se juega despues con la cinta intacta.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina  # noqa: E402

FICHERO = os.path.join(AQUI, "partida_final.txt")
DIR = {"1": ("arriba",), "2": ("arriba", "derecha"), "3": ("derecha",), "4": ("abajo", "derecha"), "5": ("abajo",), "6": ("abajo", "izquierda"),
       "7": ("izquierda",), "8": ("arriba", "izquierda"), "F": ("espacio",), ".": ()}
TURNO, PASO, ESCENA, PREMIO, MUERE, ATROPELLO, TECLAS_CALLE, GOLPES, FIN = 0x9531, 0xA583, 0x941B, 0x98CF, 0x97E5, 0xA7DC, 0xA4A9, 0xA573, 0x919A
SEMILLA, ESCENAS, PUNTOS, NIVEL, PISO, VIDAS, X, Y, ENERGIA = 0x8AC6, 0x9003, 0x93B1, 0x93B3, 0x93B4, 0x93B6, 0x93B7, 0x93B8, 0x93B9
EX, EY, ENEMIGO, KM, PASOS = 0x93DC, 0x93DD, 0x93E0, 0xA360, 0xA361
# ret a la entrada de las esperas, los sonidos y los dibujos; la letra tiene que dejar B dos mas alla
PARCHES = {0x93A6: b"\xC9", 0x8A0B: b"\xC9", 0x89A5: b"\xC9", 0x8BF7: b"\xC9", 0x8AC8: b"\xC9", 0x8A39: b"\xC9", 0x8A6A: b"\xC9", 0xA107: b"\xC9",
           0x8CB3: b"\xC9", 0x8CD3: b"\xC9", 0x924E: b"\xC9", 0x88C0: b"\x04\x04\xC9"}


def arranca(m, mando="0"):
    """De encender a la primera pantalla de teclas (0xA4A9)."""
    m.arranca()
    m.hasta_pc(0xB58B, tope=9000)
    m.pulsa("espacio")
    m.hasta(120)
    m.pulsa()
    m.hasta(130)
    m.cuadros(5)
    m.toca(mando)
    m.hasta_pc(TECLAS_CALLE)


def lee(ruta=FICHERO):
    with open(ruta, encoding="utf-8") as f:
        return [l.split()[-1] for l in f.read().split("\n") if l and l[0] != "#"]


class Partida:
    """Juega las letras en una maquina cualquiera. avanza(...) es quien la hace correr hasta una direccion."""

    def __init__(self, m, avanza=None):
        self.m = m
        self.avanza = avanza or (lambda *pcs: m.hasta_pc(*pcs, tope=30000))

    def escena(self, letras):
        """Una escena entera, desde su 0x941B (o la pantalla de teclas) hasta la siguiente; la direccion en que se queda."""
        for l in letras:
            q = self.avanza(TURNO, PASO, TECLAS_CALLE, GOLPES, FIN)
            while q == TECLAS_CALLE:
                self.m.pulsa("espacio")
                q = self.avanza(TURNO, PASO, GOLPES, FIN)
            if q in (GOLPES, FIN):
                raise RuntimeError("sobran letras")
            self.m.pulsa(*DIR[l])
        self.m.pulsa()
        q = self.avanza(ESCENA, GOLPES, FIN, TURNO, PASO)
        if q == GOLPES:
            self.m.pulsa("espacio")
            q = self.avanza(ESCENA)
            self.m.pulsa()
        assert q == ESCENA, hex(q)


class Buscador:
    def __init__(self):
        self.m = Maquina()
        arranca(self.m)
        for a, b in PARCHES.items():
            for i, x in enumerate(b):
                self.m.mem[a + i] = x

    def turno(self, e, l, *fines):
        """Desde el estado e (parado al principio de un turno), un turno con esa letra."""
        self.m.recupera(e)
        self.m.pulsa(*DIR[l])
        return self.m.hasta_pc(*fines)

    def hacia(self, e, fines, letras, nota, clave, ancho, tope, vale):
        """Busqueda en haz. nota: cuanto mas baja, mejor."""
        haz, m = [(0, "", e)], self.m
        for t in range(tope):
            sig, buenos = {}, []
            for _, s, e in haz:
                for l in letras(m, e):
                    q = self.turno(e, l, *fines)
                    r = vale(m, q)
                    if r is None:
                        continue
                    k, n = clave(m), nota(m, s + l)
                    if r:
                        buenos.append((n, s + l, m.guarda()))
                    elif k not in sig or sig[k][0] > n:
                        sig[k] = (n, s + l, m.guarda())
            if buenos:
                return min(buenos, key=lambda b: b[0])
            haz = sorted(sig.values(), key=lambda b: b[0])[:ancho]
            if not haz:
                return None
        return None

    def pelea(self, e, ancho=60):
        w = lambda m: m.mem                                            # noqa: E731

        def nota(m, s):
            r = w(m)
            if r[0x93BE]:
                return -r[ENERGIA] - 1000
            return 1.5 * r[ENEMIGO] - r[ENERGIA] + abs(r[X] - r[EX]) * 0.5 + (60 if r[0x93C5] else 0)

        def vale(m, q):
            return None if q in (MUERE, FIN) else q == PREMIO

        def clave(m):
            r = w(m)
            return tuple(r[a] for a in (SEMILLA, SEMILLA + 1, X, Y, ENERGIA, EX, ENEMIGO, 0x93C0, 0x93CB, 0x93C3, 0x93C8, 0x93BB, 0x93DF, 0x93BD, 0x93C7))

        def letras(m, e):
            m.recupera(e)
            r = w(m)
            if r[0x93BE] or r[0x93C9] or r[0x93C8] or r[0x93C5]:
                return "."
            if r[0x93C3]:
                return ".2468" if not r[0x93C4] and r[0x93C3] > 1 else "."
            return ".12345678F"
        return self.hacia(e, (TURNO, PREMIO, MUERE), letras, nota, clave, ancho, 700, vale)

    def calle(self, e, ancho=12):
        def nota(m, s):
            r = m.mem
            return abs(r[X] - 0x1C) + 6 * sum(c == "F" for c in s[-40:]) + sum(a != b for a, b in zip(s[-20:], s[-19:]))

        def vale(m, q):
            return None if q in (ATROPELLO, FIN) else q == GOLPES

        def clave(m):
            r = m.mem
            return r[X], r[0x93C3], r[0xA366], r[SEMILLA], r[SEMILLA + 1]

        def letras(m, e):
            m.recupera(e)
            r = m.mem
            if r[0x93C3]:
                return "."
            peligro = any(r[0xA368 + i] > 9 for i in range(5))
            return ".37F" if peligro else ".37" if r[X] != 0x1C else "."
        return self.hacia(e, (PASO, GOLPES, ATROPELLO), letras, nota, clave, ancho, 6000, vale)

    def busca(self, n):
        m, r = self.m, []
        for k in range(1, n + 1):
            q = m.hasta_pc(TURNO, PASO, TECLAS_CALLE, tope=30000)
            if q == TECLAS_CALLE:
                m.pulsa("espacio")
                m.hasta_pc(PASO, tope=30000)
                m.pulsa()
            calle = m.mem[PISO] == 0
            e = m.guarda()
            ancho = 12 if calle else 60
            while True:
                b = (self.calle if calle else self.pelea)(e, ancho)
                if b or ancho > 2000:
                    break
                ancho *= 4
            assert b, "no sale la escena %d" % k
            m.recupera(b[2])
            m.pulsa()
            r.append(b[1])
            if calle:
                m.pulsa("espacio")
                m.hasta_pc(ESCENA, tope=30000)
                m.pulsa()
            print("escena %2d %-6s %4d turnos  energia %3d  puntos %5d0  vidas %d" % (k, "calle" if calle else "piso %d" % m.mem[PISO], len(b[1]), m.mem[ENERGIA],
                  m.w(PUNTOS), m.mem[VIDAS]), flush=True)
            escribe(r)
        return r


def escribe(r):
    with open(FICHERO, "w", encoding="utf-8", newline="\n") as f:
        f.write("# Una linea por escena: nivel, sitio y una letra por turno (ver tools/partida.py)\n")
        for i, s in enumerate(r):
            f.write("%d %s %s\n" % (i // 4 + 1, ("calle", "piso1", "piso2", "piso3")[i % 4], s))


def juega(m, letras, cada=None):
    p = Partida(m)
    for k, s in enumerate(letras):
        p.escena(s)
        r = m.mem
        print("escena %2d: %4d turnos, cuadro %6d, puntos %d0, vidas %d" % (k + 1, len(s), m.cuadro, m.w(PUNTOS), r[VIDAS]), flush=True)


if __name__ == "__main__":
    if sys.argv[1:2] == ["busca"]:
        Buscador().busca(int(sys.argv[2]))
    else:
        m = Maquina()
        arranca(m)
        juega(m, lee())
