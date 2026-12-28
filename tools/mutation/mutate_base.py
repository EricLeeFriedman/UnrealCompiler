#!/usr/bin/env python3
"""Mutation test for src/base: are the tests strong enough to catch real bugs?

Each entry in MUTANTS is one deliberate bug: (file, exact text, replacement). For each one the
script applies the change, rebuilds, runs the tests, and restores the file. A mutant is
"killed" if the build or any test fails. A mutant that survives is a bug the test suite would
not have noticed, which means a test is missing.

    python tools/mutation/mutate_base.py --build build/debug --build build/release
    python tools/mutation/mutate_base.py --build build/debug 12 40 41     # only these mutants

Each --build is a folder build.py built (python build.py --config debug, and again with
--config release; see docs/memory.md): each mutant is built and tested again the same way there.
Use one debug and one release build: some checks exist only in one of them. Every mutant is a
whole build, so a full run takes an hour or more; it is run by hand after changing src/base or
its tests, not as part of build.py test.

Exit code 0 means every mutant was killed. "STALE" means the text to replace is no longer in
the file exactly once: the source changed and the entry needs updating (also exit code 1).

Bugs that cannot be observed are deliberately not listed, for example removing a defensive
overflow check that an earlier check already makes unreachable.

The script edits source files in place and restores them, including on Ctrl-C. Do not edit
src/base while it runs, and commit your work first.
"""

import json
import os
import signal
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

