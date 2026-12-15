// ucc-objrun: what the loader (objrun.cpp) and the stand-in C runtime (objrun_runtime.cpp) share.
#pragma once

#include "base/core.h"

#if defined(__linux__) && defined(__x86_64__)
#define UC_OBJRUN_SUPPORTED 1
// A function the loaded program calls, or one of its own that we call: Windows x64 calling convention.
#define UC_MS __attribute__((ms_abi))
#else
#define UC_OBJRUN_SUPPORTED 0
#endif

namespace uc {

constexpr int OBJRUN_REFUSED = 120;      // the loader could not load the objects (the reason is on stderr)
constexpr int OBJRUN_UNSUPPORTED = 121;  // the program did something the stand-in runtime cannot (a C++ throw)

enum RtKind : u32 {
    RT_FUNCTION = 0,  // `host` is the function, called through a stub in the image
    RT_DATA = 1,      // `size` bytes copied from `host` into the image
    RT_TLS = 2,       // the same, in the thread-local block
};

// One name the stand-in runtime defines. For data, `placed` (when not null) is given the
// variable's address in the image, where the program reads and writes it.
struct RtSymbol {
    const char* name;
    void* host;
    u32 kind;
    u32 size;
    void** placed;
};
UC_ASSERT_PLAIN_DATA(RtSymbol);

// What the loader hands the runtime to start the program with.
struct RtStart {
    void* entry;             // main, or the --entry function
    bool entry_is_plain;     // --entry: `int f(void)`, whose result is printed
    const u64* c_inits;      // .CRT$XI*: `int f(void)`, non-zero stops the program
    u32 c_init_count;
    const u64* cxx_inits;    // .CRT$XC*, then .CRT$XD* (the main thread's dynamic thread-locals): `void f(void)`
    u32 cxx_init_count;
    void* tls_block;         // the main thread's thread-local block
    int argc;
    char** argv;
    char** envp;
};
UC_ASSERT_PLAIN_DATA(RtStart);

void rt_init();  // before the table is read: fills the values data symbols start with
const RtSymbol* rt_symbols(u32* count);
[[noreturn]] void rt_run(const RtStart& start);

}  // namespace uc
