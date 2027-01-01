#include "parse/pch.h"

#include "base/arena.h"
#include "base/os.h"

#include <cstring>

namespace uc {

namespace {

constexpr char kMagic[8] = "UCPCH05";
constexpr u32 kMaxArenas = 64;

u64 mix(u64 h, Str s) {
    for (u64 i = 0; i < s.len; ++i) h = (h ^ static_cast<u8>(s.data[i])) * 0x100000001B3ull;
    return (h ^ 0xFF) * 0x100000001B3ull;
}

u64 mix(u64 h, u64 v) { return (h ^ v) * 0x100000001B3ull; }

// How many bytes of the file pch_read mapped at the start of each placed arena.
u64 g_mapped[kMaxArenas];

// The arenas' padding comes from here, a piece at a time.
alignas(64) const u8 kZeros[kPchAlign] = {};

}  // namespace

u64 pch_key(const PpOptions& o, u32 pack, u32 prefix_includes, bool date_time) {
    u64 h = 0xCBF29CE484222325ull;
    h = mix(h, o.cwd);
    h = mix(h, o.predefines);
    if (date_time) {
        h = mix(h, o.date);
        h = mix(h, o.time);
    }
    h = mix(h, u64{o.lang_c} | u64{o.templates} << 1);
    u64 includes = o.forced_includes.count;
    if (prefix_includes == 0) {
        for (u64 i = 0; i < o.include_dirs.count; ++i) h = mix(h, o.include_dirs.data[i]);
        h = mix(h, str_lit("|"));
        for (u64 i = 0; i < o.system_dirs.count; ++i) h = mix(h, o.system_dirs.data[i]);
        h = mix(h, str_lit("|"));
        for (u64 i = 0; i < o.embed_dirs.count; ++i) h = mix(h, o.embed_dirs.data[i]);
        h = mix(h, str_lit("|"));
    } else {
        includes = prefix_includes;
        h = mix(h, u64{prefix_includes});
    }
    for (u64 i = 0; i < includes; ++i) h = mix(h, o.forced_includes.data[i]);
    return mix(h, u64{pack});
}

u64 pch_program() { return mix(reinterpret_cast<u64>(&pch_program), os_program_stamp()); }

bool pch_from_other_program(const char* path) {
    PchHeader header = {};
    if (os_read_file_head(path, &header, sizeof(header)) < sizeof(header)) return false;
    // (Every format so far starts "UCPCH" and two digits.)
    if (std::memcmp(header.magic, kMagic, 5) != 0) return false;
    return std::memcmp(header.magic, kMagic, sizeof(kMagic)) != 0 || header.program != pch_program();
}

bool pch_write(const char* path, const Pp* pp, const PpOptions& options, u32 pack, u64 stamp) {
    u32 arenas = arena_placed_count();
    if (arenas > kMaxArenas) return false;
    // The header and the records, padded to where the first arena's bytes go.
    alignas(8) u8 head[sizeof(PchHeader) + kMaxArenas * 24];  // plain-data-ok: the part written is filled
    PchHeader header = {};
    std::memcpy(header.magic, kMagic, sizeof(kMagic));
    header.program = pch_program();
    header.prefix_includes = options.prefix_includes;
    if (header.prefix_includes > options.forced_includes.count) header.prefix_includes = static_cast<u32>(options.forced_includes.count);
    header.date_time = pp->date_time_expanded != 0 ? 1 : 0;
    header.key = pch_key(options, pack, header.prefix_includes, header.date_time != 0);
    header.stamp = stamp;
    header.arenas = arenas;
    std::memcpy(head, &header, sizeof(header));
    u64 head_size = sizeof(header) + u64{arenas} * 24;
    u64 offset = align_up(head_size, kPchAlign);
    for (u32 i = 0; i < arenas; ++i) {
        const Arena* a = arena_placed(i);
        u64 record[3] = {reinterpret_cast<u64>(a->base), a->pos, offset};
        std::memcpy(head + sizeof(header) + u64{i} * 24, record, sizeof(record));
        offset += align_up(a->pos, kPchAlign);
    }
    // (Each piece: the head, its padding, then each arena's bytes and theirs.)
    OsPart parts[2 + 2 * kMaxArenas] = {};
    u32 count = 0;
    parts[count++] = {head, head_size};
    parts[count++] = {kZeros, align_up(head_size, kPchAlign) - head_size};
    for (u32 i = 0; i < arenas; ++i) {
        const Arena* a = arena_placed(i);
        // (With what alignment leaves between two allocations, which AddressSanitizer is told nothing may read.)
        UC_ASAN_UNPOISON(a->base, a->pos);
        parts[count++] = {a->base, a->pos};
        parts[count++] = {kZeros, align_up(a->pos, kPchAlign) - a->pos};
    }
    return os_write_file_parts(path, parts, count);
}

bool pch_read(const char* path, const PpOptions& options, u32 pack, u64 stamp, bool* torn) {
    *torn = false;
    alignas(8) u8 head[sizeof(PchHeader) + kMaxArenas * 24] = {};
    u64 got = os_read_file_head(path, head, sizeof(head));
    if (got < sizeof(PchHeader)) return false;
    PchHeader header = {};
    std::memcpy(&header, head, sizeof(header));
    u32 arenas = arena_placed_count();
    bool ok = std::memcmp(header.magic, kMagic, sizeof(kMagic)) == 0 && header.program == pch_program() &&
              header.stamp == stamp && header.prefix_includes <= options.forced_includes.count &&
              header.key == pch_key(options, pack, header.prefix_includes, header.date_time != 0) && header.arenas == arenas &&
              arenas <= kMaxArenas && got >= sizeof(PchHeader) + u64{arenas} * 24;
    if (!ok) return false;
    u64 records[kMaxArenas][3] = {};
    for (u32 i = 0; i < arenas && ok; ++i) {
        std::memcpy(records[i], head + sizeof(PchHeader) + u64{i} * 24, 24);
        ok = records[i][0] == reinterpret_cast<u64>(arena_placed(i)->base) && align_up(records[i][1], kPchAlign) <= arena_placed(i)->reserved &&
             records[i][2] % kPchAlign == 0;
    }
    if (!ok) return false;
    // The arenas' structs are in the image too (the roots arena, the first, holds them), so what
    // each one has committed is noted first: an arena the image has nothing of keeps its memory.
    u64 committed[kMaxArenas] = {};
    u64 reserved[kMaxArenas] = {};
    u64 peak[kMaxArenas] = {};
    Arena* placed[kMaxArenas] = {};
    for (u32 i = 0; i < arenas; ++i) {
        placed[i] = arena_placed(i);
        committed[i] = placed[i]->committed;
        reserved[i] = placed[i]->reserved;
        peak[i] = arena_peak(placed[i]);
    }
    for (u32 i = 0; i < arenas; ++i) {
        u64 size = align_up(records[i][1], kPchAlign);
        if (size == 0) continue;
        if (!os_map_file_at(path, records[i][2], size, records[i][0], reserved[i], torn)) return false;
    }
    // (Each arena is told what it holds: its struct, if in the image, says what it held when the
    // image was written; the roots arena's struct is not.)
    for (u32 i = 0; i < arenas; ++i) {
        u64 size = align_up(records[i][1], kPchAlign);
        placed[i]->pos = records[i][1];
        placed[i]->committed = size != 0 ? size : committed[i];
        placed[i]->peak = max_of(placed[i]->peak, peak[i]);
        g_mapped[i] = size;
    }
    return true;
}

void pch_release() {
    // (Each arena's range first, while the roots arena, which holds the others' structs, is there.)
    u32 count = arena_placed_count();
    u64 ranges[kMaxArenas][2] = {};
    for (u32 i = 0; i < count; ++i) {
        const Arena* a = arena_placed(i);
        ranges[i][0] = reinterpret_cast<u64>(a->base);
        ranges[i][1] = a->reserved;
    }
    for (u32 i = count; i-- > 0;) {
        os_release_mapped(ranges[i][0], g_mapped[i], ranges[i][1]);
        g_mapped[i] = 0;
    }
    arena_place_forget();
}

}  // namespace uc