MUTANTS = [
    ('src/base/arena.h',
     'u64 start = (arena->pos + (align - 1)) & ~(align - 1);\n    u64 end = start + size;\n    if (start < arena->pos',
     'u64 start = (arena->pos + (align - 1)) & ~(align - 2);\n    u64 end = start + size;\n    if (start < arena->pos'),
    ('src/base/arena.h',
     'end < start || end > arena->committed) [[unlikely]]',
     'end < start || end > arena->committed + 1) [[unlikely]]'),
    ('src/base/arena.h',
     'end < start || end > arena->committed) [[unlikely]]',
     'end > arena->committed + arena->commit_chunk * 0 + (end < start ? 0 : 0)) [[unlikely]]'),
    ('src/base/arena.h',
     '    arena->pos = end;\n    void* p = arena->base + start;',
     '    arena->pos = end + 1;\n    void* p = arena->base + start;'),
    ('src/base/arena.h',
     'if (start < used) std::memset(p, 0, min_of(size, used - start));',
     'if (start < used) std::memset(p, 0, min_of(size, used - start) / 2);'),
    ('src/base/arena.h',
     'const u64 used = UC_DEBUG ? ~u64{0} : arena_peak(arena);',
     'const u64 used = UC_DEBUG ? ~u64{0} : arena_pos(arena);'),
    ('src/base/arena.h',
     'if (count > ~u64{0} / sizeof(T)) [[unlikely]] detail::arena_fatal_exhausted(arena, ~u64{0}, 1);',
     'if (false) [[unlikely]] detail::arena_fatal_exhausted(arena, ~u64{0}, 1);'),
    ('src/base/arena.h',
     'return static_cast<T*>(arena_push(arena, count * sizeof(T), alignof(T)));',
     'return static_cast<T*>(arena_push(arena, count * sizeof(T), 1));'),
    ('src/base/arena.h',
     'inline u64 arena_peak(const Arena* arena) { return max_of(arena->peak, arena->pos); }',
     'inline u64 arena_peak(const Arena* arena) { return arena->peak; }'),
    ('src/base/arena.h',
     'if (p == nullptr) [[unlikely]] detail::arena_fatal_exhausted(arena, size, align);\n    return p;',
     'return p;'),
    ('src/base/arena.cpp',
     '    reserved -= reserved % chunk;',
     '    reserved -= 0;'),
    ('src/base/arena.cpp',
     '    if (end < start) return nullptr;         // overflow',
     '    '),
    ('src/base/arena.cpp',
     '    if (end > arena->reserved) return nullptr;',
     '    if (end > arena->reserved + 1) return nullptr;'),
    ('src/base/arena.cpp',
     '    if (end > arena->reserved) return nullptr;',
     '    if (end >= arena->reserved) return nullptr;'),
    ('src/base/arena.cpp',
     '        u64 target = end + (arena->commit_chunk - 1);\n        target -= target % arena->commit_chunk;\n        u64 grow',
     '        u64 target = end + (arena->commit_chunk - 1) + arena->commit_chunk;\n        target -= target % arena->commit_chunk;\n        u64 grow'),
    ('src/base/arena.cpp',
     '        if (!os_commit_waiting(arena->base + arena->committed, grow)) return nullptr;',
     '        if (!os_commit_waiting(arena->base + arena->committed, grow - os_page_size())) return nullptr;'),
    ('src/base/arena.cpp',
     '        arena->committed = target;\n    }\n\n    arena->pos = end;',
     '        arena->committed = target;\n    }\n\n    arena->pos = start;'),
    ('src/base/arena.cpp',
     '    UC_CHECK(pos <= arena->pos);\n    if (arena->pos > arena->peak) arena->peak = arena->pos;',
     '    if (arena->pos > arena->peak) arena->peak = arena->pos;'),
    ('src/base/arena.cpp',
     '    if (arena->pos > arena->peak) arena->peak = arena->pos;\n    u64 freed',
     '    u64 freed'),
    ('src/base/arena.cpp',
     '    arena->pos = pos;\n}\n\nvoid arena_trim',
     '    arena->pos = pos > 0 ? pos - 1 : 0;\n}\n\nvoid arena_trim'),
    ('src/base/arena.cpp',
     'u64 keep = max_of(arena->pos, min_of(keep_committed, arena->committed));',
     'u64 keep = min_of(keep_committed, arena->committed);'),
    ('src/base/arena.cpp',
     'u64 keep = max_of(arena->pos, min_of(keep_committed, arena->committed));',
     'u64 keep = arena->pos + keep_committed * 0;'),
    ('src/base/arena.cpp',
     '    arena->committed = target;\n}',
     '    arena->committed = target + arena->commit_chunk;\n}'),
    ('src/base/arena.cpp',
     '    dst[s.len] = 0;\n    return Str{dst, s.len};',
     '    return Str{dst, s.len};'),
    ('src/base/thread_arenas.cpp',
     'constinit thread_local ThreadArenas t_arenas = {};',
     'constinit ThreadArenas t_arenas = {};'),
    ('src/base/thread_arenas.cpp',
     '            if (conflicts[c] == candidate) {',
     '            if (conflicts[c] != candidate) {'),
    ('src/base/thread_arenas.cpp',
     '        if (!conflict) return Scratch{candidate, candidate->pos};',
     '        if (!conflict) return Scratch{candidate, 0};'),
    ('src/base/thread_arenas.cpp',
     '        if (!conflict) return Scratch{candidate, candidate->pos};',
     '        if (!conflict || true) return Scratch{candidate, candidate->pos};'),
    ('src/base/thread_arenas.cpp',
     '        UC_CHECK(t_arenas.scratch[i].pos == 0);  // a scratch scope is still open',
     '        '),
    ('src/base/array.h',
     '        if (count == capacity) [[unlikely]] grow_to_fit(1);',
     '        if (count > capacity) [[unlikely]] grow_to_fit(1);'),
    ('src/base/array.h',
     '        if (n > capacity - count) [[unlikely]] grow_to_fit(n);',
     '        if (n > capacity - count + 1) [[unlikely]] grow_to_fit(n);'),
    ('src/base/array.h',
     '        UC_CHECK(count != 0);\n        return data[--count];',
     '        return data[--count];'),
    ('src/base/array.h',
     '        UC_CHECK(new_count <= count);',
     '        '),
    ('src/base/array.h',
     'reinterpret_cast<const u8*>(data) + u64{capacity} * sizeof(T) == arena->base + arena->pos;',
     'reinterpret_cast<const u8*>(data) + u64{capacity} * sizeof(T) <= arena->base + arena->pos;'),
    ('src/base/array.h',
     '        return data != nullptr &&\n',
     '        return false &&\n'),
    ('src/base/array.h',
     '        if (count != 0) std::memcpy(static_cast<void*>(new_data), data, u64{count} * sizeof(T));',
     '        if (count != 0) std::memcpy(static_cast<void*>(new_data), data, u64{count} * sizeof(T) - 1);'),
    ('src/base/array.h',
     '            u64 new_capacity = min_of<u64>(max_of<u64>(needed, capacity + step), 0xFFFFFFFFull);',
     '            u64 new_capacity = min_of<u64>(max_of<u64>(needed, u64{capacity} * 2 + step), 0xFFFFFFFFull);'),
    ('src/base/array.h',
     '                new_capacity = needed;\n',
     '                new_capacity = needed + 1;\n'),
    ('src/base/array.h',
     '        if (min_capacity > capacity) grow_to_fit(min_capacity - count);',
     '        if (min_capacity > capacity) grow_to_fit(min_capacity - capacity);'),
    ('src/base/array.h',
     '        T* new_data = push_array<T>(arena, new_capacity);',
     '        T* new_data = static_cast<T*>(arena_push(arena, new_capacity * sizeof(T), 1));'),
    ('src/base/hash.h',
     '            b = detail::hash_read64(p + len - 8);\n        } else if (len >= 4)',
     '            b = detail::hash_read64(p + 8);\n        } else if (len >= 4)'),
    ('src/base/hash.h',
     '            b = detail::hash_read32(p + len - 4);',
     '            b = detail::hash_read32(p);'),
    ('src/base/hash.h',
     '            a = (u64{p[0]} << 16) | (u64{p[len >> 1]} << 8) | p[len - 1];',
     '            a = (u64{p[0]} << 16) | (u64{p[len >> 1]} << 8);'),
    ('src/base/hash.h',
     '        } while (remaining > 16);',
     '        } while (remaining > 32);'),
    ('src/base/hash.h',
     '        a = detail::hash_read64(p + remaining - 16);',
     '        a = detail::hash_read64(p);'),
    ('src/base/hash.h',
     '    return detail::hash_mum(k2 ^ len, detail::hash_mum(a, b) ^ k0);',
     '    return detail::hash_mum(k2 ^ (len * 0), detail::hash_mum(a, b) ^ k0);'),
    ('src/base/hash.h',
     '    return detail::hash_mum(k2 ^ len, detail::hash_mum(a, b) ^ k0);',
     '    return detail::hash_mum(a, b) ^ k0 ^ len ^ k2;'),
    ('src/base/hash.h',
     '    u64 h = seed ^ detail::hash_mum(seed ^ k0, k1);',
     '    u64 h = detail::hash_mum(k0, k1) + seed * 0;'),
    ('src/base/hash.h',
     '    x ^= x >> 30;\n    x *= 0xBF58476D1CE4E5B9ull;',
     '    x *= 0xBF58476D1CE4E5B9ull;'),
    ('src/base/hash.h',
     '    x ^= x >> 31;\n    return x;',
     '    return x;'),
    ('src/base/hash_index.cpp',
     '    if (u64{count} + 1 > u64{capacity} / 4 * 3) [[unlikely]] {',
     '    if (u64{count} + 1 > u64{capacity}) [[unlikely]] {'),
    ('src/base/hash_index.cpp',
     '        if (slots[i].id != kNone) place(new_slots, mask, slots[i].tag, slots[i].id);',
     '        if (slots[i].id != kNone && i != 3) place(new_slots, mask, slots[i].tag, slots[i].id);'),
    ('src/base/hash_index.cpp',
     '    std::memset(new_slots, 0xFF, u64{new_capacity} * sizeof(Slot));',
     '    std::memset(new_slots, 0xFF, u64{new_capacity} * sizeof(Slot) - 8);'),
    ('src/base/hash_index.cpp',
     '    while (slots[i].id != HashIndex::kNone) i = (i + 1) & mask;',
     '    while (slots[i].id != HashIndex::kNone) i = (i + 2) & mask;'),
    ('src/base/hash_index.cpp',
     '    UC_CHECK(id != kNone);\n',
     '    '),
    ('src/base/hash_index.cpp',
     '    if (capacity != 0) std::memset(slots, 0xFF, u64{capacity} * sizeof(Slot));\n    count = 0;',
     '    count = 0;'),
    ('src/base/hash_index.h',
     '            if (slot.tag == tag && matches(slot.id)) return slot.id;',
     '            if (slot.tag == tag) { (void)matches; return slot.id; }'),
    ('src/base/hash_index.h',
     '            if (slot.tag == tag && matches(slot.id)) return slot.id;',
     '            if (matches(slot.id)) return slot.id; else if (slot.tag == tag) return kNone;'),
    ('src/base/hash_index.h',
     '        for (u32 i = tag & mask;; i = (i + 1) & mask) {',
     '        for (u32 i = tag & mask;; i = (i + 1)) {'),
    ('src/base/hash_index.cpp',
     '        rebuild(capacity == 0 ? kMinCapacity : capacity * 2);',
     '        rebuild(capacity == 0 ? kMinCapacity : capacity * 4);'),
    ('src/base/hash_map.h',
     '            if (((j - home) & mask) >= ((j - hole) & mask)) {',
     '            if (((j - home) & mask) > ((j - hole) & mask)) {'),
    ('src/base/hash_map.h',
     '            if (((j - home) & mask) >= ((j - hole) & mask)) {',
     '            if (home <= hole && j >= 0) {'),
    ('src/base/hash_map.h',
     '            if (((j - home) & mask) >= ((j - hole) & mask)) {',
     '            if (home <= mask) {'),
    ('src/base/hash_map.h',
     '                values[hole] = values[j];\n',
     '                '),
    ('src/base/hash_map.h',
     '        set_empty(hole);\n        --count;',
     '        --count;'),
    ('src/base/hash_map.h',
     '        set_empty(hole);\n        --count;',
     '        set_empty(hole);'),
    ('src/base/hash_map.h',
     '        while (!is_empty(i) && Key::bits(keys[i]) != bits) i = (i + 1) & mask;',
     '        while (!is_empty(i) && Key::bits(keys[i]) != bits) i = (i + 1) & (mask >> 1);'),
    ('src/base/hash_map.h',
     '        V* slot = find_or_add_slot(key, &added);\n        *slot = value;',
     '        V* slot = find_or_add_slot(key, &added);\n        if (added) *slot = value;'),
    ('src/base/hash_map.h',
     '        if (was_added) *slot = initial;',
     '        *slot = initial;'),
    ('src/base/hash_map.h',
     '        if (Key::bits(key) == Key::kEmpty) [[unlikely]] UC_FATAL("HashMap: the all-ones key is reserved");',
     '        '),
    ('src/base/hash_map.h',
     '            if (u64{count} + 1 <= u64{capacity} / 4 * 3) {',
     '            if (u64{count} + 1 < u64{capacity}) {'),
    ('src/base/hash_map.h',
     '                values[slot] = old_values[i];',
     '                values[slot] = old_values[slot & (old_capacity - 1)];'),
    ('src/base/hash_map.h',
     '        std::memset(static_cast<void*>(keys), 0xFF, u64{new_capacity} * sizeof(K));\n\n',
     '        std::memset(static_cast<void*>(keys), 0xFF, u64{new_capacity} * sizeof(K) / 2);\n\n'),
    ('src/base/hash_map.h',
     '        if (capacity != 0) std::memset(static_cast<void*>(keys), 0xFF, u64{capacity} * sizeof(K));\n        count = 0;',
     '        count = 0;'),
    ('src/base/hash_map.h',
     '        if (needed > capacity) rebuild(needed);',
     '        rebuild(needed);'),
    ('src/base/hash_map.h',
     '    static constexpr u64 kEmpty = ~0ull;',
     '    static constexpr u64 kEmpty = 0xFFFFFFFFull;'),
    ('src/base/hash_map.h',
     '        return static_cast<u32>(hash_u64(Key::bits(key)) >> 32) & (capacity - 1);',
     '        return static_cast<u32>(Key::bits(key) >> 32) & (capacity - 1);'),
    ('src/base/string_table.cpp',
     '        return e.len == s.len && (s.len == 0 || std::memcmp(bytes + e.offset, s.data, s.len) == 0);',
     '        return (s.len == 0 || std::memcmp(bytes + e.offset, s.data, min_of<u64>(e.len, s.len)) == 0);'),
    ('src/base/string_table.cpp',
     '        return e.len == s.len && (s.len == 0 || std::memcmp(bytes + e.offset, s.data, s.len) == 0);',
     '        return e.len == s.len && bytes != nullptr;'),
    ('src/base/string_table.cpp',
     '        return e.len == s.len && (s.len == 0 || std::memcmp(bytes + e.offset, s.data, s.len) == 0);',
     '        return e.len == s.len && (s.len == 0 || std::memcmp(bytes + e.offset, s.data, s.len - 1) == 0);'),
    ('src/base/string_table.cpp',
     '    if (id != HashIndex::kNone) return StrId{id};\n\n    u64 offset',
     '    u64 offset'),
    ('src/base/string_table.cpp',
     '    dst[s.len] = 0;\n\n    id =',
     '    id ='),
    ('src/base/string_table.cpp',
     '    table->index.add(hash, id);\n    return StrId{id};',
     '    return StrId{id};'),
    ('src/base/string_table.cpp',
     '    UC_CHECK(id.value < table->entries.count);',
     '    UC_CHECK(id.value <= table->entries.count);'),
    ('src/base/string_table.cpp',
     '    arena_reset(&table->index_arena);\n    table->entries.init',
     '    table->entries.init'),
    ('src/base/string_table.cpp',
     '    table->index.init(&table->index_arena);\n    add_empty_string(table);\n}\n\nStrId',
     '    add_empty_string(table);\n}\n\nStrId'),
    ('src/base/string_table.cpp',
     '    if (out_id) *out_id = StrId{id};',
     '    if (out_id) *out_id = StrId{id + 1};'),
    ('src/base/string_table.cpp',
     '    char* dst = static_cast<char*>(arena_push(&table->bytes, s.len + 1, 1));',
     '    char* dst = static_cast<char*>(arena_push(&table->bytes, s.len + 1, 8));'),
    ('src/base/heap_guard.cpp',
     '    if (atomic_load(&g_sealed) == 0) return;',
     '    if (atomic_load(&g_sealed) != 0) return;'),
    ('src/base/heap_guard.cpp',
     '    if (t_allow_depth != 0 || t_in_handler) return;',
     '    if (t_in_handler) return;'),
    ('src/base/heap_guard.cpp',
     '    if (t_allow_depth != 0 || t_in_handler) return;',
     '    return;'),
    ('src/base/heap_guard.cpp',
     'constinit thread_local volatile u32 t_allow_depth = 0;',
     'constinit volatile u32 t_allow_depth = 0;'),
    ('src/base/heap_guard.cpp',
     '    atomic_add(&g_allocations, 1);\n    if (atomic_load(&g_sealed)',
     '    if (atomic_load(&g_sealed)'),
    ('src/base/heap_guard.cpp',
     '    t_allow_depth = t_allow_depth - 1;',
     '    t_allow_depth = 0;'),
    ('src/base/heap_guard.cpp',
     '        default_violation_handler(size);',
     '        if (size == ~0ull) default_violation_handler(size);'),
    ('src/base/heap_hooks.cpp',
     '    if (t_inside_new == 0) uc::heap_guard_note_allocation(size);',
     '    uc::heap_guard_note_allocation(size);'),
    ('src/base/heap_hooks.cpp',
     'void* calloc(std::size_t count, std::size_t size) noexcept {\n    note_malloc(count * size);',
     'void* calloc(std::size_t count, std::size_t size) noexcept {'),
    ('src/base/heap_hooks.cpp',
     '    if (size != 0) note_malloc(size);\n    return __libc_realloc(p, size);',
     '    return __libc_realloc(p, size);'),
    ('src/base/heap_hooks.cpp',
     '    uc::heap_guard_note_allocation(size);\n    if (size == 0) size = 1;',
     '    if (size == 0) size = 1;'),
    ('src/base/os.cpp',
     '    return mprotect(p, size, PROT_READ | PROT_WRITE) == 0;',
     '    return mprotect(p, size, PROT_READ | PROT_WRITE) == 0 || true;'),
    ('src/base/os.cpp',
     '    void* r = mmap(p, size, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE | MAP_FIXED, -1, 0);\n    UC_CHECK(r == p);',
     '    void* r = p; (void)size; UC_CHECK(r == p);'),
    ('src/base/os.cpp',
     '    atomic_add(&g_commit_calls, 1);\n    return mprotect',
     '    return mprotect'),
    ('src/base/core.cpp',
     '    for (u32 i = 0; i < n; ++i) out[i] = tmp[n - 1 - i];',
     '    for (u32 i = 0; i < n; ++i) out[i] = tmp[i];'),
    ('src/base/core.cpp',
     '    if (FatalHandler handler = atomic_load(&g_fatal_handler)) {\n        handler(file, line, message);\n    }',
     '    '),
    ('src/base/core.h',
     'constexpr u64 align_up(u64 x, u64 align) { return (x + (align - 1)) & ~(align - 1); }',
     'constexpr u64 align_up(u64 x, u64 align) { return (x + align) & ~(align - 1); }'),
    ('src/base/core.h',
     '    return a.len == b.len && (a.len == 0 || std::memcmp(a.data, b.data, a.len) == 0);',
     '    return (a.len == 0 || std::memcmp(a.data, b.data, min_of(a.len, b.len)) == 0);'),
    ('src/base/core.h',
     '    while (p < x) p <<= 1;',
     '    while (p <= x) p <<= 1;'),
]


