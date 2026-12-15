#include "server/cc_share.h"

#include "base/hash.h"
#include "server/os.h"
#include "server/protocol.h"

#include <cstring>

namespace uc::ucc {

namespace {

// The index (IrOptions::share_index): "complete 0|1", then one line per function,
// "<linkage field offset> <comdat offset> <body lines> <name>". The decisions: one byte per
// function of the index, in its order.
constexpr char kIndexSuffix[] = ".ucc.share";
constexpr char kDecisionSuffix[] = ".ucc.shared";
constexpr u8 kKeep = '-';
constexpr u8 kOwner = 'o';
constexpr u8 kAvailable = 'a';

constexpr char kLinkonce[] = "linkonce_odr        ";  // the padded field, as wide as kAvailableField
constexpr char kOwnerField[] = "weak_odr            ";
constexpr char kAvailableField[] = "available_externally";
constexpr char kComdat[] = " comdat";

// The share step's files are a module's size: an editor unity module with debug information
// passes 1 GiB, so each half reads into an arena of its own, not the shim's.
constexpr u64 kLargestFile = gigabytes(16);
constexpr u64 kArenaReserve = gigabytes(64);

struct Entry {
    u64 field;
    u64 comdat;
    u64 h1;
    u64 h2;
    u32 lines;
};
UC_ASSERT_PLAIN_DATA(Entry);

struct Index {
    Entry* entries;
    u64 count;
};
UC_ASSERT_PLAIN_DATA(Index);

// A function of the link: its name's hashes, how many modules define it, its smallest size and
// its owners so far (the modules with the smallest keys).
struct Slot {
    u64 h1;
    u64 h2;
    u32 definers;
    u32 lines;
    u32 owner[kCcShareOwners];
    u64 owner_key[kCcShareOwners];
};
UC_ASSERT_PLAIN_DATA(Slot);

Str with_suffix(Arena* arena, Str path, const char* suffix) {
    u64 n = std::strlen(suffix);
    char* out = push_array<char>(arena, path.len + n + 1);
    std::memcpy(out, path.data, path.len);
    std::memcpy(out + path.len, suffix, n + 1);
    return {out, path.len + n};
}

OsStr os_path(Arena* arena, Str path) { return os_from_utf8(arena, {reinterpret_cast<const u8*>(path.data), path.len}); }

bool read_u64(const char* text, u64 end, u64* at, u64* value) {
    u64 v = 0;
    u64 i = *at;
    if (i >= end || text[i] < '0' || text[i] > '9') return false;
    while (i < end && text[i] >= '0' && text[i] <= '9') v = v * 10 + static_cast<u64>(text[i++] - '0');
    if (i >= end || text[i] != ' ') return false;
    *at = i + 1;
    *value = v;
    return true;
}

// The module's index, if it has a complete one: false for none, an incomplete one or one that
// does not read.
bool read_index(Arena* arena, Str object, Index* out) {
    Bytes bytes = {};
    if (!os_read_file(arena, os_path(arena, with_suffix(arena, object, kIndexSuffix)), &bytes, kLargestFile)) return false;
    const char* text = reinterpret_cast<const char*>(bytes.data);
    u64 size = bytes.size;
    const char kComplete[] = "complete 1\n";
    if (size < sizeof(kComplete) - 1 || std::memcmp(text, kComplete, sizeof(kComplete) - 1) != 0) return false;
    u64 lines = 0;
    for (u64 i = sizeof(kComplete) - 1; i < size; ++i) lines += text[i] == '\n';
    Entry* entries = push_array<Entry>(arena, lines);
    u64 count = 0;
    for (u64 at = sizeof(kComplete) - 1; at < size;) {
        const void* nl = std::memchr(text + at, '\n', size - at);
        if (nl == nullptr) return false;
        u64 end = static_cast<u64>(static_cast<const char*>(nl) - text);
        Entry e = {};
        u64 body = 0;
        if (!read_u64(text, end, &at, &e.field) || !read_u64(text, end, &at, &e.comdat) || !read_u64(text, end, &at, &body) || at >= end) return false;
        e.lines = body > 0xFFFFFFFFull ? 0xFFFFFFFFu : static_cast<u32>(body);
        e.h1 = uc::hash_bytes(text + at, end - at, 0);
        e.h2 = uc::hash_bytes(text + at, end - at, 0x9E3779B97F4A7C15ull);
        entries[count++] = e;
        at = end + 1;
    }
    *out = {entries, count};
    return true;
}

// The object's name without its folder: the same for every build, wherever the tree is.
u64 module_hash(Str object) {
    u64 leaf = object.len;
    while (leaf > 0 && object.data[leaf - 1] != '/' && object.data[leaf - 1] != '\\') --leaf;
    return uc::hash_bytes(object.data + leaf, object.len - leaf, 0x51ED270B27A3C9EDull);
}

}  // namespace

bool cc_share(Slice<Str> objects, CcShareStats* stats) {
    *stats = {};
    Arena own = {};
    Arena* arena = &own;
    if (!arena_init(arena, {.reserve_size = kArenaReserve, .name = "ucc share"})) return false;
    Index* indexes = push_array_zero<Index>(arena, objects.count);
    bool* has = push_array_zero<bool>(arena, objects.count);
    u64 total = 0;
    for (u64 m = 0; m < objects.count; ++m) {
        has[m] = read_index(arena, objects[m], &indexes[m]);
        if (has[m]) {
            ++stats->modules;
            total += indexes[m].count;
        } else {
            ++stats->left_out;
        }
    }
    // Every function of the link, by its name's hashes (open addressing on the first).
    u64 capacity = 1024;
    while (capacity < total * 2) capacity *= 2;
    Slot* slots = push_array_zero<Slot>(arena, capacity);
    for (u64 m = 0; m < objects.count; ++m) {
        if (!has[m]) continue;
        u64 mh = module_hash(objects[m]);
        for (u64 i = 0; i < indexes[m].count; ++i) {
            const Entry& e = indexes[m].entries[i];
            u64 at = e.h1 & (capacity - 1);
            while (slots[at].definers != 0 && (slots[at].h1 != e.h1 || slots[at].h2 != e.h2)) at = (at + 1) & (capacity - 1);
            Slot& s = slots[at];
            if (s.definers == 0) {
                s.h1 = e.h1;
                s.h2 = e.h2;
                s.lines = e.lines;
            }
            s.definers += 1;
            if (e.lines < s.lines) s.lines = e.lines;
            // Keep the kCcShareOwners smallest keys, in order.
            u64 key = detail::hash_mum(e.h1 ^ mh, e.h2 + mh);
            u32 module = static_cast<u32>(m);
            u32 held = s.definers - 1 < kCcShareOwners ? s.definers - 1 : kCcShareOwners;
            for (u32 k = 0; k < kCcShareOwners; ++k) {
                if (k < held && s.owner_key[k] <= key) continue;
                for (u32 j = (held < kCcShareOwners ? held : kCcShareOwners - 1); j > k; --j) {
                    s.owner_key[j] = s.owner_key[j - 1];
                    s.owner[j] = s.owner[j - 1];
                }
                s.owner_key[k] = key;
                s.owner[k] = module;
                break;
            }
        }
    }
    bool ok = true;
    for (u64 m = 0; m < objects.count; ++m) {
        Str decisions_path = with_suffix(arena, objects[m], kDecisionSuffix);
        if (!has[m]) {
            os_delete_file(os_path(arena, decisions_path));
            continue;
        }
        u8* decisions = push_array<u8>(arena, indexes[m].count);
        for (u64 i = 0; i < indexes[m].count; ++i) {
            const Entry& e = indexes[m].entries[i];
            u64 at = e.h1 & (capacity - 1);
            while (slots[at].h1 != e.h1 || slots[at].h2 != e.h2) at = (at + 1) & (capacity - 1);
            const Slot& s = slots[at];
            u8 d = kKeep;
            if (s.definers > kCcShareOwners && s.lines >= kCcShareMinLines) {
                d = kAvailable;
                for (u32 k = 0; k < kCcShareOwners; ++k) d = s.owner[k] == m ? kOwner : d;
            }
            decisions[i] = d;
            stats->functions += d == kOwner && s.owner[0] == m;
            stats->owned += d == kOwner;
            stats->available += d == kAvailable;
        }
        ok &= os_write_file(os_path(arena, decisions_path), {decisions, indexes[m].count});
    }
    arena_destroy(arena);
    return ok;
}

CcShareApplied cc_share_apply(Str object, Str ll) {
    Arena own = {};
    Arena* arena = &own;
    if (!arena_init(arena, {.reserve_size = kArenaReserve, .name = "ucc share apply"})) return {kCcShareNoMemory, 0};
    CcShareApplied result = {};
    OsStr decisions_path = os_path(arena, with_suffix(arena, object, kDecisionSuffix));
    Bytes decisions = {};
    if (!os_read_file(arena, decisions_path, &decisions, kLargestFile)) {
        arena_destroy(arena);
        return result;  // none: compiled unshared, as it always may be
    }
    // (Read once: a module the LLVM half compiles again, after clang-cl failed, is not patched twice.)
    os_delete_file(decisions_path);
    for (u64 i = 0; i < decisions.size; ++i) result.owned += decisions.data[i] == kOwner;
    Index index = {};
    Bytes text = {};
    OsStr ll_path = os_path(arena, ll);
    if (!read_index(arena, object, &index)) result.status = kCcShareNoIndex;
    else if (index.count != decisions.size) result.status = kCcShareMismatch;
    else if (!os_read_file(arena, ll_path, &text, kLargestFile)) result.status = kCcShareNoModule;
    u8* bytes = const_cast<u8*>(text.data);
    u64 field_width = sizeof(kLinkonce) - 1;
    u64 comdat_width = sizeof(kComdat) - 1;
    for (u64 i = 0; result.status == kCcShareApplied && i < index.count; ++i) {
        u8 d = decisions.data[i];
        if (d == kKeep) continue;
        const Entry& e = index.entries[i];
        bool fits = e.field + field_width <= text.size && e.comdat + comdat_width <= text.size &&
                    std::memcmp(bytes + e.field, kLinkonce, field_width) == 0 && std::memcmp(bytes + e.comdat, kComdat, comdat_width) == 0;
        if (!fits) {
            result.status = kCcShareMismatch;
            break;
        }
        if (d == kOwner) {
            std::memcpy(bytes + e.field, kOwnerField, field_width);
        } else {
            std::memcpy(bytes + e.field, kAvailableField, field_width);
            std::memset(bytes + e.comdat, ' ', comdat_width);
        }
    }
    if (result.status == kCcShareApplied && !os_write_file(ll_path, text)) result.status = kCcShareNoWrite;
    arena_destroy(arena);
    return result;
}

}  // namespace uc::ucc
