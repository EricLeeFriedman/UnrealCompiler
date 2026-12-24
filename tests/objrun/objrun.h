// ucc-objrun: what the loader (objrun.cpp) and the stand-in C runtime (objrun_runtime.cpp) share.
#pragma once

#include "base/core.h"

#include <cstddef>

#if defined(__linux__) && defined(__x86_64__)
#define UC_OBJRUN_SUPPORTED 1
// A function the loaded program calls, or one of its own that we call: Windows x64 calling convention.
#define UC_MS __attribute__((ms_abi))
#else
#define UC_OBJRUN_SUPPORTED 0
#endif

namespace uc {

constexpr int OBJRUN_REFUSED = 120;      // the loader could not load the objects (the reason is on stderr)
constexpr int OBJRUN_UNSUPPORTED = 121;  // the program did something the stand-in runtime cannot (an exception nothing caught)

enum RtKind : u32 {
    RT_FUNCTION = 0,  // `host` is the function, called through a stub in the image
    RT_DATA = 1,      // `size` bytes copied from `host` into the image
    RT_TLS = 2,       // the same, in the thread-local block
    RT_RAW = 3,       // a function that is jumped to with every register as it is, and is never unwound through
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

// ---- exceptions (objrun_unwind.cpp, objrun_cxx.cpp) ----

struct RuntimeFunction {  // an entry of .pdata; addresses are from the image's start
    u32 begin, end, unwind_info;
};
UC_ASSERT_PLAIN_DATA(RuntimeFunction);

struct XmmValue {
    u64 low, high;
};

// Windows' CONTEXT for x64, which filters may read: the same fields at the same places.
struct alignas(16) WinContext {
    u64 home[6];
    u32 flags, mxcsr;
    u16 segments[6];
    u32 eflags;
    u64 debug[6];
    u64 gpr[16];  // rax rcx rdx rbx rsp rbp rsi rdi r8 ... r15, at 0x78
    u64 rip;      // 0xF8
    u8 x87[160];
    XmmValue xmm[16];  // 0x1A0
    u8 rest[0x4D0 - 0x2A0];
};
UC_ASSERT_PLAIN_DATA(WinContext);
static_assert(offsetof(WinContext, gpr) == 0x78 && offsetof(WinContext, rip) == 0xF8 && offsetof(WinContext, xmm) == 0x1A0 && sizeof(WinContext) == 0x4D0);

struct ExceptionRecord {  // Windows' EXCEPTION_RECORD
    u32 code, flags;
    ExceptionRecord* nested;
    u64 address;
    u32 parameter_count, fill;
    u64 parameters[15];
};
UC_ASSERT_PLAIN_DATA(ExceptionRecord);
constexpr u32 CXX_EXCEPTION = 0xE06D7363;

// Stands for the runner's frames between a call from the program into the runtime and the runtime's
// call back into the program (objrun_unwind.cpp has why). It lives in the runtime function's frame.
struct Crossing {
    Crossing* next;
    const WinContext* previous_context;
    WinContext context;         // the program's registers further out: where a walk goes on
    u32 scope_index;            // __C_specific_handler: the scopes of that frame that are done with
    bool no_cxx_exceptions;     // a C++ exception that comes here ends the program
    void (*on_unwind)(const Crossing* c, const ExceptionRecord* by);  // run when this is unwound; may be null
    ExceptionRecord* exception; // a catch body's: what it handles
    ExceptionRecord* previous_exception;
    u64 data[4];                // on_unwind's own
};
UC_ASSERT_PLAIN_DATA(Crossing);

void crossing_link(Crossing* c);        // with its context filled in
void crossing_begin(Crossing* c);       // from a function the program has just called
void crossing_end(const Crossing* c);

[[noreturn]] void rt_throw_here(u64 object, u64 throw_info);  // from a function the program has just called
[[noreturn]] void rt_throw_bad_alloc();                         // the same
void rt_thrown_type_name(const ExceptionRecord* record, char* out, u64 out_size);

// A fault in the program, left on its stack by the signal handler, which then returns to rt_fault.
struct RtFault {
    WinContext context;
    int signal_number;
    bool integer;  // SIGFPE: an integer division
    u32 access;    // SIGSEGV: 0 read, 1 write, 8 execute
    u64 address;
};
UC_ASSERT_PLAIN_DATA(RtFault);
[[noreturn]] void rt_fault(RtFault* fault);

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
    u64 image, image_end;
    const RuntimeFunction* functions;  // the program's .pdata, sorted
    u32 function_count;
    u8* cxx_data;                      // CXX_DATA_SIZE zero bytes in the image
    void (*describe)(u64 address, char* out, u64 out_size);
    void (*fault_unhandled)(int signal_number, u64 rip, u64 address);  // reports it and ends by the signal
};
constexpr u32 CXX_DATA_SIZE = 4096;
UC_ASSERT_PLAIN_DATA(RtStart);

void rt_init();  // before the table is read: fills the values data symbols start with
const RtSymbol* rt_symbols(u32* count);
[[noreturn]] void rt_run(const RtStart& start);

const RtSymbol* rt_unwind_symbols(u32* count);
const RtSymbol* rt_cxx_symbols(u32* count);
void rt_unwind_init(const RtStart& start, u64 stack_top);
void rt_cxx_init(const RtStart& start);

}  // namespace uc
