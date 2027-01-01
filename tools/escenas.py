#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Cada escena se monta escribiendo en la memoria las variables que dice el listado, y luego
corre el juego. Los bichos se dibujan de las tablas de la ROM. Uso: escenas.py <imagenes> <sonidos> [cuales]"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import Maquina, imagen  # noqa: E402
from PIL import Image  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a, antes = m.reloj, [(m.reloj, r, m.psg[r]) for r in range(14) if r != 13]      # como estaban los registros
    corre()
    o = onda(antes + m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None, cada=3):
        self.m, self.t, self.cada = m, [], cada

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= self.cada):
            self.t.append((self.m.cuadro, self.m.indices()))



def al_titulo():
    m = Maquina()
    m.hasta(0x9EA6, tope=3000)
    m.cuadros(60)
    return m


def portada():
    png(al_titulo(), "portada")


def demo():
    m = Maquina()
    J.al_empezar(m)
    c = Cinta(m, 2)
    for _ in range(900):
        m.cuadros(1)
        c()
    gif(c.t, "demo")


def _trepando(nombre, nivel, cuadros=840):
    """Todas las vigas y sin que lo maten, para ver pasar los bichos: con el cursor de arriba apretado."""
    p = J.Partida(1, J.inmune())
    p.m.mem[0xC186] = nivel - 1
    p.m.pulsa("arriba")
    c = Cinta(p.m, 2)
    for _ in range(cuadros):
        p.vigas()
        p.cuadros(1)
        c()
    gif(c.t, nombre)


def trepando():
    for n in (1, 7, 16):
        _trepando("nivel-%d" % n, n)


def _quieto(nivel, x):
    p = J.Partida(1)
    p.m.mem[0xC186] = nivel - 1
    p.cuadros(20)
    p.bicho(x)
    return p, Cinta(p.m, 2)


def aplasta():
    """Encoge las piernas cuando el bicho esta a punto de tocarlo (a 14 puntos, 8920h) y las baja cuando lo tiene debajo."""
    p, c = _quieto(10, 0x7C - 26)
    p.ve = c
    while p.b(0xC195) - p.b(0xC1A1) > 15:
        p.cuadros(1)
    p.m.pulsa("espacio")                                                     # las baja el juego, a los 31 cuadros: el bicho ha andado diez puntos
    p.cuadros(34)
    p.m.pulsa()
    p.cuadros(40)
    assert p.b(0xC1B9) & 0x80, "no lo ha aplastado"
    while not p.b(0xC1B9) & 0x40:
        p.cuadros(1)
    p.cuadros(20)
    gif(c.t, "aplasta", (40, 72, 216, 152), 2)


def muere():
    p, c = _quieto(7, 0x7C - 40)
    p.m.mem[0xC17E] = 0                                                      # la ultima vida
    p.ve = c
    for _ in range(600):
        p.cuadros(1)
        if p.b(0xC17F) == 0xFF:
            break
    p.cuadros(110)
    gif(c.t, "muere")


def retrete():
    """Nivel 13: se pone a uno lo que falta para que caiga (C1CF)."""
    p = J.Partida(1)
    p.m.mem[0xC186], p.m.mem[0xC189] = 12, 0                                 # y que vuelva a elegir el dibujo
    p.cuadros(10)
    p.m.mem[0xC1CF] = 1
    c = p.ve = Cinta(p.m, 2)
    for _ in range(300):
        p.cuadros(1)
        if p.b(0xC194) >= 0xB0:
            break
    gif(c.t, "retrete")


def arriba():
    """Desde el piso 51, sin que lo maten: trepa hasta el maletin, va a por el y salta."""
    p = J.Partida(1, J.inmune())
    p.m.mem[0xC187] = 51
    p.m.pulsa("arriba")
    while p.b(0xC187) < 56 or p.b(0xC18E) < 16:                              # suelta a mitad del ultimo piso
        p.vigas()
        p.cuadros(1)
    p.m.pulsa()
    while p.b(0xC187) < 57:
        p.cuadros(1)
    p.cuadros(20)
    c = p.ve = Cinta(p.m, 2)
    i = next(i for i in range(6) if p.b(0xC1B8 + i) & 15 == 4 and p.b(0xC1A0 + i) != 0xFF)
    print("maletin", i, p.b(0xC19A + i), p.b(0xC1A0 + i), "escalador", p.b(0xC195))
    p.m.pulsa("izquierda" if p.b(0xC1A0 + i) < p.b(0xC195) else "derecha")
    for _ in range(400):
        p.cuadros(1)
        if p.b(0xC181):
            break
    p.m.pulsa()
    p.cuadros(620)
    gif(c.t, "arriba")


