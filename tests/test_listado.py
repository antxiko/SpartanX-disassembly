"""Lo que se afirma de la cinta, comprobado contra sus bytes y su listado. Sin numpy ni PIL."""

import hashlib
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402
import partida  # noqa: E402
import pinta  # noqa: E402
import programa  # noqa: E402
from formatos import G, P  # noqa: E402

INS = {}
with open(os.path.join(RAIZ, "src", "spartanx.asm"), encoding="utf-8") as _f:
    TXT = _f.read()
for _ln in TXT.split("\n"):
    _g = re.match(r"^\t(\S.*?)\s*;([0-9a-f]{4})", _ln)
    if _g and not _g.group(1).startswith("def"):
        INS[int(_g.group(2), 16)] = re.sub(r"\s+", " ", _g.group(1)).strip()


def textos(a):
    return [t.decode("ascii") for _, _, _, t in pinta.letreros(a)[0]]


def con_signo(b):
    return [x - 256 if x > 127 else x for x in b]


class Cinta(unittest.TestCase):
    def test_ficheros(self):
        self.assertEqual(hashlib.sha256(F.TODO).hexdigest()[:8], "9575e6fc")
        self.assertEqual((len(F.TODO), len(F.CARGADOR), len(F.RELLENO_BASIC), len(F.BIN), len(F.RELLENO)), (28854, 793, 7, 27984, 0))
        self.assertEqual(monta_cinta.monta(F.CARGADOR, F.BIN), F.TODO)

    def test_cabeceras_de_los_listados(self):
        for n in ("spartanx.asm", "cargador.asm"):
            with open(os.path.join(RAIZ, "src", n), encoding="utf-8") as f:
                self.assertIn("Spartan X", "".join(f.readlines()[:30]), n)

    def test_cargador(self):
        ls = {n: B.texto(b) for _, n, b in B.lineas(F.CARGADOR)[0]}
        self.assertEqual(set(ls), set(programa.NOTAS))
        self.assertEqual(len(ls), 11)
        self.assertIn('BLOAD"CAS:SP.BIN"', ls[100])
        self.assertIn("SS=(PEEK(&H9003)-1)MOD4", ls[140])
        self.assertIn("DEFUSR=PEEK(RF)*256+PEEK(RF+1)", ls[170])

    def test_la_cadena_de_tramos(self):
        """Los tres sitios que dejan en el buzon por donde seguir."""
        self.assertEqual([(a, INS[a - 3]) for a, i in INS.items() if i == "jp deja_y_vuelve"],
                         [(0x91C8, "ld de,093fdh"), (0x945A, "ld de,empieza_pelea"), (0xA4BD, "ld de,empieza_calle")])


class Textos(unittest.TestCase):
    def test_portada(self):
        self.assertEqual(textos(0x8F70), ["JACKIE CHAN", "IN", "bc", "SPARTAN de", "COMPUTER DESIGN BY T.OTSUKA", "COPYRIGHT (C)1985 BY PONY INC.", "KIKAKU TOHO-TOWA"])
        self.assertEqual(textos(0xB612) + textos(0xB63F), ["SPARTAN X", "BARCELONA IN SPAIN", "SILVIA", "HELP!"])

    def test_los_demas(self):
        self.assertEqual(textos(0x9038), ["ENERGY", "F", "E", "SCORE", "HI-SCORE", "FLOOR", "CHAN"])
        self.assertEqual(sum((textos(a) for a in (0x9004, 0x900D, 0x901B, 0x902E, 0x91CB, 0xA2F0, 0xA306)), []),
                         ["GOOD!", "VERY GOOD!", "CONGRAULATIONS!", "BONUS ", "GAME OVER", "HIT SPACE TO START", "COMPLETE."])
        self.assertEqual(textos(0xA183), [" SCORE          HI-SCORE        ", "SPARTAN X", "LEVEL", "DISTANCE", "KM", "JACKIE"])
        self.assertEqual(textos(0xA1D9), ["bc", "fghi  SPARTAN de  ihgf", "### KEY FUNCTION ###", "SPACE=JUMP", "LEFT    RIGHT"])
        self.assertEqual(textos(0xA230), ["*** KEY FUNCTION ***", "U&L   UP    U&R", "LEFT        RIGHT", "D&L   DOWN  D&R   SPACE", "PUNCH HIT", "30 PTS.", "KICK  HIT",
                                          "50 PTS.", "U+U&L,U&R", "JUMP PUNCH", "U+D&L,D&R", "JUMP KICK", "HIT SPACE TO START"])

    def test_restos_del_fuente(self):
        self.assertEqual((G(0xA7FE, 2), G(0xB67C, 4)), (b"H\r", b"L\rCL"))

    def test_la_ultima_partida_del_que_grabo(self):
        """Los valores que llevan las variables en la cinta: ver el informe."""
        self.assertEqual((P(0x93AF), P(0x93B1), G(0x93B3)[0], G(0x93B4)[0], G(0x93B6)[0], G(0x93B9)[0], G(0x9072)[0]), (1000, 312, 1, 2, 0, 0, 1))
        self.assertEqual((G(0x93E4)[0], G(0x93E0)[0], G(0x93E1)[0], G(0x93CB)[0]), (1, 55, 124, 0x2D))
        self.assertEqual((G(0x8FF0, 2).hex(), G(0x8FFF)[0]), ("93fd", 1))


