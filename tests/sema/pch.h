// The frontend's precompiled headers: an image of the preprocessor's and the parser's memory
// once they have read a translation unit's predefines and forced includes (the shared PCH
// header a module's compiles all start with), which another process reads back at the same
// addresses and goes on from with its own main file.
//
// The memory is every arena placed (arena_place_begin) while the frontend's state was set up:
// the session's files and identifiers, the preprocessor's, the parser's and the keyword
// table's, and the "roots" arena that holds those structs themselves. A process that makes the
// same arenas in the same order has them at the same addresses, so every pointer in the image
// is right as it is. Pointers into the program itself (string literals) are right too where the
// program is loaded at its preferred address, which sema_dump is linked to be
// (/DYNAMICBASE:NO); the image says where, and is not used elsewhere.
//
// Building one is a compile of its own: the harness counts it, as it counts clang-cl's and
// MSVC's PCH builds.
#pragma once

#include "base/os.h"
#include "pp_job.h"

#include <cstdio>

namespace uc {

// Where the placed arenas start: far from where the OS puts anything of its own.
inline constexpr u64 kPchBase = 0x0000200000000000ull;

struct PchHeader {
    char magic[8];  // "UCPCH01"
    u64 program;    // where the program is (an address in it), which must be the reader's
    u64 key;        // the job's options, but for its main file (pch_key)
    u32 arenas;     // how many arena records follow: (base, pos, committed), then their bytes in order
    u32 reserved;
};
UC_ASSERT_PLAIN_DATA(PchHeader);

inline u64 pch_mix(u64 h, Str s) {
    for (u64 i = 0; i < s.len; ++i) h = (h ^ static_cast<u8>(s.data[i])) * 0x100000001B3ull;
    return (h ^ 0xFF) * 0x100000001B3ull;
}

// What the prefix depends on: every option but the main file.
inline u64 pch_key(const Job& job) {
    const PpOptions& o = job.options;
    u64 h = 0xCBF29CE484222325ull;
    h = pch_mix(h, o.cwd);
    h = pch_mix(h, o.predefines);
    h = pch_mix(h, o.date);
    h = pch_mix(h, o.time);
    for (u64 i = 0; i < o.include_dirs.count; ++i) h = pch_mix(h, o.include_dirs.data[i]);
    h = pch_mix(h, str_lit("|"));
    for (u64 i = 0; i < o.system_dirs.count; ++i) h = pch_mix(h, o.system_dirs.data[i]);
    h = pch_mix(h, str_lit("|"));
    for (u64 i = 0; i < o.forced_includes.count; ++i) h = pch_mix(h, o.forced_includes.data[i]);
    return (h ^ job.pack) * 0x100000001B3ull;
}

inline u64 pch_program() { return reinterpret_cast<u64>(&pch_key); }

// Writes the placed arenas to `path`.
inline bool pch_write(const char* path, u64 key) {
    FILE* f = fopen(path, "wb");
    if (!f) return false;
    PchHeader header = {};
    std::memcpy(header.magic, "UCPCH01", 8);
    header.program = pch_program();
    header.key = key;
    header.arenas = arena_placed_count();
    bool ok = fwrite(&header, sizeof(header), 1, f) == 1;
    for (u32 i = 0; i < header.arenas && ok; ++i) {
        const Arena* a = arena_placed(i);
        u64 record[3] = {reinterpret_cast<u64>(a->base), a->pos, a->committed};
        ok = fwrite(record, sizeof(record), 1, f) == 1;
    }
    for (u32 i = 0; i < header.arenas && ok; ++i) {
        const Arena* a = arena_placed(i);
        ok = a->pos == 0 || fwrite(a->base, 1, a->pos, f) == a->pos;
    }
    return fclose(f) == 0 && ok;
}

// Reads the image at `path` back into the placed arenas, if it was made for `key` by this
// program with the same arenas. False, with nothing changed, if not; false with the arenas
// half written (`*torn`) if the file ends early.
inline bool pch_read(const char* path, u64 key, bool* torn) {
    *torn = false;
    FILE* f = fopen(path, "rb");
    if (!f) return false;
    PchHeader header = {};
    bool ok = fread(&header, sizeof(header), 1, f) == 1 && std::memcmp(header.magic, "UCPCH01", 8) == 0 && header.program == pch_program() &&
              header.key == key && header.arenas == arena_placed_count() && header.arenas <= 64;
    u64 records[64][3] = {};
    for (u32 i = 0; i < header.arenas && ok; ++i) {
        ok = fread(records[i], sizeof(records[i]), 1, f) == 1 && records[i][0] == reinterpret_cast<u64>(arena_placed(i)->base) &&
             records[i][1] <= arena_placed(i)->reserved && records[i][2] <= arena_placed(i)->reserved;
    }
    if (!ok) {
        fclose(f);
        return false;
    }
    // The arenas' structs are in the image too (the roots arena, the first): each one's memory
    // is made usable to what the image says it had, then filled.
    *torn = true;
    for (u32 i = 0; i < header.arenas && ok; ++i) {
        Arena* a = arena_placed(i);
        u64 committed = records[i][2];
        if (committed > a->committed && !os_commit(a->base + a->committed, committed - a->committed)) ok = false;
    }
    for (u32 i = 0; i < header.arenas && ok; ++i) {
        u8* base = reinterpret_cast<u8*>(records[i][0]);
        u64 pos = records[i][1];
        ok = pos == 0 || fread(base, 1, pos, f) == pos;
    }
    fclose(f);
    if (!ok) return false;
    // (An arena whose struct is not in the image, the roots arena's, is told what it holds.)
    for (u32 i = 0; i < header.arenas; ++i) {
        Arena* a = arena_placed(i);
        a->pos = records[i][1];
        if (a->committed < records[i][2]) a->committed = records[i][2];
    }
    *torn = false;
    return true;
}

}  // namespace uc
