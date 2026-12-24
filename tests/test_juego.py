"""La cinta ejecutada con la BIOS y el BASIC de un MSX1 japones (variable MSX_BIOS). Necesita numpy, PIL y gcc. Sin BIOS, falla."""

import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas  # noqa: E402
import imagenes as I  # noqa: E402
import partida as J  # noqa: E402
import pinta as P  # noqa: E402
import sonidos  # noqa: E402
from maquina import Maquina  # noqa: E402

M = None


def maquina():
    """En la primera pantalla de teclas, recien encendida. Una sola para todos: por proceso solo cabe una."""
    global M
    if M is None:
        m = Maquina()
        J.arranca(m)
        M = m, m.guarda()
    M[0].pulsa()
    M[0].recupera(M[1])
    return M[0]


def va_a(m, escena, **mem):
    """TOCANDO la memoria: empieza en esa escena."""
    m.mem[J.ESCENAS] = escena - 1 & 255
    for k, v in mem.items():
        m.mem[int(k[1:], 16)] = v
    m.z.pc = J.ESCENA
    m.d.corre(0)
    return m.hasta_pc(J.TURNO, J.TECLAS_CALLE)


class Partida(unittest.TestCase):
    def test_entera_y_cotejada(self):
        """Las 20 escenas, solo con teclas y la cinta intacta; una de cada tres pantallas, comparada punto a punto con la pintada desde los datos."""
        global M
        M = None
        s = escenas.Estudio(compara=3)
        s.teclas()
        L, e = J.lee(), []
        p = J.Partida(s.m, lambda *q: s.hasta(*q))
        for k, l in enumerate(L):
            p.escena(l)
            e.append((s.m.w(J.PUNTOS), s.m.mem[J.VIDAS]))
        self.assertEqual(e[-1], (9492, 4))
        self.assertEqual([x[1] for x in e], [3] * 6 + [4] * 14)
        self.assertEqual([e[i][0] for i in (3, 7, 11, 15, 19)], [673, 1965, 3868, 6380, 9492])
        print("\n  %d pantallas cotejadas, %d puntos distintos; %d cuadros" % (s.c.vistas, s.c.distintos, s.m.cuadro))
        self.assertEqual((s.c.distintos, s.c.vistas > 2400), (0, True))


class Pantallas(unittest.TestCase):
    def igual(self, m, p, con=True):
        a, b = m.indices(con), p.indices(con)
        self.assertEqual(sum(x != y for x, y in zip(a, b)), 0)

    def test_titulo_y_barcelona(self):
        global M
        M = None
        m = Maquina()
        m.arranca()
        m.hasta_pc(0xB596, tope=9000)
        self.igual(m, I.titulo())
        for col in (9, 0x1B, 0x1C, 0x2F):
            while m.hasta_pc(0xB5F1, tope=9000) and m.z.b != col + 1:
                pass
            self.igual(m, I.barcelona(col))
        m.hasta_pc(0xB605)
        self.igual(m, I.barcelona(0x30))

    def test_teclas_y_golpes(self):
        m = maquina()
        for _ in range(4):
            m.hasta_pc(0xA4AF)
        self.igual(m, I.teclas_calle(4))
        m = maquina()
        m.pulsa("espacio")
        m.hasta_pc(J.PASO)
        m.pulsa()
        m.mem[J.KM], m.mem[J.PASOS] = 0, 63                            # tocando la memoria: el ultimo paso
        m.hasta_pc(0xA573)
        self.igual(m, I.golpes(), False)
        while not m.z.d & 1 and m.hasta_pc(0xA573):
            pass
        self.igual(m, I.golpes(True), False)

    def test_pisos(self):
        for s in (1, 2, 3):
            m = maquina()
            va_a(m, s + 1)
            self.igual(m, I.sala(s, enemigo=s == 3))