class Reglas(unittest.TestCase):
    def test_lo_que_cuesta_moverse(self):
        d = {0x95B3: -15, 0x95C9: -10, 0x964E: 4, 0x9667: -20, 0x9696: 2, 0x96B3: -2, 0x96EA: -5, 0x9721: -12, 0x9760: -15, 0x9786: -20, 0x97A1: -10, 0x97D9: 3}
        for a, v in d.items():
            self.assertEqual(INS[a], "ld b,%03xh" % (v & 255), hex(a))

    def test_lo_que_quita_jackie(self):
        t = con_signo(G(0x93EB, 18))
        self.assertEqual([t[3 * i:3 * i + 3] for i in range(6)], [[-18, -12, -20], [-30, -25, -35], [-40, -32, -45], [-40, -30, -50], [-60, -50, -70], [-30, -25, -35]])

    def test_lo_que_quitan_ellos(self):
        self.assertEqual([INS[a] for a in (0x9A1D, 0x9A2D, 0x9A63, 0x9B0A, 0x9B1A, 0x9B4B, 0x9C0C, 0x9BDF, 0x9C43, 0x9DB3, 0x9DB8)],
                         ["ld %s,%03xh" % (r, v & 255) for r, v in (("a", -20), ("a", -12), ("b", -25), ("a", -25), ("a", -15), ("b", -30), ("b", -5), ("b", -20), ("b", -30),
                                                                    ("b", -40), ("b", -40))])

    def test_saltos_que_vuelven_al_suelo(self):
        self.assertEqual((sum(con_signo(G(0x93CE, 8))), sum(con_signo(G(0x93D6, 6)))), (0, 0))
        self.assertEqual(list(G(0xA398, 4)), [0x80, 0x68, 0x60, 0x6C])

    def test_dificultad(self):
        self.assertEqual([INS[a] for a in (0x9436 + 6, 0x943E, 0x944C, 0x944E, 0x9534, 0x9538, 0x9542, 0x954B)],
                         ["srl a", "inc a", "add a,064h", "cp 0c8h", "cp 00fh", "ld hl,00258h", "ld hl,02328h", "ld hl,01770h"])

    def test_desborde_de_las_motos(self):
        """0xA718: 4 x km + 20 en un byte. Con 59 da 0, y azar(0) es siempre 0: sale una moto cada vez que puede."""
        self.assertEqual([INS[a] for a in (0xA718, 0xA719, 0xA71A)], ["add a,a", "add a,a", "add a,014h"])
        self.assertEqual([(4 * k + 20) & 255 for k in (55, 58, 59, 60, 61)], [240, 252, 0, 4, 8])

    def test_lo_que_nadie_toca(self):
        for d in ("90a2", "93cc"):
            self.assertFalse([i for i in INS.values() if "0%sh" % d in i], d)
        self.assertEqual(sorted(a for a, i in INS.items() if "(0a362h)" in i), [0xA4CD, 0xA508, 0xA50C])
        self.assertEqual(G(0x90A2, 6).hex(), "cd9a9028fbc9")
        self.assertNotIn(b"\xa2\x90", F.BIN)

    def test_programa_en_las_figuras(self):
        """Las figuras 17 y 18 (0xB580-0xB67F) son la portada."""
        self.assertEqual((0xAA00 + 128 * 0x17, INS[0xB580], INS[0xB59F]), (0xB580, "ld de,08f70h", "ld de,0b612h"))

    def test_espejos(self):
        """De las 60 figuras de la izquierda, 49 son el espejo exacto y 4 lo son menos un punto."""
        rev = [int(format(b, "08b")[::-1], 2) for b in range(256)]
        d = []
        for n in range(0x3C):
            a, b = G(0xAA00 + 128 * n, 128), G(0xAA00 + 128 * (n + 0x3C), 128)
            e = bytes(rev[a[r * 32 + (3 - c) * 8 + y]] for r in range(4) for c in range(4) for y in range(8))
            d.append(sum(bin(x ^ y).count("1") for x, y in zip(e, b)))
        self.assertEqual((d.count(0), d.count(1)), (49, 4))

    def test_partida_guardada(self):
        r = partida.lee()
        self.assertEqual(len(r), 20)
        self.assertEqual({len(s) for s in r[0::4]}, {703, 1023, 1343, 1663, 1983})
        self.assertFalse(set("".join(r)) - set(".12345678F"))


if __name__ == "__main__":
    unittest.main()
