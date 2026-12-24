#!/usr/bin/env python3
"""Los GIF: la cinta jugada solo con el teclado en tools/maquina.py. Cada pantalla la pinta tools/pinta.py con los datos de la cinta y se compara
punto a punto con la de la maquina (tools/camara.py). El ritmo es el del MSX.

    escenas.py CARPETA [NOMBRE...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as J  # noqa: E402
from camara import Camara, gif  # noqa: E402
from maquina import Maquina  # noqa: E402

PISA = "33333.FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3FF33333FF33333FF33353....."   # para que el primero le pise: Jackie se cansa antes solo


class Estudio:
    """La maquina con la camara puesta. Guarda el principio de cada escena de la partida para partir de ahi."""

    def __init__(self, compara=1):
        self.m = Maquina()
        self.m.arranca()
        self.c = Camara(self.m, compara)
        self.log = []

    def hasta(self, *pcs):
        q = self.c.hasta(*pcs, tope=40000)
        assert q is not None, "no llega: PC %04X" % self.m.z.pc
        return q

    def teclas(self, mando="0"):
        self.hasta(0xB58B)
        self.m.pulsa("espacio")
        self.c.hasta(0xFFFF, tope=30)
        self.m.pulsa()
        self.m.hasta(130)
        self.m.cuadros(5)
        self.m.toca(mando)
        self.hasta(J.TECLAS_CALLE)

    def guarda(self):
        return self.m.guarda(), bytes(self.c.p.v), bytes(self.c.p.fondo)

    def recupera(self, e):
        self.m.recupera(e[0])
        self.c.p.v, self.c.p.fondo = bytearray(e[1]), bytearray(e[2])
        self.c.toma()
        self.log = []

    def juega(self, que, n=None, antes=None, fines=(J.PREMIO, J.MUERE, J.ATROPELLO, J.GOLPES, J.FIN)):
        """que: letras, o una funcion (memoria, turno) -> letra. Apunta en log (turno, donde empieza en la lista de cuadros, memoria)."""
        i = 0
        while n is None or i < n:
            q = self.m.z.pc if i == 0 and self.m.z.pc in (J.TURNO, J.PASO) else self.hasta(J.TURNO, J.PASO, *fines)
            if q not in (J.TURNO, J.PASO):
                return q
            self.log.append((len(self.c.t), bytes(self.m.mem[0x93AF:0x93FD]), bytes(self.m.mem[0xA360:0xA388])))
            if callable(que):
                l = que(self.m.mem, i)
            elif i < len(que):
                l = que[i]
            else:
                self.m.pulsa()
                return self.hasta(J.TURNO, J.PASO, *fines)
            self.m.pulsa(*J.DIR[l])
            i += 1
        return None

    def v(self, k, a):
        return self.log[k][1][a - 0x93AF]


def principal(d, solo=()):
    os.makedirs(d, exist_ok=True)
    s = Estudio()
    c, m = s.c, s.m
    L = J.lee()

    def saca(nombre, t, **kw):
        if solo and nombre not in solo:
            return
        n, dur = gif(t, os.path.join(d, nombre + ".gif"), **kw)
        print("  %-30s %4d cuadros, %6.1f s   (cotejadas %d pantallas, %d puntos distintos)" % (nombre + ".gif", n, dur, c.vistas, c.distintos), flush=True)

    # --- la portada y lo que sale si no se toca nada
    s.hasta(0xB58B)
    c.graba = True
    s.hasta(0xB59F)
    c.toma()
    s.hasta(0x89AE)                                                    # hasta el final de la primera melodia
    s.hasta(0xB605)
    saca("barcelona", c.toma(), pausa=150)
    s.teclas()
    c.toma()
    for _ in range(11):
        s.hasta(J.TECLAS_CALLE)
        c.foto()
    saca("teclas_calle", c.toma()[1:])

    # --- la partida: el principio de cada escena de la primera vuelta
    e = [s.guarda()]
    c.graba = False
    m.pulsa("espacio")
    s.hasta(J.PASO)
    m.pulsa()
    s.recupera(s.guarda())
    c.graba = True
    q = s.juega(L[0])
    t = c.toma()
    saca("juego_calle", t[s.log[330][0]:s.log[530][0]])
    k = next(i for i, x in enumerate(s.log) if x[2][0] == 0)
    saca("juego_llegada", t[s.log[k - 10][0]:], pausa=100)
    assert q == J.GOLPES
    c.toma()
    s.hasta(0xA573)
    t0 = m.reloj
    while m.reloj - t0 < 2 * 3579545 * 12:
        s.hasta(0xA573)
    saca("golpes", c.toma())
    c.graba = False
    m.pulsa("espacio")
    s.hasta(J.TURNO)
    m.pulsa()
    for piso in (1, 2, 3):
        e.append(s.guarda())
        c.graba = True
        s.recupera(e[-1])
        c.foto()
        s.juega(L[piso])
        s.hasta(J.ESCENA)
        saca("juego_piso_%d" % piso, c.toma(), pausa=50)
        c.graba = False
        if piso < 3:
            s.hasta(J.TURNO)
        else:
            s.hasta(J.TECLAS_CALLE)

    c.graba = True
    # --- atropellado, y el final de la partida
    s.recupera(e[0])
    m.pulsa("espacio")
    s.hasta(J.PASO)
    m.pulsa()
    s.juega(lambda r, i: ".", fines=(J.ATROPELLO,))
    s.hasta(J.PASO)
    s.hasta(J.PASO)
    saca("atropello", c.toma()[-70:], pausa=50)
    s.juega(lambda r, i: ".", fines=(J.FIN,))
    k = len(c.t) - 25
    s.hasta(0x91B4)
    c.foto()
    saca("game_over", c.toma()[k:], pausa=200)
    s.hasta(0xB58B)

    s.recupera(e[0])
    m.pulsa("espacio")
    s.hasta(J.PASO)
    m.pulsa()
    s.juega(lambda r, i: "F" if any(12 <= f <= 14 for f in r[0xA368:0xA36D]) else ".", n=330)
    k = [i for i in range(len(s.log)) if s.v(i, 0x93C3) == 2]
    print("     saltos en los pasos", k)
    saca("calle_salto", c.toma()[s.log[k[0] - 20][0]:s.log[k[0] + 90][0]])

    # --- el nivel 11, TOCANDO la memoria (0x93B3) antes de empezar la calle: a 60 y a 59 km salen motos sin parar
    s.recupera(e[0])
    m.mem[0x93B3] = 11
    m.pulsa("espacio")
    s.hasta(J.PASO)
    m.pulsa()
    s.juega("." * 150, n=150, fines=(J.FIN,))
    saca("nivel_11_motos", c.toma(), pausa=50)

    # --- los movimientos, en el piso 1 con el enemigo lejos
    for nombre, letras in (("jackie_anda", "3333333377777777"), ("jackie_salta", "1.........3331........"), ("jackie_punetazos", "22222222....."), ("jackie_patada", "4..4..4.."),
                           ("jackie_patada_atras", "66..44..66.."), ("jackie_voltereta", "3333333333338......."), ("jackie_punetazo_en_el_aire", "1..222......."),
                           ("jackie_patada_en_el_aire", "31..444......."), ("jackie_agachado", "55555...")):
        s.recupera(e[1])
        s.juega(letras, n=len(letras))
        saca(nombre, c.toma(), corte=(0, 40, 160, 144), escala=2)

    # --- lo que hace cada enemigo: se busca en la memoria el turno en que lo hace
    CB, C9, C0 = 0x93CB, 0x93C9, 0x93C0
    quieto = lambda r, i: "."                                          # noqa: E731
    cerca = lambda r, i: "2" if r[0x93DC] - r[0x93B7] < 6 else "."      # noqa: E731
    salta = lambda r, i: "1" if 8 <= r[0x93DC] - r[0x93B7] <= 13 else "."  # noqa: E731
    cansado = lambda r, i: PISA[i] if i < len(PISA) else "."           # noqa: E731
    encogido = lambda r, i: "5" if r[0x93DC] - r[0x93B7] > 3 else "."  # noqa: E731
    casos = [("primero_punetazo", 1, quieto, lambda k: s.v(k, CB) in (8, 0xA)), ("primero_patada", 1, quieto, lambda k: s.v(k, CB) == 0x19),
             ("primero_se_agacha", 1, cerca, lambda k: s.v(k, CB) == 0xB), ("primero_pisa", 1, cansado, lambda k: s.v(k, CB) == 0x10),
             ("segundo_punetazo", 2, quieto, lambda k: s.v(k, CB) == 0x2E), ("segundo_patada", 2, quieto, lambda k: s.v(k, CB) == 0x34),
             ("segundo_agarra", 2, quieto, lambda k: s.v(k, C9) == 1), ("segundo_levanta", 2, quieto, lambda k: s.v(k, C9) == 2),
             ("segundo_pisa", 2, quieto, lambda k: s.v(k, CB) == 0x35),
             ("tercero_estocada", 3, quieto, lambda k: s.v(k, CB) == 0x1F and s.v(k, 0x93C1) == 1),
             ("tercero_estocada_alta", 3, salta, lambda k: s.v(k, CB) == 0x1F and s.v(k, 0x93C1) == 0),
             ("tercero_tajo", 3, encogido, lambda k: s.v(k, CB) == 0x3B)]
    for nombre, piso, que, cond in casos:
        if solo and nombre not in solo:
            continue
        for espera in range(0, 40):                                    # si no sale, se anda un paso mas al empezar: cambia el sorteo
            s.recupera(e[piso])
            c.graba, c.cada = False, 0
            s.juega(lambda r, i: "3" if i < espera else que(r, i), n=300)
            k = next((i for i in range(len(s.log)) if cond(i)), None)
            if k:
                break
        else:
            print("  NO SALE", nombre)
            c.cada = 1
            continue
        s.recupera(e[piso])
        c.graba, c.cada = True, 1
        s.juega(lambda r, i: "3" if i < espera else que(r, i), n=k + (22 if "agarra" in nombre or "levanta" in nombre else 7),
                fines=(J.PREMIO, J.FIN))
        t = c.toma()
        saca(nombre, t[s.log[max(0, k - 7)][0]:])
        print("     turno", k, "espera", espera, flush=True)
    return c


if __name__ == "__main__":
    c = principal(sys.argv[1] if len(sys.argv) > 1 else "work/web/gif", sys.argv[2:])
    print("pantallas cotejadas: %d; puntos distintos: %d %s" % (c.vistas, c.distintos, c.malas[:5]))