class Reglas(unittest.TestCase):
    def test_se_muere_de_cansancio(self):
        """Dando pisotones sin parar: 40 turnos, y nadie le ha tocado."""
        m = maquina()
        va_a(m, 2)
        v = []
        for _ in range(60):
            v.append(m.mem[J.ENERGIA])
            m.pulsa("espacio")
            if m.hasta_pc(J.TURNO, J.MUERE) == J.MUERE:
                break
        self.assertEqual(len(v), 40)
        self.assertEqual({a - b for a, b in zip(v, v[1:-1])}, {0, 10})

    def test_motos_en_cadena_en_el_nivel_11(self):
        def cuenta(nivel):
            m = maquina()
            m.mem[J.NIVEL] = nivel
            m.pulsa("espacio")
            m.hasta_pc(J.PASO)
            m.pulsa()
            ant, n = [0] * 5, 0
            for _ in range(128):
                if m.hasta_pc(J.PASO, J.ATROPELLO) == J.ATROPELLO:
                    m.mem[J.VIDAS] = 4
                    continue
                a = list(m.mem[0xA368:0xA36D])
                n += sum(x and not y for x, y in zip(a, ant))
                ant = a
            return n
        a, b = cuenta(10), cuenta(11)
        self.assertLess(a, 8)
        self.assertGreater(b, 30)

    def test_la_escena_256_empieza_de_nuevo(self):
        m = maquina()
        va_a(m, 255)
        self.assertEqual((m.mem[J.PISO], m.mem[0x93DE], m.mem[0x93E1]), (2, 128, 200))
        va_a(m, 256)
        self.assertEqual((m.mem[J.ESCENAS], m.mem[J.PISO], m.mem[0x93DE], m.mem[0x93E1]), (0, 3, 1, 100))
        self.assertEqual(sum(x != y for x, y in zip(m.indices(), I.sala(3, basic=1).indices())), 0)     # con la escalera de los otros pisos
        for _ in range(400):
            self.assertEqual(m.hasta_pc(J.TURNO, J.MUERE), J.TURNO)
            self.assertNotIn(m.mem[0x93CB], (0x1F, 0x3A))
        self.assertEqual(m.mem[J.ENERGIA], 199)

    def test_en_el_aire_solo_vale_el_ultimo_turno(self):
        """Tocando la memoria: el enemigo, clavado a cuatro medias casillas; la patada, pedida en cada turno del salto."""
        o = []
        for t in range(2, 10):
            m = maquina()
            va_a(m, 2)
            r = m.mem
            for i in range(1, 12):
                r[J.EX], r[J.ENEMIGO], r[0x93DF], r[J.ENERGIA], r[0x93CB] = r[J.X] + 4, 116, 255, 199, 0
                m.pulsa(*J.DIR["1" if i == 1 else "4" if i == t else "."])
                m.hasta_pc(J.TURNO)
                if m.w(J.PUNTOS):
                    o.append((t, m.w(J.PUNTOS)))
                    break
        self.assertEqual(o, [(9, 5)])

    def test_los_puntos_dan_la_vuelta(self):
        m = maquina()
        va_a(m, 2, _93B1=0xFA, _93B2=0xFF, _93B5=1)
        m.mem[J.ENEMIGO] = 0
        m.hasta_pc(J.ESCENA, tope=6000)
        self.assertEqual(m.w(J.PUNTOS), 94)

    def test_game_over(self):
        """Quieto en la calle: 184 pasos. Si no se toca nada, a la portada; con la barra, a elegir mando."""
        m = maquina()
        m.pulsa("espacio")
        m.hasta_pc(J.PASO)
        m.pulsa()
        n = 0
        while m.hasta_pc(J.PASO, J.FIN) == J.PASO:
            n += 1
        self.assertEqual(n, 184)
        m.hasta_pc(0x91B4)
        e = m.guarda()
        self.assertEqual(m.hasta(110, 120), 110)
        m.recupera(e)
        m.pulsa("espacio")
        self.assertEqual(m.hasta(110, 120), 120)


class Sonido(unittest.TestCase):
    def test_todos_suenan(self):
        r, (s, largo, vuelve, n) = sonidos.todos()
        self.assertEqual(len(r), 20)
        self.assertEqual((n, vuelve), (1250, 1))
        for k, (x, l) in r.items():
            self.assertTrue(any(8 <= a <= 10 and v for _, a, v in x), k)


if __name__ == "__main__":
    unittest.main()
