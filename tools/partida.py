#!/usr/bin/env python3
"""Del titulo a la partida, con las teclas; y lo justo para montar cada escena: sus variables salen del listado."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import ROM, Maquina  # noqa: E402

def al_empezar(m):
    m.hasta(0x9EA6, tope=3000)
    m.hasta(0x9EAB, tope=10)
    m.z.b, m.z.d, m.z.e = 1, 0, 200                                          # el titulo, acortado
    m.hasta(0x9FD6, tope=3000)
    m.cuadros(30)


class Partida:
    def __init__(self, nivel=1, m=None):
        """Con INTRO. Para otro nivel, SELECT, que es como lo elige el juego: solo llega hasta el septimo."""
        m = self.m = m or Maquina()
        self.ve = None
        al_empezar(m)
        for _ in range(nivel - 1):
            m.pulsa("select")
            m.cuadros(6)
            m.pulsa()
            m.cuadros(10)
        m.pulsa("intro")
        m.cuadros(6)
        m.pulsa()
        while m.mem[0xC181]:                                                 # la musica de empezar
            m.cuadros(1)

    def b(self, a):
        return self.m.mem[a]

    def cuadros(self, n):
        for _ in range(n):
            self.m.cuadros(1)
            if self.ve:
                self.ve()

    def vigas(self):
        """Las cinco, en todos los pisos: asi se puede trepar siempre."""
        for a in range(0xC1C4, 0xC1CA):
            self.m.mem[a] = 0x1F

    def bicho(self, x, hacia=0x3F, clase=1):
        """Uno en el piso del escalador, el 1 de los seis."""
        m, n = self.m.mem, self.m.mem[0xC186]
        m[0xC19B], m[0xC1A1], m[0xC1A7], m[0xC1AD] = 0x7F, x, ROM[0x11B1 + n], 10    # la linea de ese piso, 7Fh
        m[0xC1B3], m[0xC1B9], m[0xC1BF] = hacia, clase, 0


def inmune():
    """El cartucho con un cambio: donde lo matan (8909h), un salto a seguir jugando (893Ah)."""
    r = bytearray(ROM)
    r[0x909:0x90C] = b"\xc3\x3a\x89"
    return Maquina(bytes(r))
