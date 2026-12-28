#include "base/os.h"
#include "test.h"

#if !defined(_WIN32)
#  include <csignal>
#  include <sys/resource.h>
#  include <sys/time.h>
#endif

using namespace uct;

TEST(os_page_size_is_power_of_two) {
    CHECK(is_pow2(os_page_size()));
    CHECK(os_page_size() >= 4096);
}

TEST(os_reserve_commit_decommit_release) {
    u64 page = os_page_size();
    u64 size = page * 64;
    OsMemStats before = os_mem_stats();

    u8* p = static_cast<u8*>(os_reserve(size));
    REQUIRE(p != nullptr);
    CHECK_EQ(reinterpret_cast<u64>(p) % page, 0);

    // Commit the middle, check it is zeroed and writable.
    u8* mid = p + page * 8;
    REQUIRE(os_commit(mid, page * 4));
    for (u64 i = 0; i < page * 4; ++i) {
        if (mid[i] != 0) {
            CHECK(mid[i] == 0);
            break;
        }
    }
    std::memset(mid, 0xAB, page * 4);
    CHECK_EQ(mid[page * 4 - 1], 0xAB);

    // Committing an already committed range is allowed and keeps contents.
    REQUIRE(os_commit(mid, page * 8));
    CHECK_EQ(mid[0], 0xAB);
    CHECK_EQ(mid[page * 4], 0);

    // Decommit then recommit reads as zero again.
    os_decommit(mid, page * 8);
    REQUIRE(os_commit(mid, page));
    CHECK_EQ(mid[0], 0);
    CHECK_EQ(mid[page - 1], 0);

    os_release(p, size);

    OsMemStats after = os_mem_stats();
    CHECK_EQ(after.reserve_calls - before.reserve_calls, 1);
    CHECK_EQ(after.commit_calls - before.commit_calls, 3);
    CHECK_EQ(after.decommit_calls - before.decommit_calls, 1);
    CHECK_EQ(after.release_calls - before.release_calls, 1);
}

TEST(os_commit_reports_failure) {
    // Committing a range that is not reserved must fail and say so; the arena turns that into
    // a null from arena_try_push instead of handing out unusable memory.
    u64 size = os_page_size() * 16;
    void* p = os_reserve(size);
    REQUIRE(p != nullptr);
    os_release(p, size);
    CHECK(!os_commit(p, size));
}

#if !defined(_WIN32) && !UC_ASAN
static void give_memory_back(int) {
    struct rlimit limit = {};
    getrlimit(RLIMIT_DATA, &limit);
    limit.rlim_cur = limit.rlim_max;
    setrlimit(RLIMIT_DATA, &limit);
}

TEST(os_commit_waiting_waits_until_there_is_memory) {
    const u64 size = os_page_size() * 16;
    void* p = os_reserve(size);
    REQUIRE(p != nullptr);
    struct rlimit limit = {};
    REQUIRE(getrlimit(RLIMIT_DATA, &limit) == 0);
    const struct rlimit before = limit;
    limit.rlim_cur = 1;  // (the kernel takes 0 for no limit)
    REQUIRE(setrlimit(RLIMIT_DATA, &limit) == 0);
    const bool at_once = os_commit_waiting(p, size);  // (no wait was allowed)
    os_wait_for_memory(100);
    const bool too_short = os_commit_waiting(p, size);
    // Another program ends meanwhile.
    void (*old)(int) = signal(SIGALRM, give_memory_back);
    struct itimerval soon = {};
    soon.it_value.tv_usec = 200000;
    os_wait_for_memory(30000);
    setitimer(ITIMER_REAL, &soon, nullptr);
    const bool waited = os_commit_waiting(p, size);
    os_wait_for_memory(0);
    signal(SIGALRM, old);
    setrlimit(RLIMIT_DATA, &before);
    CHECK(!at_once);
    CHECK(!too_short);
    CHECK(waited);
    os_release(p, size);
}
#endif

TEST(os_reserve_is_only_address_space) {
    // 1 TiB cannot be backed by memory on any test machine; reserving it must still work.
    u64 size = gigabytes(1024);
    void* p = os_reserve(size);
    REQUIRE(p != nullptr);
    os_release(p, size);
}

TEST(format_u64_matches_expected_digits) {
    char buf[24];
    CHECK_EQ(format_u64(buf, 0), 1);
    CHECK(buf[0] == '0');
    u32 n = format_u64(buf, 18446744073709551615ull);
    CHECK_EQ(n, 20);
    CHECK(std::memcmp(buf, "18446744073709551615", 20) == 0);
    n = format_u64(buf, 1234567890);
    CHECK_EQ(n, 10);
    CHECK(std::memcmp(buf, "1234567890", 10) == 0);
}

TEST(core_helpers) {
    CHECK(is_pow2(1) && is_pow2(2) && is_pow2(1ull << 63));
    CHECK(!is_pow2(0) && !is_pow2(3) && !is_pow2(6));
    CHECK_EQ(align_up(0, 8), 0);
    CHECK_EQ(align_up(1, 8), 8);
    CHECK_EQ(align_up(8, 8), 8);
    CHECK_EQ(align_up(4097, 4096), 8192);
    CHECK_EQ(next_pow2(0), 1);
    CHECK_EQ(next_pow2(1), 1);
    CHECK_EQ(next_pow2(17), 32);
    CHECK_EQ(next_pow2(1ull << 40), 1ull << 40);

    struct ATag;
    Id<ATag> none = {};
    Id<ATag> one{1};
    CHECK(!none);
    CHECK(static_cast<bool>(one));
    CHECK(one == Id<ATag>{1});
    CHECK(one != none);

    CHECK(str_eq(str_lit("abc"), str_from_cstr("abc")));
    CHECK(!str_eq(str_lit("abc"), str_lit("abd")));
    CHECK(!str_eq(str_lit("abc"), str_lit("ab")));
    CHECK(str_eq(Str{}, str_lit("")));
    CHECK_EQ(str_lit("a\0b").len, 3);
}
