"""Generates the art of Everything Quests' own arrow.

    python tools/gen_arrow.py

Writes Media/Textures/arrow.tga (the navigation arrow, pointing straight up, which Modules/EQArrow.lua turns with
SetRotation) and arrow-dest.tga (the destination marker on the world map and the minimap).

Output format matches tools/gen_mapicons.py: uncompressed true color TGA, 128x128, 32bpp BGRA, descriptor 0x08. No
third-party imaging library, so this runs anywhere Python does.
"""

import math
import os
import struct

SIZE = 128
SS = 4
OUT_DIR = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                       "Media", "Textures")

INK = (34, 22, 6)
LIGHT = (255, 214, 64)
DARK = (205, 140, 10)

# The arrow's outline, then its fill, its point at the top. y runs downward.
OUTER = [(0.50, 0.04), (0.92, 0.70), (0.62, 0.58), (0.62, 0.96), (0.38, 0.96), (0.38, 0.58), (0.08, 0.70)]
INNER = [(0.50, 0.11), (0.82, 0.62), (0.565, 0.515), (0.565, 0.905), (0.435, 0.905), (0.435, 0.515), (0.18, 0.62)]


def inside(poly, x, y):
    hit = False
    j = len(poly) - 1
    for i in range(len(poly)):
        xi, yi = poly[i]
        xj, yj = poly[j]
        if (yi > y) != (yj > y) and x < (xj - xi) * (y - yi) / (yj - yi) + xi:
            hit = not hit
        j = i
    return hit


def arrow(x, y):
    """The color at (x, y), or None outside. The fill is lit on its left half, so the arrow reads as a solid shape."""
    if inside(INNER, x, y):
        return LIGHT if x < 0.5 else DARK
    if inside(OUTER, x, y):
        return INK
    return None


def dest(x, y):
    """A gold disc in a dark ring, with a pale center dot ringed in dark, read as a place on a map."""
    r = math.hypot(x - 0.5, y - 0.5)
    if r > 0.46:
        return None
    if r > 0.40:
        return INK
    if r > 0.15:
        return (255 - 60 * y, 214 - 80 * y, 64 - 50 * y)
    if r > 0.09:
        return INK
    return (255, 244, 200)


def render(shape):
    step = 1.0 / (SIZE * SS)
    rows = []
    for py in range(SIZE):
        row = bytearray()
        for px in range(SIZE):
            ar = ag = ab = 0.0
            covered = 0
            for sy in range(SS):
                y = (py * SS + sy + 0.5) * step
                for sx in range(SS):
                    x = (px * SS + sx + 0.5) * step
                    src = shape(x, y)
                    if src is None:
                        continue
                    covered += 1
                    ar, ag, ab = ar + src[0], ag + src[1], ab + src[2]
            if covered == 0:
                row += b"\x00\x00\x00\x00"
                continue
            a = int(round(covered * 255.0 / (SS * SS)))
            row += bytes((int(round(ab / covered)), int(round(ag / covered)),
                          int(round(ar / covered)), a))
        rows.append(bytes(row))
    # Descriptor 0x08 declares a bottom-left origin, so the first row written is the bottom one
    rows.reverse()
    return b"".join(rows)


def write_tga(path, pixels):
    header = struct.pack("<BBBHHBHHHHBB", 0, 0, 2, 0, 0, 0, 0, 0, SIZE, SIZE, 32, 0x08)
    with open(path, "wb") as fh:
        fh.write(header + pixels)
    return len(header) + len(pixels)


def main():
    for name, shape in (("arrow", arrow), ("arrow-dest", dest)):
        path = os.path.join(OUT_DIR, name + ".tga")
        size = write_tga(path, render(shape))
        print("wrote %-38s %d bytes" % (path, size))


if __name__ == "__main__":
    main()