def run(command, timeout):
    process = subprocess.Popen(command, cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                               text=True, start_new_session=(os.name != "nt"))
    try:
        output, _ = process.communicate(timeout=timeout)
        return process.returncode, output
    except subprocess.TimeoutExpired:
        # A mutant may loop forever; that counts as caught.
        if os.name == "nt":
            process.kill()
        else:
            os.killpg(process.pid, signal.SIGKILL)
        process.communicate()
        return 124, "timeout"


def strip_out(argv):
    """build.json's arguments without --out and its folder (given here as the build directory)."""
    out = []
    skip = False
    for a in argv:
        if skip:
            skip = False
        elif a == "--out":
            skip = True
        elif not a.startswith("--out="):
            out.append(a)
    return out


def killed_by(build_dir):
    """Returns a short reason if this build directory catches the current mutant, else None."""
    info = os.path.join(build_dir, "build.json")
    if not os.path.isfile(info):
        return "no build.py build in %s" % build_dir
    with open(info, encoding="utf-8") as handle:
        argv = json.load(handle).get("argv", [])
    script = os.path.join(ROOT, "build.py")
    build = [sys.executable, script, "build", "--out", build_dir] + strip_out(argv)
    test = [sys.executable, script, "test", "--out", build_dir]
    code, _ = run(build, 900)
    if code != 0:
        return "does not compile"
    code, _ = run(test, 900)
    if code != 0:
        return "tests fail"
    return None


