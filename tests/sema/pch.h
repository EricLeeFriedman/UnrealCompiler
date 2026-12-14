// The frontend's precompiled headers: an image of the preprocessor's and the parser's memory
// once they have read a translation unit's predefines and forced includes (the shared PCH
// header a module's compiles all start with), which another process reads back at the same
// addresses and goes on from with its own main file.
//
// The memory is every arena placed (arena_place_begin) while the frontend's state was set up:
// the session's files and identifiers, the preprocessor's, the parser's and the keyword
// table's, and the "roots" arena that holds those structs themselves. A process that makes the
// same arenas in the same order has them at the same addresses, so every pointer in the image
// is right as it is. The image is mapped there rather than read, so a compile reads only the
// pages it touches. Pointers into the program itself (string literals) are right too where the
// program is loaded at its preferred address, which ucc-frontend is linked to be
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
    char magic[8];  // "UCPCH03"
    u64 program;    // where the program is (an address in it), which must be the reader's
    u64 key;        // the job's options that the prefix depends on (pch_key)
    u32 arenas;     // how many arena records follow: (base, pos, offset in the file)
    u32 prefix_includes;  // PpOptions::prefix_includes it was made with
};
UC_ASSERT_PLAIN_DATA(PchHeader);

// Each arena's bytes start at a multiple of this in the file and are padded to one, so that
// they can be mapped where the arena is (os_map_file_at).
inline constexpr u64 kPchAlign = kilobytes(64);

inline u64 pch_mix(u64 h, Str s) {
    for (u64 i = 0; i < s.len; ++i) h = (h ^ static_cast<u8>(s.data[i])) * 0x100000001B3ull;
    return (h ^ 0xFF) * 0x100000001B3ull;
}

// What the prefix depends on. Made with every forced include (`prefix_includes` 0): every
// option but the main file. Made with the first `prefix_includes` of them, the shared PCH
// header (as MSVC's /Yu checks a PCH): the predefines, the date and time, the packing, those
// forced includes and the working directory they are named from, but not the search
// directories, which are the job's own for the rest; the headers of the prefix were found as
// the job that made it found them.
inline u64 pch_key(const Job& job, u32 prefix_includes) {
    const PpOptions& o = job.options;
    u64 h = 0xCBF29CE484222325ull;
    h = pch_mix(h, o.cwd);
    h = pch_mix(h, o.predefines);
    h = pch_mix(h, o.date);
    h = pch_mix(h, o.time);
    u64 includes = o.forced_includes.count;
    if (prefix_includes == 0) {
        for (u64 i = 0; i < o.include_dirs.count; ++i) h = pch_mix(h, o.include_dirs.data[i]);
        h = pch_mix(h, str_lit("|"));
        for (u64 i = 0; i < o.system_dirs.count; ++i) h = pch_mix(h, o.system_dirs.data[i]);
        h = pch_mix(h, str_lit("|"));
    } else {
        includes = prefix_includes;
        h = (h ^ prefix_includes) * 0x100000001B3ull;
    }
    for (u64 i = 0; i < includes; ++i) h = pch_mix(h, o.forced_includes.data[i]);
    return (h ^ job.pack) * 0x100000001B3ull;
}

inline u64 pch_program() { return reinterpret_cast<u64>(&pch_mix); }

