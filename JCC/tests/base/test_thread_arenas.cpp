#include "base/thread_arenas.h"
#include "test.h"

using namespace uct;

TEST(thread_arenas_lifecycle) {
    CHECK(!thread_arenas_ready());
    CHECK_FATAL(scratch_begin());  // using scratch before init is a bug, reported loudly
    REQUIRE(thread_arenas_init({.scratch_reserve_size = megabytes(16)}));
    CHECK(thread_arenas_ready());
    CHECK(thread_scratch_arena(0) != thread_scratch_arena(1));
    CHECK(thread_scratch_arena(0)->reserved >= megabytes(16));
    CHECK_FATAL(thread_arenas_init());  // double init

    {
        // Shutdown with an open scope is a bug.
        Scratch open = scratch_begin();
        arena_push(open.arena, 8, 1);
        CHECK_FATAL(thread_arenas_shutdown());
        scratch_end(open);
    }
    thread_arenas_shutdown();
    CHECK(!thread_arenas_ready());
    thread_arenas_shutdown();  // harmless when not initialised

    // Can be initialised again (a worker thread that restarts).
    REQUIRE(thread_arenas_init());
    thread_arenas_shutdown();
}

TEST(scratch_avoids_conflicting_arenas) {
    REQUIRE(thread_arenas_init({.scratch_reserve_size = megabytes(16)}));
    Arena* s0 = thread_scratch_arena(0);
    Arena* s1 = thread_scratch_arena(1);

    Scratch a = scratch_begin();
    CHECK(a.arena == s0 || a.arena == s1);
    Scratch b = scratch_begin(a.arena);
    CHECK(b.arena != a.arena);
    CHECK(b.arena == s0 || b.arena == s1);
    Scratch c = scratch_begin(b.arena);
    CHECK(c.arena == a.arena);

    // An unrelated arena is not a conflict.
    Arena other = {};
    REQUIRE(arena_init(&other, {.reserve_size = megabytes(1)}));
    Scratch d = scratch_begin(&other);
    CHECK(d.arena == s0 || d.arena == s1);

    // A nested scope on the same arena gives back only what was pushed inside it.
    {
        void* outer_data = arena_push(a.arena, 100, 1);
        std::memset(outer_data, 0x11, 100);
        u64 outer_pos = a.arena->pos;
        Scratch nested = scratch_begin(b.arena);  // b conflicts, so this is a's arena again
        CHECK(nested.arena == a.arena);
        CHECK_EQ(nested.pos, outer_pos);
        arena_push(nested.arena, 5000, 1);
        scratch_end(nested);
        CHECK_EQ(a.arena->pos, outer_pos);
        CHECK_EQ(static_cast<u8*>(outer_data)[99], 0x11);
    }

    const Arena* both[2] = {s0, s1};
    CHECK_FATAL(scratch_begin(both, 2));
    const Arena* mixed[3] = {&other, s0, nullptr};
    Scratch e = scratch_begin(mixed, 3);
    CHECK(e.arena == s1);

    scratch_end(e);
    scratch_end(d);
    scratch_end(c);
    scratch_end(b);
    scratch_end(a);
    arena_destroy(&other);
    thread_arenas_shutdown();
}

// The pattern the two arenas exist for: a function builds its result in the caller's arena
// and uses scratch for temporaries, while the caller's arena is itself a scratch arena.
static Str repeat_string(Arena* out, Str s, u32 times) {
    Scratch scratch = scratch_begin(out);
    CHECK(scratch.arena != out);
    char* tmp = push_array<char>(scratch.arena, s.len * times);
    for (u32 i = 0; i < times; ++i) std::memcpy(tmp + i * s.len, s.data, s.len);
    Str result = push_str(out, Str{tmp, s.len * times});
    scratch_end(scratch);
    return result;
}

TEST(scratch_results_survive_callee_temporaries) {
    REQUIRE(thread_arenas_init({.scratch_reserve_size = megabytes(16)}));
    {
        Scratch outer = scratch_begin();
        u64 outer_pos = outer.arena->pos;
        Arena* other = thread_scratch_arena(0) == outer.arena ? thread_scratch_arena(1) : thread_scratch_arena(0);
        u64 other_pos = other->pos;

        Str first = repeat_string(outer.arena, str_lit("ab"), 3);
        Str second = repeat_string(outer.arena, str_lit("xyz"), 1000);
        CHECK(str_eq(first, str_lit("ababab")));
        CHECK_EQ(second.len, 3000);
        bool ok = true;
        for (u32 i = 0; i < 3000; ++i) ok = ok && second.data[i] == "xyz"[i % 3];
        CHECK(ok);

        CHECK(outer.arena->pos > outer_pos);  // results are still allocated
        CHECK_EQ(other->pos, other_pos);      // callee temporaries are gone
        scratch_end(outer);
    }
    CHECK_EQ(thread_scratch_arena(0)->pos, 0);
    CHECK_EQ(thread_scratch_arena(1)->pos, 0);
    thread_arenas_shutdown();
}

namespace {
constexpr u32 kThreads = 8;
struct PerThread {
    const Arena* scratch[2];
    u32 errors;
    bool init_ok;
};
struct Shared {
    PerThread threads[kThreads];
};

void thread_body(u32 index, void* user) {
    PerThread* me = &static_cast<Shared*>(user)->threads[index];
    me->errors = 0;
    me->init_ok = !thread_arenas_ready() && thread_arenas_init({.scratch_reserve_size = megabytes(64)});
    if (!me->init_ok) return;
    me->scratch[0] = thread_scratch_arena(0);
    me->scratch[1] = thread_scratch_arena(1);

    // Each thread fills scratch memory with its own values and checks nobody else wrote there.
    Rng rng = {index + 1};
    for (u32 round = 0; round < 200; ++round) {
        Scratch scratch = scratch_begin();
        u32 count = static_cast<u32>(rng.range(1, 20000));
        u64* values = push_array<u64>(scratch.arena, count);
        u64 salt = (u64{index} << 32) | round;
        for (u32 i = 0; i < count; ++i) values[i] = salt ^ (u64{i} * 0x9E3779B97F4A7C15ull);
        {
            Scratch nested = scratch_begin(scratch.arena);
            if (nested.arena == scratch.arena) ++me->errors;
            u8* noise = push_array<u8>(nested.arena, count);
            std::memset(noise, static_cast<int>(index), count);
            scratch_end(nested);
        }
        for (u32 i = 0; i < count; ++i) {
            if (values[i] != (salt ^ (u64{i} * 0x9E3779B97F4A7C15ull))) ++me->errors;
        }
        scratch_end(scratch);
    }
    if (thread_scratch_arena(0)->pos != 0 || thread_scratch_arena(1)->pos != 0) ++me->errors;
    thread_arenas_shutdown();
}
}  // namespace

TEST(thread_arenas_are_private_to_each_thread) {
    static Shared shared;
    CHECK(!thread_arenas_ready());  // the main thread's state is untouched by workers
    run_threads(kThreads, thread_body, &shared);
    CHECK(!thread_arenas_ready());

    for (u32 i = 0; i < kThreads; ++i) {
        CHECK(shared.threads[i].init_ok);
        CHECK_EQ(shared.threads[i].errors, 0);
        // No two threads were ever handed the same arena.
        for (u32 j = 0; j < i; ++j) {
            for (u32 a = 0; a < 2; ++a) {
                for (u32 b = 0; b < 2; ++b) {
                    CHECK(shared.threads[i].scratch[a] != shared.threads[j].scratch[b]);
                }
            }
        }
    }
}