def main(argv):
    builds = []
    selected = set()
    args = argv[1:]
    while args:
        arg = args.pop(0)
        if arg == "--build" and args:
            builds.append(args.pop(0))
        elif arg.isdigit():
            selected.add(int(arg))
        else:
            print(__doc__)
            return 2
    if not builds:
        print(__doc__)
        return 2

    # The unmodified tree must pass, or every mutant would look killed.
    for build_dir in builds:
        reason = killed_by(build_dir)
        if reason:
            print("baseline is broken in %s (%s); fix that first" % (build_dir, reason))
            return 2

    survived = []
    stale = []
    killed = 0
    for index, (relative, old, new) in enumerate(MUTANTS):
        if selected and index not in selected:
            continue
        path = os.path.join(ROOT, relative)
        with open(path, encoding="utf-8") as handle:
            original = handle.read()
        if original.count(old) != 1:
            stale.append(index)
            print("%3d STALE    %s: %r" % (index, relative, old[:60]), flush=True)
            continue
        with open(path, "w", encoding="utf-8", newline="") as handle:
            handle.write(original.replace(old, new))
        try:
            reason = None
            for build_dir in builds:
                reason = killed_by(build_dir)
                if reason:
                    break
        finally:
            with open(path, "w", encoding="utf-8", newline="") as handle:
                handle.write(original)
        if reason:
            killed += 1
            print("%3d killed   (%s)" % (index, reason), flush=True)
        else:
            survived.append(index)
            print("%3d SURVIVED %s: %r -> %r" % (index, relative, old[:70], new[:70]), flush=True)

    # Leave the build directories matching the restored sources.
    for build_dir in builds:
        killed_by(build_dir)

    print("mutants: %d killed, %d survived %s, %d stale %s"
          % (killed, len(survived), survived, len(stale), stale))
    return 0 if not survived and not stale else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv))
