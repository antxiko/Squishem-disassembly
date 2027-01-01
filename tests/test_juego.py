"""El cartucho ejecutado. Hace falta la BIOS de un MSX japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def test_un_bicho_que_llega_lo_tira(self):
        p = J.Partida(1)
        p.cuadros(20)
        p.bicho(0x7C - 20)
        for _ in range(300):
            p.cuadros(1)
            if p.b(0xC198) & 1:
                break
        self.assertTrue(p.b(0xC198) & 1)

    def test_al_bajar_las_piernas_lo_aplasta_y_revive(self):
        p = J.Partida(1)
        p.m.mem[0xC186] = 9
        p.cuadros(20)
        p.bicho(0x7C - 15)
        p.m.pulsa("espacio")
        p.cuadros(34)
        p.m.pulsa()
        p.cuadros(40)
        self.assertEqual((p.b(0xC1B9) & 0xC0, p.b(0xC183)), (0x80, 1))
        for _ in range(300):
            p.cuadros(1)
            if p.b(0xC1B9) & 0x40:
                break
        self.assertEqual((p.b(0xC1B9) & 0xC0, p.b(0xC1AD)), (0x40, 15))


if __name__ == "__main__":
    unittest.main()
