#include "base/string_table.h"

#include "base/hash.h"

namespace uc {

namespace {
constexpr u64 kMaxBytes = 0x100000000ull;  // offsets are 32-bit

void add_empty_string(StringTable* table) {
    char* nul = static_cast<char*>(arena_push(&table->bytes, 1, 1));
    *nul = 0;
    u32 id = table->entries.push(StringTable::Entry{0, 0});
    table->index.add(hash_bytes(nullptr, 0), id);
}

u32 lookup(const StringTable* table, Str s, u64 hash) {
    const StringTable::Entry* entries = table->entries.data;
    const u8* bytes = table->bytes.base;
    return table->index.find(hash, [&](u32 id) {
        const StringTable::Entry& e = entries[id];
        return e.len == s.len && (s.len == 0 || std::memcmp(bytes + e.offset, s.data, s.len) == 0);
    });
}
}  // namespace

bool strtab_init(StringTable* table, const StringTableDesc& desc) {
    u64 bytes_size = desc.bytes_reserve_size != 0 ? desc.bytes_reserve_size : kMaxBytes;
    u64 entries_size = desc.entries_reserve_size != 0 ? desc.entries_reserve_size : gigabytes(1);
    u64 index_size = desc.index_reserve_size != 0 ? desc.index_reserve_size : gigabytes(4);
    ArenaDesc bytes_desc = {min_of(bytes_size, kMaxBytes), desc.commit_chunk, "string table bytes"};
    ArenaDesc entries_desc = {entries_size, desc.commit_chunk, "string table entries"};
    ArenaDesc index_desc = {index_size, desc.commit_chunk, "string table index"};
    if (!arena_init(&table->bytes, bytes_desc)) return false;
    if (!arena_init(&table->entries_arena, entries_desc)) {
        arena_destroy(&table->bytes);
        return false;
    }
    if (!arena_init(&table->index_arena, index_desc)) {
        arena_destroy(&table->entries_arena);
        arena_destroy(&table->bytes);
        return false;
    }
    table->entries.init(&table->entries_arena);
    table->index.init(&table->index_arena);
    add_empty_string(table);
    return true;
}

void strtab_destroy(StringTable* table) {
    arena_destroy(&table->index_arena);
    arena_destroy(&table->entries_arena);
    arena_destroy(&table->bytes);
    table->entries = {};
    table->index = {};
}

void strtab_reset(StringTable* table) {
    arena_reset(&table->bytes);
    arena_reset(&table->entries_arena);
    arena_reset(&table->index_arena);
    table->entries.init(&table->entries_arena);
    table->index.init(&table->index_arena);
    add_empty_string(table);
}

StrId strtab_intern(StringTable* table, Str s) {
    return strtab_intern_hashed(table, s, hash_bytes(s.data, s.len));
}

bool strtab_find(const StringTable* table, Str s, StrId* out_id) {
    return strtab_find_hashed(table, s, hash_bytes(s.data, s.len), out_id);
}

StrId strtab_intern_hashed(StringTable* table, Str s, u64 hash) {
    u32 id = lookup(table, s, hash);
    if (id != HashIndex::kNone) return StrId{id};

    u64 offset = table->bytes.pos;
    if (s.len >= kMaxBytes || offset + s.len + 1 > kMaxBytes) [[unlikely]] {
        UC_FATAL("string table is full (4 GiB of string bytes)");
    }
    char* dst = static_cast<char*>(arena_push(&table->bytes, s.len + 1, 1));
    if (s.len != 0) std::memcpy(dst, s.data, s.len);
    dst[s.len] = 0;

    id = table->entries.push(StringTable::Entry{static_cast<u32>(offset), static_cast<u32>(s.len)});
    table->index.add(hash, id);
    return StrId{id};
}

bool strtab_find_hashed(const StringTable* table, Str s, u64 hash, StrId* out_id) {
    u32 id = lookup(table, s, hash);
    if (id == HashIndex::kNone) return false;
    if (out_id) *out_id = StrId{id};
    return true;
}

Str strtab_get(const StringTable* table, StrId id) {
    UC_CHECK(id.value < table->entries.count);
    const StringTable::Entry& e = table->entries.data[id.value];
    return Str{reinterpret_cast<const char*>(table->bytes.base) + e.offset, e.len};
}

}  // namespace uc
