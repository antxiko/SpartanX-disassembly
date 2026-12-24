#!/usr/bin/env python3
"""Todos los sonidos, sacados ejecutando sus rutinas en tools/maquina.py. Lo que escriben en el PSG, con el momento exacto, va a
tools/psg_sintesis.py en tandas de 1/4410 de segundo.

    sonidos.py CARPETA
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import partida as J  # noqa: E402
from maquina import CICLOS_CUADRO, Maquina  # noqa: E402

HZ, RELOJ, VUELVE = 4410, 3579545, 0x8FF4                              # VUELVE: un hueco de ceros donde se para al volver
CUADRO = CICLOS_CUADRO
MELODIAS = {"melodia_empieza": 0x90E1, "melodia_piso": 0x90A8, "melodia_nivel": 0x911B, "melodia_game_over": 0x9104, "melodia_raptor": 0xB648, "melodia_socorro": 0xB65F}
EFECTOS = {"fx_punetazo": 0x9208, "fx_patada": 0x920D, "fx_golpe_dado": 0x9216, "fx_pisoton": 0x921B, "fx_agarre": 0x924B, "fx_por_los_aires": 0x9272,
           "fx_caida": 0x9239, "fx_derrota": 0x9286, "fx_victoria": 0x92B4}


class Oido:
    def __init__(self):
        self.m = Maquina()
        J.arranca(self.m)
        self.m.sonidos()

    def llama(self, pc, hasta=VUELVE, **regs):
        """Ejecuta desde pc hasta que vuelva (o llegue a `hasta`): [(ciclo, registro, valor)] y lo que tarda."""
        m = self.m
        m.sonidos()
        m.z.sp = m.z.sp - 2 & 0xFFFF
        m.mem[m.z.sp], m.mem[m.z.sp + 1] = VUELVE & 255, VUELVE >> 8
        m.z.pc = pc
        for r, v in regs.items():
            if len(r) == 2:
                setattr(m.z, r[0], v >> 8)
                setattr(m.z, r[1], v & 255)
            else:
                setattr(m.z, r, v)
        t = m.reloj
        m.hasta_pc(hasta)
        return [((x - t) & 0xFFFFFFFF, r, v) for x, r, v in m.sonidos()], m.reloj - t

    def turnos(self, llamadas, cada):
        """Varias llamadas, una cada tantos cuadros."""
        o = []
        for k, (pc, kw) in enumerate(llamadas):
            s, _ = self.llama(pc, **kw)
            o += [(t + k * cada * CUADRO, r, v) for t, r, v in s]
        return o, len(llamadas) * cada * CUADRO

    def musica(self):
        """La de la pelea: 0xA800 una vez por cuadro hasta que se repita. (escrituras, ciclos, cuadros de la primera vuelta)"""
        self.llama(0xA174)
        o, vistos, k = [], {}, 0
        while True:
            e = bytes(self.m.mem[0xA84F:0xA85C])
            if e in vistos and k > 100:
                return o, k * CUADRO, vistos[e], k
            vistos.setdefault(e, k)
            s, _ = self.llama(0xA800)
            o += [(t + k * CUADRO, r, v) for t, r, v in s]
            k += 1


def todos():
    a, r = Oido(), {}
    e = a.m.guarda()
    for n, de in MELODIAS.items():
        a.m.recupera(e)
        r[n] = a.llama(0x89A5, de=de)
    for n, pc in EFECTOS.items():
        a.m.recupera(e)
        r[n] = a.llama(pc)
    r["fx_vida_extra"] = a.llama(0x92F6, hasta=0x92FF)
    r["fx_salto"] = a.turnos([(0xA0E5, {"a": k % 9}) for k in range(1, 10)], 10)
    r["fx_calle_pisadas"] = a.turnos([(0xA6E9, {"hasta": 0xA6F2})] * 6, 16)
    r["fx_calle_salto"] = a.turnos([(0xA673, {"hasta": 0xA679, "de": d << 8}) for d in (1, 2, 3, 4)], 8)

    def motor(k):
        a.m.mem[0xA3E9], a.m.mem[0xA3E7] = k & 15, 2 * (k & 15)
        return a.llama(0x924E, hl=0xA3E5)[0]
    r["fx_moto"] = sorted((t + (k - 1) * 8 * CUADRO, x, v) for k in range(1, 17) for t, x, v in motor(k)), 16 * 8 * CUADRO
    r["fx_moto"] = r["fx_moto"][0] + [(r["fx_moto"][1], 8, 0)], r["fx_moto"][1] + CUADRO
    return r, a.musica()


def tandas(s, largo):
    n = largo * HZ // RELOJ + 1
    o = [[] for _ in range(n)]
    for t, r, v in s:
        o[min(n - 1, t * HZ // RELOJ)].append((r, v))
    return o


if __name__ == "__main__":
    import psg_sintesis as ps
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/audio"
    os.makedirs(d, exist_ok=True)
    r, (s, largo, vuelve, n) = todos()
    for k, (x, l) in r.items():
        c = tandas(x, l)
        assert not ps.sonido_mudo(c), k
        cola = 3100 if k.startswith("fx") else 500                     # la envolvente mas larga dura 0,6 s
        ps.a_mp3(ps.sintetiza(c + [[]] * cola, HZ, {7: 0xBE}), os.path.join(d, k + ".mp3"))
        print("%-22s %6.2f s  %4d escrituras" % (k, l / RELOJ, len(x)))
    c = tandas(s, largo)
    c, k = ps.desarrolla(c, len(c) * vuelve // n, HZ, 6.0)
    ps.a_mp3(ps.sintetiza(c, HZ, {7: 0xB8}), os.path.join(d, "musica_pelea.mp3"), k, HZ)
    print("%-22s %6.2f s (%d cuadros) y vuelve al %d" % ("musica_pelea", largo / RELOJ, n, vuelve))
