"""Just enough of an x64 COFF object to check one: its external definitions, which of them are
outside a COMDAT, and the exports its .drectve section asks for. Plain and /bigobj headers.
Also writes the empty object that stands in for a PCH's (full_build.py --stub-pch)."""
import struct
from typing import Any, Dict, List

MACHINE_AMD64 = 0x8664
SCN_LNK_COMDAT = 0x1000
SYM_CLASS_EXTERNAL = 2
BIGOBJ_CLASS_ID = bytes.fromhex("c7a1bad1eebaa94baf20faf66aa4dcb8")

# An empty object: the plain header with no sections and no symbols, then a string table that
# holds only its own size.
EMPTY = struct.pack("<HHIIIHH", MACHINE_AMD64, 0, 0, 20, 0, 0, 0) + struct.pack("<I", 4)


def read(data: bytes) -> Dict[str, Any]:
    """{"sections": [{"name", "characteristics", "offset", "size"}],
        "symbols": [{"name", "section" (1-based; 0 undefined, <0 special), "storage_class"}]}"""
    if data[0:4] == b"\x00\x00\xff\xff" and len(data) >= 56 and data[12:28] == BIGOBJ_CLASS_ID:
        machine, = struct.unpack_from("<H", data, 6)
        nsections, symtab, nsymbols = struct.unpack_from("<III", data, 44)
        sections_at, sym_size, big = 56, 20, True
    else:
        machine, nsections, _, symtab, nsymbols, optional, _ = struct.unpack_from("<HHIIIHH", data, 0)
        sections_at, sym_size, big = 20 + optional, 18, False
    if machine != MACHINE_AMD64:
        raise ValueError("not an x64 COFF object")
    strings_at = symtab + nsymbols * sym_size

    def string(offset: int) -> str:
        end = data.index(b"\x00", strings_at + offset)
        return data[strings_at + offset:end].decode("utf-8", "replace")

    sections = []
    for i in range(nsections):
        raw, = struct.unpack_from("<8s", data, sections_at + 40 * i)
        size, offset = struct.unpack_from("<II", data, sections_at + 40 * i + 16)
        characteristics, = struct.unpack_from("<I", data, sections_at + 40 * i + 36)
        name = raw.rstrip(b"\x00").decode("utf-8", "replace")
        if name.startswith("/") and name[1:].isdigit():
            name = string(int(name[1:]))
        sections.append({"name": name, "characteristics": characteristics, "offset": offset, "size": size})
    symbols = []
    i = 0
    while i < nsymbols:
        at = symtab + i * sym_size
        raw = data[at:at + 8]
        if big:
            section, = struct.unpack_from("<i", data, at + 12)
            storage_class, aux = struct.unpack_from("<BB", data, at + 18)
        else:
            section, = struct.unpack_from("<H", data, at + 12)
            if section >= 0xFF00:
                section -= 0x10000
            storage_class, aux = struct.unpack_from("<BB", data, at + 16)
        if raw[0:4] == b"\x00\x00\x00\x00":
            name = string(struct.unpack_from("<I", raw, 4)[0])
        else:
            name = raw.rstrip(b"\x00").decode("utf-8", "replace")
        symbols.append({"name": name, "section": section, "storage_class": storage_class})
        i += 1 + aux
    return {"sections": sections, "symbols": symbols}


def definitions(obj: Dict[str, Any]) -> Dict[str, bool]:
    """Each external symbol the object defines: whether it is in a COMDAT section."""
    out = {}
    for s in obj["symbols"]:
        if s["storage_class"] == SYM_CLASS_EXTERNAL and s["section"] > 0:
            out[s["name"]] = bool(obj["sections"][s["section"] - 1]["characteristics"] & SCN_LNK_COMDAT)
    return out


def split_directives(text: str) -> List[str]:
    out, word, quoted = [], "", False
    for c in text:
        if c == '"':
            quoted = not quoted
        elif c.isspace() and not quoted:
            if word:
                out.append(word)
            word = ""
        else:
            word += c
    if word:
        out.append(word)
    return out


def exports(data: bytes, obj: Dict[str, Any]) -> List[str]:
    """The names the object's .drectve sections export (/EXPORT:name[,DATA])."""
    out = []
    for s in obj["sections"]:
        if s["name"] != ".drectve" or not s["size"]:
            continue
        text = data[s["offset"]:s["offset"] + s["size"]].decode("utf-8", "replace")
        for word in split_directives(text.lstrip("﻿")):
            if word[:8].lower() in ("/export:", "-export:"):
                out.append(word[8:].split(",", 1)[0])
    return out


def is_empty(data: bytes) -> bool:
    return data == EMPTY
