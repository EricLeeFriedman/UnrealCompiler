// The end-to-end claim: once a worker has warmed up, compiling translation units makes no
// heap allocations and no memory system calls at all, on any thread.
//
// Each worker owns the arenas the plan gives it (TU, output, a dedicated arena per large
// table, scratch) and repeatedly runs a job shaped like a compile: intern identifiers, fill
// token and node tables, build symbol maps, format output through scratch memory, then reset
// everything. Results are checksummed so the work cannot be optimised away and so reuse of
// reset memory is checked for correctness, not just for silence.
#include <thread>

#include "base/array.h"
#include "base/hash_map.h"
#include "base/heap_guard.h"
#include "base/os.h"
#include "base/string_table.h"
#include "base/thread_arenas.h"
#include "test.h"

using namespace uct;

namespace {

constexpr u32 kWorkers = 4;
constexpr u32 kWarmupJobs = 3;
constexpr u32 kMeasuredJobs = 40;
constexpr u32 kTokensPerJob = 60000;

struct Token {
    u32 kind;
    StrId text;
};
struct SymbolTag;
using SymbolId = Id<SymbolTag>;
struct Symbol {
    StrId name;
    u32 first_use;
    u32 use_count;
};

struct Worker {
    Arena tu;       // per-TU data that does not need to grow in place
    Arena tokens_arena;
    Arena output;
    StringTable names;
    Array<Token> tokens;
    Array<Symbol> symbols;
    HashMap<StrId, SymbolId> symbol_of_name;
    bool ok;
};

struct Shared {
    Worker workers[kWorkers];
    u64 checksum[kWorkers];
    u64 first_checksum[kWorkers];
    u32 mismatched_checksums[kWorkers];
    u32 warmed_up;
    u32 go;
    u32 finished;
    u32 release;
};

bool worker_init(Worker* w) {
    bool ok = arena_init(&w->tu, {.reserve_size = gigabytes(1), .name = "tu"});
    ok = ok && arena_init(&w->tokens_arena, {.reserve_size = gigabytes(1), .name = "tokens"});
    ok = ok && arena_init(&w->output, {.reserve_size = gigabytes(1), .name = "output"});
    ok = ok && strtab_init(&w->names);
    ok = ok && thread_arenas_init();
    return ok;
}

void worker_shutdown(Worker* w) {
    thread_arenas_shutdown();
    strtab_destroy(&w->names);
    arena_destroy(&w->output);
    arena_destroy(&w->tokens_arena);
    arena_destroy(&w->tu);
}

// Writes "name#count\n" lines for every symbol via scratch, the way diagnostics or an object
// writer would, and returns a checksum of the output image.
u64 emit(Worker* w) {
    for (const Symbol& symbol : w->symbols) {
        Scratch scratch = scratch_begin(&w->output);
        Str name = strtab_get(&w->names, symbol.name);
        char* line = push_array<char>(scratch.arena, name.len + 32);
        std::memcpy(line, name.data, name.len);
        u64 n = name.len;
        line[n++] = '#';
        n += format_u64(line + n, symbol.use_count);
        line[n++] = '\n';
        char* out = push_array<char>(&w->output, n);
        std::memcpy(out, line, n);
        scratch_end(scratch);
    }
    return hash_bytes(w->output.base, w->output.pos);
}

u64 run_job(Worker* w, u64 seed) {
    arena_reset(&w->tu);
    arena_reset(&w->tokens_arena);
    arena_reset(&w->output);
    strtab_reset(&w->names);
    w->tokens.init(&w->tokens_arena);
    w->symbols.init(&w->tu);
    w->symbol_of_name.init(&w->tu);
    w->symbols.push(Symbol{});  // element 0 is the "none" symbol

    Rng rng = {seed};
    char text[48];
    for (u32 i = 0; i < kTokensPerJob; ++i) {
        // Zipf-ish: a few identifiers are very common, most are rare.
        u64 r = rng.below(1000);
        u32 ident = static_cast<u32>(r < 600 ? rng.below(50) : r < 950 ? rng.below(2000) : rng.below(40000));
        std::memcpy(text, "ident_", 6);
        u32 len = 6 + format_u64(text + 6, ident);
        StrId name = strtab_intern(&w->names, Str{text, len});
        w->tokens.push(Token{static_cast<u32>(r % 17), name});

        bool added = false;
        SymbolId* id = w->symbol_of_name.find_or_add(name, SymbolId{}, &added);
        if (added) *id = SymbolId{w->symbols.push(Symbol{name, i, 0})};
        ++w->symbols[id->value].use_count;
    }

    u64 checksum = emit(w);
    checksum ^= hash_bytes(w->tokens.data, u64{w->tokens.count} * sizeof(Token));
    checksum ^= hash_u64(w->symbols.count) ^ hash_u64(strtab_count(&w->names));
    // Internal consistency: uses add up, and names map back to their symbols.
    u64 uses = 0;
    for (u32 s = 1; s < w->symbols.count; ++s) {
        uses += w->symbols[s].use_count;
        SymbolId* id = w->symbol_of_name.find(w->symbols[s].name);
        if (id == nullptr || id->value != s) w->ok = false;
    }
    if (uses != kTokensPerJob) w->ok = false;
    if (w->symbols.count - 1 != strtab_count(&w->names) - 1) w->ok = false;
    return checksum;
}

void worker_thread(u32 index, void* user) {
    Shared* shared = static_cast<Shared*>(user);
    Worker* w = &shared->workers[index];
    w->ok = worker_init(w);
    if (w->ok) {
        // Warm-up jobs commit the memory the workload needs. Every job uses the same seed,
        // as a server recompiling the same TU would, so later jobs need no more than these.
        for (u32 job = 0; job < kWarmupJobs; ++job) shared->first_checksum[index] = run_job(w, index + 1);
    }
    atomic_add(&shared->warmed_up, 1);
    while (atomic_load(&shared->go) == 0) std::this_thread::yield();

    if (w->ok) {
        for (u32 job = 0; job < kMeasuredJobs; ++job) {
            shared->checksum[index] = run_job(w, index + 1);
            if (shared->checksum[index] != shared->first_checksum[index]) ++shared->mismatched_checksums[index];
        }
    }
    atomic_add(&shared->finished, 1);
    while (atomic_load(&shared->release) == 0) std::this_thread::yield();
    if (w->ok) worker_shutdown(w);
}

struct Measurement {
    OsMemStats os_before, os_after;
    HeapStats heap_before, heap_after;
};

// Runs alongside the workers and takes the before/after readings exactly around the
// measured phase, while all workers are parked.
void coordinator_thread(Shared* shared, Measurement* m) {
    while (atomic_load(&shared->warmed_up) != kWorkers) std::this_thread::yield();
    m->os_before = os_mem_stats();
    m->heap_before = heap_stats();
    atomic_store(&shared->go, 1);
    while (atomic_load(&shared->finished) != kWorkers) std::this_thread::yield();
    m->os_after = os_mem_stats();
    m->heap_after = heap_stats();
    atomic_store(&shared->release, 1);
}

struct Context {
    Shared* shared;
    Measurement* measurement;
};

void thread_entry(u32 index, void* user) {
    Context* context = static_cast<Context*>(user);
    if (index == kWorkers) {
        coordinator_thread(context->shared, context->measurement);
    } else {
        worker_thread(index, context->shared);
    }
}

}  // namespace