// Writes the placed arenas to `path`.
inline bool pch_write(const char* path, const Job& job) {
    FILE* f = fopen(path, "wb");
    if (!f) return false;
    PchHeader header = {};
    std::memcpy(header.magic, "UCPCH03", 8);
    header.program = pch_program();
    header.prefix_includes = job.options.prefix_includes;
    if (header.prefix_includes > job.options.forced_includes.count) header.prefix_includes = static_cast<u32>(job.options.forced_includes.count);
    header.key = pch_key(job, header.prefix_includes);
    header.arenas = arena_placed_count();
    bool ok = fwrite(&header, sizeof(header), 1, f) == 1;
    u64 offset = align_up(sizeof(header) + u64{header.arenas} * 24, kPchAlign);
    for (u32 i = 0; i < header.arenas && ok; ++i) {
        const Arena* a = arena_placed(i);
        u64 record[3] = {reinterpret_cast<u64>(a->base), a->pos, offset};
        ok = fwrite(record, sizeof(record), 1, f) == 1;
        offset += align_up(a->pos, kPchAlign);
    }
    static const u8 zeros[4096] = {};
    for (u32 i = 0; i < header.arenas && ok; ++i) {
        const Arena* a = arena_placed(i);
        // (Up to where this arena's bytes start.)
        for (u64 at = static_cast<u64>(ftell(f)); ok && at % kPchAlign != 0;) {
            u64 n = kPchAlign - at % kPchAlign;
            if (n > sizeof(zeros)) n = sizeof(zeros);
            ok = fwrite(zeros, 1, n, f) == n;
            at += n;
        }
        ok = ok && (a->pos == 0 || fwrite(a->base, 1, a->pos, f) == a->pos);
    }
    // (The last arena's padding, which a view of it covers.)
    for (u64 at = static_cast<u64>(ftell(f)); ok && at % kPchAlign != 0;) {
        u64 n = kPchAlign - at % kPchAlign;
        if (n > sizeof(zeros)) n = sizeof(zeros);
        ok = fwrite(zeros, 1, n, f) == n;
        at += n;
    }
    return fclose(f) == 0 && ok;
}

// Puts the image at `path` in place of the placed arenas, if it was made for `job` by this
// program with the same arenas: each arena's bytes are mapped where it is, copy-on-write, so a
// page is read from the file only when it is touched. False, with nothing changed, if not;
// false with the arenas lost (`*torn`) if the mapping fails half way.
inline bool pch_read(const char* path, const Job& job, bool* torn) {
    *torn = false;
    FILE* f = fopen(path, "rb");
    if (!f) return false;
    PchHeader header = {};
    bool ok = fread(&header, sizeof(header), 1, f) == 1 && std::memcmp(header.magic, "UCPCH03", 8) == 0 && header.program == pch_program() &&
              header.prefix_includes <= job.options.forced_includes.count && header.key == pch_key(job, header.prefix_includes) && header.arenas == arena_placed_count() && header.arenas <= 64;
    u64 records[64][3] = {};
    for (u32 i = 0; i < header.arenas && ok; ++i) {
        ok = fread(records[i], sizeof(records[i]), 1, f) == 1 && records[i][0] == reinterpret_cast<u64>(arena_placed(i)->base) &&
             align_up(records[i][1], kPchAlign) <= arena_placed(i)->reserved && records[i][2] % kPchAlign == 0;
    }
    fclose(f);
    if (!ok) return false;
    // The arenas' structs are in the image too (the roots arena, the first, holds them), so what
    // each one has committed is noted first: an arena the image has nothing of keeps its memory.
    u64 committed[64] = {};
    u64 reserved[64] = {};
    Arena* arenas[64] = {};
    for (u32 i = 0; i < header.arenas; ++i) {
        arenas[i] = arena_placed(i);
        committed[i] = arenas[i]->committed;
        reserved[i] = arenas[i]->reserved;
    }
    for (u32 i = 0; i < header.arenas; ++i) {
        u64 size = align_up(records[i][1], kPchAlign);
        if (size == 0) continue;
        if (!os_map_file_at(path, records[i][2], size, records[i][0], reserved[i], torn)) return false;
    }
    // (Each arena is told what it holds: its struct, if in the image, says what it held when the
    // image was written; the roots arena's struct is not.)
    for (u32 i = 0; i < header.arenas; ++i) {
        u64 size = align_up(records[i][1], kPchAlign);
        arenas[i]->pos = records[i][1];
        arenas[i]->committed = size != 0 ? size : committed[i];
    }
    return true;
}

}  // namespace uc
