#!/usr/bin/env python3
"""Measure the narrower vertical stem of lowercase l and uppercase I in a TrueType font."""
from __future__ import annotations

import struct
import sys
from pathlib import Path


def u16(data: bytes, offset: int) -> int:
    return struct.unpack_from(">H", data, offset)[0]


def s16(data: bytes, offset: int) -> int:
    return struct.unpack_from(">h", data, offset)[0]


def u32(data: bytes, offset: int) -> int:
    return struct.unpack_from(">I", data, offset)[0]


def tables(data: bytes) -> dict[str, tuple[int, int]]:
    count = u16(data, 4)
    result = {}
    for index in range(count):
        offset = 12 + index * 16
        tag = data[offset:offset + 4].decode("ascii")
        result[tag] = (u32(data, offset + 8), u32(data, offset + 12))
    return result


def glyph_id(data: bytes, cmap_offset: int, cmap_length: int, codepoint: int) -> int:
    cmap = data[cmap_offset:cmap_offset + cmap_length]
    count = u16(cmap, 2)
    subtables = []
    for index in range(count):
        record = 4 + index * 8
        sub_offset = u32(cmap, record + 4)
        fmt = u16(cmap, sub_offset)
        if fmt in (4, 12):
            subtables.append((fmt, sub_offset))
    # Prefer format 12 for full Unicode, then format 4 for the BMP.
    for fmt, sub in sorted(subtables, reverse=True):
        if fmt == 12:
            groups = u32(cmap, sub + 12)
            lo, hi = 0, groups
            while lo < hi:
                mid = (lo + hi) // 2
                pos = sub + 16 + mid * 12
                first, last, start_gid = struct.unpack_from(">III", cmap, pos)
                if codepoint < first:
                    hi = mid
                elif codepoint > last:
                    lo = mid + 1
                else:
                    return start_gid + codepoint - first
        else:
            seg_count = u16(cmap, sub + 6) // 2
            end_pos = sub + 14
            start_pos = end_pos + 2 * seg_count + 2
            delta_pos = start_pos + 2 * seg_count
            range_pos = delta_pos + 2 * seg_count
            for index in range(seg_count):
                end_code = u16(cmap, end_pos + 2 * index)
                start_code = u16(cmap, start_pos + 2 * index)
                if start_code <= codepoint <= end_code:
                    delta = s16(cmap, delta_pos + 2 * index)
                    range_offset = u16(cmap, range_pos + 2 * index)
                    if range_offset == 0:
                        return (codepoint + delta) & 0xFFFF
                    address = range_pos + 2 * index + range_offset + 2 * (codepoint - start_code)
                    value = u16(cmap, address)
                    return 0 if value == 0 else (value + delta) & 0xFFFF
    raise ValueError(f"Font cmap does not contain U+{codepoint:04X}")


def glyph_bounds(data: bytes, directory: dict[str, tuple[int, int]], gid: int) -> tuple[int, int]:
    head_offset, _ = directory["head"]
    maxp_offset, _ = directory["maxp"]
    loca_offset, _ = directory["loca"]
    glyf_offset, _ = directory["glyf"]
    glyph_count = u16(data, maxp_offset + 4)
    if not 0 <= gid < glyph_count:
        raise ValueError(f"Invalid glyph ID {gid}")
    loca_format = s16(data, head_offset + 50)
    if loca_format == 0:
        start = u16(data, loca_offset + 2 * gid) * 2
        end = u16(data, loca_offset + 2 * (gid + 1)) * 2
    elif loca_format == 1:
        start = u32(data, loca_offset + 4 * gid)
        end = u32(data, loca_offset + 4 * (gid + 1))
    else:
        raise ValueError(f"Unsupported loca format {loca_format}")
    if end - start < 10:
        raise ValueError(f"Glyph ID {gid} has no outline bounds")
    x_min, y_min, x_max, y_max = struct.unpack_from(">hhhh", data, glyf_offset + start + 2)
    return x_max - x_min, y_max - y_min


def main() -> None:
    if len(sys.argv) != 2:
        raise SystemExit("usage: measure-font-stem.py path/to/font.ttf")
    data = Path(sys.argv[1]).read_bytes()
    directory = tables(data)
    for required in ("head", "maxp", "cmap", "loca", "glyf"):
        if required not in directory:
            raise SystemExit(f"Font is missing required TrueType table: {required}")
    upm = u16(data, directory["head"][0] + 18)
    if upm <= 0:
        raise SystemExit("Font unitsPerEm must be positive")
    cmap_offset, cmap_length = directory["cmap"]
    widths = {}
    for char in ("l", "I"):
        gid = glyph_id(data, cmap_offset, cmap_length, ord(char))
        width, height = glyph_bounds(data, directory, gid)
        if width <= 0 or height <= 0:
            raise SystemExit(f"Glyph {char!r} has invalid outline dimensions")
        widths[char] = width
    m_gid = glyph_id(data, cmap_offset, cmap_length, ord("M"))
    _m_width, cap_height = glyph_bounds(data, directory, m_gid)
    if cap_height <= 0:
        raise SystemExit("Capital M must have a positive outline height")
    selected = min(widths, key=widths.get)
    ratio = widths[selected] / cap_height
    print(f"{ratio:.12g}")
    print(
        f"Measured {selected!r} stem as the narrower outline: "
        f"l={widths['l']} font units, I={widths['I']} font units, "
        f"M cap height={cap_height}, UPM={upm}",
        file=sys.stderr,
    )


if __name__ == "__main__":
    main()