TEST(steady_state_makes_no_heap_allocations_and_no_memory_syscalls) {
    static Shared shared;
    static Measurement m;
    for (u32 i = 0; i < kWorkers; ++i) shared.mismatched_checksums[i] = 0;
    atomic_store(&shared.warmed_up, 0);
    atomic_store(&shared.go, 0);
    atomic_store(&shared.finished, 0);
    atomic_store(&shared.release, 0);
    Context context{&shared, &m};
    run_threads(kWorkers + 1, thread_entry, &context);

    for (u32 i = 0; i < kWorkers; ++i) {
        CHECK(shared.workers[i].ok);
        CHECK_EQ(shared.mismatched_checksums[i], 0);  // reused memory gives identical results
        CHECK(shared.checksum[i] != 0);
        for (u32 j = 0; j < i; ++j) CHECK(shared.checksum[i] != shared.checksum[j]);  // real, distinct work
    }

    // The measured phase: 4 threads x 40 jobs x 60,000 tokens.
    CHECK_EQ(m.heap_after.allocations - m.heap_before.allocations, 0);
    CHECK_EQ(m.heap_after.violations - m.heap_before.violations, 0);
    CHECK_EQ(m.os_after.commit_calls - m.os_before.commit_calls, 0);
    CHECK_EQ(m.os_after.reserve_calls - m.os_before.reserve_calls, 0);
    CHECK_EQ(m.os_after.decommit_calls - m.os_before.decommit_calls, 0);
    CHECK_EQ(m.os_after.release_calls - m.os_before.release_calls, 0);
}