def _vram():
    """La memoria del chip de video, con los sprites ya cargados en sus tres tablas."""
    m = Maquina()
    J.al_empezar(m)
    return bytes(m.vram[0:0x4000])


def _pon(v, tabla, pat, color, im, x, y, e):
    b = v[tabla + pat * 8:][:32]
    for j in range(16):
        w = b[j] << 8 | b[16 + j]
        for i in range(16):
            if color and w >> (15 - i) & 1:
                im.paste(tuple(vdp.PALETA[color]), (x + i * e, y + j * e, x + i * e + e, y + j * e + e))


def _anima(nombre, pone, w=18, h=18, e=4):
    ims = []
    for t in (0x2000, 0x2800):
        i = Image.new("RGB", (w * e, h * e))
        pone(t, i, e)
        ims.append(i)
    ims[0].save(os.path.join(CAR, nombre + ".gif"), save_all=True, append_images=ims[1:], duration=130, loop=0)


def bichos():
    """Los quince, uno por nivel; los premios y lo que cae."""
    from maquina import ROM
    v = _vram()
    col = ROM[0x11C5:0x11D4]
    for k in range(15):
        _anima("bicho-%02d" % (k + 1), lambda t, i, e, k=k: _pon(v, t, ROM[0x11B1 + k], col[k % 15], i, e, e, e))
    for k in range(4):
        _anima("premio-%d" % (k + 1), lambda t, i, e, k=k: _pon(v, t, ROM[0x11C1 + k], col[k + 2], i, e, e, e))
    for n in range(6):                                                       # lo que cae: 32 bytes cada postura, separadas 192
        d = ROM[0xFD7 + 32 * n:][:32], ROM[0x1097 + 32 * n:][:32]
        _anima("cae-%d" % (n + 1), lambda t, i, e, d=d: _pon(d[t > 0x2000], 0, 0, 15, i, e, e, e))


def posturas():
    from maquina import ROM
    v, e = _vram(), 3
    h = Image.new("RGB", (17 * 18 * e // 2 + 9 * e, 2 * 36 * e))
    for k in range(17):
        for q, (dy, c) in enumerate(((0, 11), (0, 13), (16, 7), (16, 15))):
            pat, c = ROM[0x121E + 17 * q + k], v[0x1400 + 0] * 0 + COL[q]
            _pon(v, 0x2000, pat, c, h, (k % 9 * 18 + 1) * e, (k // 9 * 36 + 1 + dy) * e, e)
    h.save(os.path.join(CAR, "posturas.png"))


COL = (11, 13, 15, 7)


def sonidos():
    def nada():
        p = J.Partida(1)
        p.m.sonidos()
        return p

    def pide(nombre, donde, n):
        p = nada()

        def corre():
            p.cuadros(3)
            for a, x in donde:
                p.m.mem[a] = x
            p.cuadros(n)
        graba(p.m, nombre, corre)

    def tecla(nombre, t, aprieta, n):
        p = nada()

        def corre():
            p.cuadros(3)
            p.m.pulsa(t)
            p.cuadros(aprieta)
            p.m.pulsa()
            p.cuadros(n)
        graba(p.m, nombre, corre)
    tecla("trepa", "arriba", 64, 10)
    tecla("lado", "derecha", 30, 10)
    tecla("piernas", "espacio", 20, 30)
    pide("aplasta", ((0xC1CD, 0x10), (0xC1D9, 0x28)), 24)
    pide("revive", ((0xC1CD, 0x0B), (0xC1D9, 0)), 20)
    pide("ladrillo", ((0xC186, 3), (0xC1CF, 1)), 110)
    pide("cae", ((0xC198, 1), (0xC197, 9), (0xC1D2, 0)), 80)
    m = Maquina()
    J.al_empezar(m)
    m.pulsa("intro")
    m.cuadros(6)
    m.pulsa()
    graba(m, "empieza", lambda: m.cuadros(110))
    p = nada()
    graba(p.m, "llega", lambda: (p.m.mem.__setitem__(0xC181, 0x88), p.cuadros(150)))


if __name__ == "__main__":
    os.makedirs(CAR, exist_ok=True)
    os.makedirs(SON, exist_ok=True)
    for f in (sys.argv[3:] or ["portada", "demo", "trepando", "aplasta", "muere", "retrete", "arriba", "bichos", "posturas", "sonidos"]):
        globals()[f]()
