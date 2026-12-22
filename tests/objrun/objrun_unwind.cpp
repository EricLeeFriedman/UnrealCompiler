// ucc-objrun's stand-in for the part of Windows that unwinds the stack, and for the two exception
// handlers a compiler names in its functions: __CxxFrameHandler3 (C++) and __C_specific_handler
// (__try). It reads the program's own .pdata and .xdata, so what a backend writes there is tested.
//
// How an exception runs, as on Windows, in two passes over the stack:
//
//   1. Search (dispatch): from the frame that raised it outward, each function with a handler is
//      asked. A handler that takes the exception does not return.
//   2. Unwind (unwind_to): from the same place again, out to the frame that takes it, each handler
//      runs its clean-up (destructors, __finally). Then the program goes on in that frame.
//
// Nothing is popped while this happens: handlers, clean-up code and the bodies of `catch` all run
// deeper in the stack than the frame that raised the exception, where the exception object is. The
// stack is cut back only when the program goes on (resume).
//
// Frames of the runner. A frame of the loaded program is unwound by its .pdata, but our own functions
// have none (they are ordinary Linux code). Two things together let a walk pass over them:
//
//   - Every call from the program into the runtime goes through a stub that notes the caller's
//     registers (uc_rt_enter, g_rt_entry). A runtime function thus knows the state of the program at
//     its call, whatever the host's compiler did since. That is where a throw starts.
//   - A runtime function that calls back into the program (qsort's comparison, a `catch` body, a
//     filter) links a Crossing before it does. When a walk comes to a return address that is not in
//     the image, it takes the innermost Crossing that is further out than the stack pointer, and goes
//     on from the registers noted there, as if the frames of the runner were one that had been popped.
//
// A crossing can also run something when it is unwound (Crossing::on_unwind): the exception object a
// left `catch` was handling is destroyed, the built elements of an array are.
//
// Hardware faults: the signal handler (objrun.cpp) copies the registers to the program's stack and
// returns to rt_fault, which raises the exception Windows would. Unhandled, the program ends by the signal.
//
// Not here: vectored handlers, version 2 of the unwind information, __CxxFrameHandler4, and any thread but one.
#include "objrun.h"

#if UC_OBJRUN_SUPPORTED

#include <csignal>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <unistd.h>

#if defined(__has_feature)
#if __has_feature(address_sanitizer)
#define UC_OBJRUN_ASAN 1
#endif
#elif defined(__SANITIZE_ADDRESS__)
#define UC_OBJRUN_ASAN 1
#endif
#ifdef UC_OBJRUN_ASAN
extern "C" void __asan_handle_no_return(void);
#endif

using namespace uc;

// uc_rt_enter: what a stub in the image jumps to, with r11 the address of a pointer to the runtime's
// function. Notes the registers a Windows function keeps, and rsp, in g_rt_entry; changes nothing else.
// uc_rt_resume(context): loads every register from the context and goes on at its rip.
__asm__(R"(
    .pushsection .text
    .globl uc_rt_enter
    .type uc_rt_enter, @function
uc_rt_enter:
    mov %rbx, g_rt_entry+0(%rip)
    mov %rbp, g_rt_entry+8(%rip)
    mov %rsi, g_rt_entry+16(%rip)
    mov %rdi, g_rt_entry+24(%rip)
    mov %r12, g_rt_entry+32(%rip)
    mov %r13, g_rt_entry+40(%rip)
    mov %r14, g_rt_entry+48(%rip)
    mov %r15, g_rt_entry+56(%rip)
    mov %rsp, g_rt_entry+64(%rip)
    movups %xmm6, g_rt_entry+80(%rip)
    movups %xmm7, g_rt_entry+96(%rip)
    movups %xmm8, g_rt_entry+112(%rip)
    movups %xmm9, g_rt_entry+128(%rip)
    movups %xmm10, g_rt_entry+144(%rip)
    movups %xmm11, g_rt_entry+160(%rip)
    movups %xmm12, g_rt_entry+176(%rip)
    movups %xmm13, g_rt_entry+192(%rip)
    movups %xmm14, g_rt_entry+208(%rip)
    movups %xmm15, g_rt_entry+224(%rip)
    jmp *(%r11)
    .size uc_rt_enter, .-uc_rt_enter

    .globl uc_rt_resume
    .type uc_rt_resume, @function
uc_rt_resume:
    movups 0x1A0(%rdi), %xmm0
    movups 0x1B0(%rdi), %xmm1
    movups 0x1C0(%rdi), %xmm2
    movups 0x1D0(%rdi), %xmm3
    movups 0x1E0(%rdi), %xmm4
    movups 0x1F0(%rdi), %xmm5
    movups 0x200(%rdi), %xmm6
    movups 0x210(%rdi), %xmm7
    movups 0x220(%rdi), %xmm8
    movups 0x230(%rdi), %xmm9
    movups 0x240(%rdi), %xmm10
    movups 0x250(%rdi), %xmm11
    movups 0x260(%rdi), %xmm12
    movups 0x270(%rdi), %xmm13
    movups 0x280(%rdi), %xmm14
    movups 0x290(%rdi), %xmm15
    ldmxcsr 0x34(%rdi)
    xor %eax, %eax
    mov %ss, %eax
    push %rax
    pushq 0x98(%rdi)
    mov 0x44(%rdi), %eax
    push %rax
    xor %eax, %eax
    mov %cs, %eax
    push %rax
    pushq 0xF8(%rdi)
    mov 0x78(%rdi), %rax
    mov 0x80(%rdi), %rcx
    mov 0x88(%rdi), %rdx
    mov 0x90(%rdi), %rbx
    mov 0xA0(%rdi), %rbp
    mov 0xA8(%rdi), %rsi
    mov 0xB8(%rdi), %r8
    mov 0xC0(%rdi), %r9
    mov 0xC8(%rdi), %r10
    mov 0xD0(%rdi), %r11
    mov 0xD8(%rdi), %r12
    mov 0xE0(%rdi), %r13
    mov 0xE8(%rdi), %r14
    mov 0xF0(%rdi), %r15
    mov 0xB0(%rdi), %rdi
    iretq
    .size uc_rt_resume, .-uc_rt_resume
    .popsection
    .section .note.GNU-stack,"",@progbits
    .text
)");

// What uc_rt_enter noted at the program's last call into the runtime.
struct RtEntry {
    u64 rbx, rbp, rsi, rdi, r12, r13, r14, r15, rsp, unused;
    XmmValue xmm6_15[10];
};
UC_ASSERT_PLAIN_DATA(RtEntry);
extern "C" {
extern RtEntry g_rt_entry;
}
RtEntry g_rt_entry;
extern "C" [[noreturn]] void uc_rt_resume(const WinContext*);

namespace {

constexpr u32 RAX = 0, RSP = 4;

constexpr u32 STATUS_UNWIND = 0xC0000027, STATUS_LONGJUMP = 0x80000026;
constexpr u32 STATUS_ACCESS_VIOLATION = 0xC0000005, STATUS_IN_PAGE_ERROR = 0xC0000006, STATUS_ILLEGAL_INSTRUCTION = 0xC000001D,
              STATUS_BREAKPOINT = 0x80000003, STATUS_INTEGER_DIVIDE_BY_ZERO = 0xC0000094, STATUS_FLOAT_INVALID = 0xC0000090;
constexpr u32 EXCEPTION_NONCONTINUABLE = 1, EXCEPTION_UNWINDING = 2, EXCEPTION_TARGET_UNWIND = 0x20;
constexpr int CONTINUE_EXECUTION = 0, CONTINUE_SEARCH = 1;  // what a handler returns

constexpr u8 UNW_EHANDLER = 1, UNW_UHANDLER = 2, UNW_CHAININFO = 4;
enum UnwindOp : u32 {
    UWOP_PUSH_NONVOL = 0, UWOP_ALLOC_LARGE, UWOP_ALLOC_SMALL, UWOP_SET_FPREG, UWOP_SAVE_NONVOL, UWOP_SAVE_NONVOL_FAR,
    UWOP_SAVE_XMM128 = 8, UWOP_SAVE_XMM128_FAR, UWOP_PUSH_MACHFRAME,
};

// Windows' DISPATCHER_CONTEXT: what a language's handler is told about the frame it is asked about.
struct DispatcherContext {
    u64 control_pc;
    u64 image_base;
    const RuntimeFunction* function;
    u64 establisher_frame;
    u64 target_ip;
    const WinContext* context;  // the frame's own registers, at control_pc
    u64 language_handler;
    const u8* handler_data;
    void* history_table;
    u32 scope_index;  // __C_specific_handler: the scopes before it are done with
    u32 fill;
};
UC_ASSERT_PLAIN_DATA(DispatcherContext);

// An exception on its way. Handlers are given a pointer to `record`, its first member.
struct Raise {
    ExceptionRecord record;
    WinContext context;     // where it was raised: what a filter sees, and where "continue execution" goes
    WinContext start;       // where the walks begin: the same, or the program's call when the fault was in the runtime
    u32 start_scope;
    i32 target_state;       // C++, second pass: the state the frame that takes it is unwound to
};
UC_ASSERT_PLAIN_DATA(Raise);
static_assert(offsetof(Raise, record) == 0);

struct Walk {
    WinContext context;
    const Crossing* crossing;
    u32 scope_index;
};
UC_ASSERT_PLAIN_DATA(Walk);

enum StepKind : u32 { STEP_END = 0, STEP_FRAME, STEP_CROSSING };

// One step of a walk: a frame of the program, or the frames of the runner that a crossing stands for.
struct Step {
    StepKind kind;
    const Crossing* crossing;  // STEP_CROSSING
    const RuntimeFunction* function;  // the function's first entry; null: a leaf, which has none
    u64 establisher;
    u64 handler;               // 0: none
    u8 handler_flags;
    const u8* handler_data;
    u32 scope_index;
    WinContext context;        // the frame's own registers (Walk::context is the caller's by now)
};
UC_ASSERT_PLAIN_DATA(Step);

Crossing* g_crossings;  // the innermost first
u64 g_image, g_image_end;
const RuntimeFunction* g_functions;
u32 g_function_count;
u64 g_stack_top;
void (*g_describe)(u64 address, char* out, u64 out_size);
void (*g_fault_unhandled)(int signal_number, u64 rip, u64 address);
UC_MS void (*g_terminate_handler)();

// The exception the innermost running `catch` handles, and how many C++ exceptions are thrown and not yet caught.
ExceptionRecord* g_current_exception;
const WinContext* g_current_context;
int g_uncaught;

template <class T>
const T* at_rva(u32 rva) { return reinterpret_cast<const T*>(g_image + rva); }

u64 read_stack(u64 address) {
    u64 v = 0;
    memcpy(&v, reinterpret_cast<const void*>(address), 8);
    return v;
}

[[noreturn]] void give_up(const char* what, u64 rip) {
    char where[600] = {};
    if (rip) g_describe(rip, where, sizeof(where));
    fflush(stdout);
    fprintf(stderr, "ucc-objrun: %s%s%s\n", what, rip ? " " : "", where);
    fflush(stderr);
    _exit(OBJRUN_UNSUPPORTED);
}

// ---- one frame ------------------------------------------------------------------------------------

const RuntimeFunction* function_at(u64 rip) {
    u32 rva = static_cast<u32>(rip - g_image);
    u32 low = 0, high = g_function_count;
    while (low < high) {
        u32 middle = (low + high) / 2;
        if (g_functions[middle].begin <= rva) low = middle + 1; else high = middle;
    }
    if (low == 0 || rva >= g_functions[low - 1].end) return nullptr;
    return &g_functions[low - 1];
}

// Is `address` a place in the stack where a frame of the program can be, outside `inner`?
bool on_stack(u64 address, u64 inner) { return address >= inner && address < g_stack_top && address % 8 == 0; }

u64 frame_word(const WinContext* c, u64 address, u64 rip) {
    if (!on_stack(address, c->gpr[RSP] & ~u64{7})) give_up("the unwind information leads outside the stack in", rip);
    return read_stack(address);
}

// Undoes what the prologue of the function at c->rip did, as its unwind codes say, and its return address.
void unwind_frame(WinContext* c, const RuntimeFunction* function, Step* step) {
    const u64 rip = c->rip;
    u32 into_function = static_cast<u32>(rip - g_image) - function->begin;
    step->function = function;
    step->establisher = c->gpr[RSP];
    bool machine_frame = false;
    for (u32 chain = 0;; chain++) {
        const u8* info = at_rva<u8>(function->unwind_info);
        u8 version = info[0] & 7, flags = info[0] >> 3, prologue = info[1], count = info[2], frame_register = info[3] & 15;
        u64 frame_offset = u64{info[3]} >> 4 << 4;
        if (version != 1) give_up("unwind information of a version we do not read in", rip);
        // (In the prologue only the codes whose instructions have run count. A chained entry's have.)
        u32 done = chain || into_function >= prologue ? 255 : into_function;
        const u8* codes = info + 4;
        auto slot16 = [&](u32 i) { return u32{codes[i * 2]} | u32{codes[i * 2 + 1]} << 8; };
        if (frame_register) {
            bool set = done == 255;
            for (u32 i = 0; i < count && !set;) {
                u32 op = codes[i * 2 + 1] & 15, detail = codes[i * 2 + 1] >> 4;
                if (op == UWOP_SET_FPREG && codes[i * 2] <= done) set = true;
                i += op == UWOP_ALLOC_LARGE ? (detail ? 3 : 2) : op == UWOP_SAVE_NONVOL || op == UWOP_SAVE_XMM128 ? 2
                     : op == UWOP_SAVE_NONVOL_FAR || op == UWOP_SAVE_XMM128_FAR ? 3 : 1;
            }
            if (set && chain == 0) step->establisher = c->gpr[frame_register] - frame_offset;
        }
        u64 base = step->establisher;
        for (u32 i = 0; i < count;) {
            u32 offset = codes[i * 2], op = codes[i * 2 + 1] & 15, detail = codes[i * 2 + 1] >> 4;
            bool ran = offset <= done;
            switch (op) {
                case UWOP_PUSH_NONVOL:
                    if (ran) {
                        c->gpr[detail] = frame_word(c, c->gpr[RSP], rip);
                        c->gpr[RSP] += 8;
                    }
                    i += 1;
                    break;
                case UWOP_ALLOC_LARGE:
                    if (ran) c->gpr[RSP] += detail ? slot16(i + 1) | slot16(i + 2) << 16 : slot16(i + 1) * 8;
                    i += detail ? 3 : 2;
                    break;
                case UWOP_ALLOC_SMALL:
                    if (ran) c->gpr[RSP] += detail * 8 + 8;
                    i += 1;
                    break;
                case UWOP_SET_FPREG:
                    if (ran) c->gpr[RSP] = c->gpr[frame_register] - frame_offset;
                    i += 1;
                    break;
                case UWOP_SAVE_NONVOL:
                case UWOP_SAVE_NONVOL_FAR: {
                    bool far = op == UWOP_SAVE_NONVOL_FAR;
                    u64 at = far ? slot16(i + 1) | slot16(i + 2) << 16 : slot16(i + 1) * 8;
                    if (ran) c->gpr[detail] = frame_word(c, base + at, rip);
                    i += far ? 3 : 2;
                    break;
                }
                case UWOP_SAVE_XMM128:
                case UWOP_SAVE_XMM128_FAR: {
                    bool far = op == UWOP_SAVE_XMM128_FAR;
                    u64 at = far ? slot16(i + 1) | slot16(i + 2) << 16 : slot16(i + 1) * 16;
                    if (ran) {
                        c->xmm[detail].low = frame_word(c, base + at, rip);
                        c->xmm[detail].high = frame_word(c, base + at + 8, rip);
                    }
                    i += far ? 3 : 2;
                    break;
                }
                case UWOP_PUSH_MACHFRAME:
                    if (ran) {
                        u64 at = c->gpr[RSP] + (detail ? 8 : 0);
                        c->rip = frame_word(c, at, rip);
                        c->gpr[RSP] = frame_word(c, at + 24, rip);
                        machine_frame = true;
                    }
                    i += 1;
                    break;
                default:
                    give_up("an unwind code we do not know in", rip);
            }
        }
        const u8* after = codes + ((u32{count} + 1) & ~1u) * 2;
        if (!(flags & UNW_CHAININFO)) {
            step->function = function;
            if (flags & (UNW_EHANDLER | UNW_UHANDLER)) {
                u32 rva = 0;
                memcpy(&rva, after, 4);
                // (A handler is not asked about an exception its function's prologue raised.)
                if (done == 255) step->handler = g_image + rva;
                step->handler_flags = flags;
                step->handler_data = after + 4;
            }
            break;
        }
        if (chain > 32) give_up("unwind information chained in a circle in", rip);
        function = reinterpret_cast<const RuntimeFunction*>(after);
    }
    if (!machine_frame) {
        c->rip = frame_word(c, c->gpr[RSP], rip);
        c->gpr[RSP] += 8;
    }
}

bool in_image(u64 address) { return address >= g_image && address < g_image_end; }

// The registers of the program where it last called the runtime.
void context_from_entry(WinContext* c) {
    *c = WinContext{};
    c->flags = 0x10000B;  // (all of them)
    c->eflags = 0x202;
    __asm__("stmxcsr %0" : "=m"(c->mxcsr));
    c->gpr[3] = g_rt_entry.rbx;
    c->gpr[5] = g_rt_entry.rbp;
    c->gpr[6] = g_rt_entry.rsi;
    c->gpr[7] = g_rt_entry.rdi;
    c->gpr[12] = g_rt_entry.r12;
    c->gpr[13] = g_rt_entry.r13;
    c->gpr[14] = g_rt_entry.r14;
    c->gpr[15] = g_rt_entry.r15;
    memcpy(&c->xmm[6], g_rt_entry.xmm6_15, sizeof(g_rt_entry.xmm6_15));
    // (rsp is as it is after the call returns, and rip is where it returns to.)
    c->rip = read_stack(g_rt_entry.rsp);
    c->gpr[RSP] = g_rt_entry.rsp + 8;
}

void walk_begin(Walk* w, const WinContext* start, u32 scope_index) {
    w->context = *start;
    w->crossing = g_crossings;
    w->scope_index = scope_index;
}

// The next frame outward. After it, w->context is the caller's.
void walk_next(Walk* w, Step* step) {
    step->kind = STEP_END;
    step->crossing = nullptr;
    step->function = nullptr;
    step->handler = 0;
    step->handler_flags = 0;
    step->handler_data = nullptr;
    step->scope_index = w->scope_index;
    step->context = w->context;
    u64 rsp = w->context.gpr[RSP];
    if (!on_stack(rsp, 0)) return;
    while (w->crossing && w->crossing->context.gpr[RSP] <= rsp) w->crossing = w->crossing->next;
    if (!in_image(w->context.rip)) {
        if (!w->crossing) return;
        step->kind = STEP_CROSSING;
        step->crossing = w->crossing;
        w->context = w->crossing->context;
        w->scope_index = w->crossing->scope_index;
        w->crossing = w->crossing->next;
        return;
    }
    step->kind = STEP_FRAME;
    w->scope_index = 0;
    const RuntimeFunction* function = function_at(w->context.rip);
    if (function) {
        unwind_frame(&w->context, function, step);
    } else {
        step->establisher = rsp;
        w->context.rip = read_stack(rsp);
        w->context.gpr[RSP] = rsp + 8;
    }
}

// Goes on in the program with these registers. Everything deeper in the stack is gone.
[[noreturn]] void resume(const WinContext* c) {
    while (g_crossings && g_crossings->context.gpr[RSP] <= c->gpr[RSP]) g_crossings = g_crossings->next;
#ifdef UC_OBJRUN_ASAN
    __asan_handle_no_return();
#endif
    uc_rt_resume(c);
}

using MsHandler = UC_MS int (*)(ExceptionRecord*, u64 frame, WinContext*, DispatcherContext*);

int call_handler(Raise* raise, const Step* step, u64 target_ip) {
    DispatcherContext dc = {};
    dc.control_pc = step->context.rip;
    dc.image_base = g_image;
    dc.function = step->function;
    dc.establisher_frame = step->establisher;
    dc.target_ip = target_ip;
    dc.context = &step->context;
    dc.language_handler = step->handler;
    dc.handler_data = step->handler_data;
    dc.scope_index = step->scope_index;
    return reinterpret_cast<MsHandler>(step->handler)(&raise->record, step->establisher, &raise->context, &dc);
}

// Calls a funclet (or a filter): a piece of a function that finds the function's variables by `frame`.
u64 call_funclet(u64 funclet, u64 first, u64 frame) { return reinterpret_cast<UC_MS u64 (*)(u64, u64)>(funclet)(first, frame); }

[[noreturn]] void terminate_now() {
    if (g_terminate_handler) {
        UC_MS void (*handler)() = g_terminate_handler;
        g_terminate_handler = nullptr;
        handler();
    }
    fflush(nullptr);
    fprintf(stderr, "ucc-objrun: std::terminate was called\n");
    fflush(stderr);
    abort();
}

// Is it a C++ exception (_CxxThrowException's parameters: a magic number, the object, its ThrowInfo, the image)?
bool is_cxx(const ExceptionRecord* r) { return r->code == CXX_EXCEPTION && r->parameter_count >= 3 && r->parameters[0] >= 0x19930520 && r->parameters[0] <= 0x19930522; }

[[noreturn]] void unhandled(const Raise* raise) {
    if (is_cxx(&raise->record)) {
        if (g_terminate_handler) terminate_now();
        char name[300] = {};
        rt_thrown_type_name(&raise->record, name, sizeof(name));
        fflush(stdout);
        fprintf(stderr, "ucc-objrun: an uncaught C++ exception ended the program: %s\n", name);
    } else {
        char where[600] = {};
        g_describe(raise->record.address, where, sizeof(where));
        fflush(stdout);
        fprintf(stderr, "ucc-objrun: an uncaught structured exception 0x%08X ended the program, raised in %s\n", raise->record.code, where);
    }
    fflush(stderr);
    _exit(OBJRUN_UNSUPPORTED);
}

// ---- the two passes ---------------------------------------------------------------------------------

// The first pass. Returns only when no frame takes the exception.
void dispatch(Raise* raise) {
    Walk walk = {};
    walk_begin(&walk, &raise->start, raise->start_scope);
    Step step = {};
    for (;;) {
        walk_next(&walk, &step);
        if (step.kind == STEP_END) return;
        if (step.kind == STEP_CROSSING) {
            if (step.crossing->no_cxx_exceptions && is_cxx(&raise->record)) terminate_now();
            continue;
        }
        if (!step.handler || !(step.handler_flags & UNW_EHANDLER)) continue;
        int answer = call_handler(raise, &step, 0);
        if (answer == CONTINUE_SEARCH) continue;
        if (answer != CONTINUE_EXECUTION) give_up("an exception handler gave an answer we do not know in", step.context.rip);
        if (raise->record.flags & EXCEPTION_NONCONTINUABLE) give_up("an exception that cannot be continued was, by a filter in", step.context.rip);
        resume(&raise->context);
    }
}

// The second pass: out to the frame whose establisher is `target_frame` or, when that is 0, whose stack
// pointer is `target_rsp`. *out gets that frame's registers.
void unwind_to(Raise* raise, u64 target_frame, u64 target_rsp, u64 target_ip, WinContext* out) {
    Walk walk = {};
    walk_begin(&walk, &raise->start, raise->start_scope);
    Step step = {};
    raise->record.flags |= EXCEPTION_UNWINDING;
    for (;;) {
        walk_next(&walk, &step);
        if (step.kind == STEP_END) give_up("unwinding went past the frame it was meant for", 0);
        g_crossings = const_cast<Crossing*>(walk.crossing);
        if (step.kind == STEP_CROSSING) {
            if (step.crossing->on_unwind) step.crossing->on_unwind(step.crossing, &raise->record);
            continue;
        }
        bool target = target_frame ? step.establisher == target_frame && step.handler : step.context.gpr[RSP] == target_rsp;
        if (step.handler && (step.handler_flags & UNW_UHANDLER)) {
            if (target) raise->record.flags |= EXCEPTION_TARGET_UNWIND;
            call_handler(raise, &step, target_ip);
            raise->record.flags &= ~EXCEPTION_TARGET_UNWIND;
        }
        if (!target) continue;
        raise->record.flags &= ~EXCEPTION_UNWINDING;
        *out = step.context;
        return;
    }
}

[[noreturn]] void raise_exception(Raise* raise) {
    dispatch(raise);
    unhandled(raise);
}

// ---- __C_specific_handler ----------------------------------------------------------------------------

struct Scope {
    u32 begin, end;  // the guarded code
    u32 handler;     // a filter (1: always take it) or, when `target` is 0, a __finally
    u32 target;      // the __except block
};
UC_ASSERT_PLAIN_DATA(Scope);

struct ExceptionPointers {
    ExceptionRecord* record;
    WinContext* context;
};
UC_ASSERT_PLAIN_DATA(ExceptionPointers);

// A return address is looked up as it is, as Windows does. LLVM 20 ends a range one byte after the call and
// may begin the next at the same address (`__try { __try { f(); } __finally { g(); } } __finally { h(); }` at
// -O2): then h runs twice. A backend avoids it with an instruction between the two.
UC_MS int rt_c_specific_handler(ExceptionRecord* record, u64 frame, WinContext* context, DispatcherContext* dc) {
    Raise* raise = reinterpret_cast<Raise*>(record);
    u32 count = 0;
    memcpy(&count, dc->handler_data, 4);
    const Scope* scopes = reinterpret_cast<const Scope*>(dc->handler_data + 4);
    u32 pc = static_cast<u32>(dc->control_pc - dc->image_base), target = static_cast<u32>(dc->target_ip - dc->image_base);
    if (!(record->flags & EXCEPTION_UNWINDING)) {
        for (u32 i = dc->scope_index; i < count; i++) {
            const Scope& s = scopes[i];
            if (pc < s.begin || pc >= s.end || !s.target) continue;
            int answer = 1;
            if (s.handler != 1) {
                ExceptionPointers pointers = {record, context};
                Crossing crossing = {};
                crossing.context = raise->start;
                crossing.scope_index = raise->start_scope;
                crossing_link(&crossing);
                answer = static_cast<int>(call_funclet(dc->image_base + s.handler, reinterpret_cast<u64>(&pointers), frame));
                crossing_end(&crossing);
            }
            if (answer < 0) return CONTINUE_EXECUTION;
            if (answer == 0) continue;
            WinContext out = {};
            u64 code = record->code;
            if (is_cxx(record)) g_uncaught--;
            unwind_to(raise, frame, 0, dc->image_base + s.target, &out);
            out.rip = dc->image_base + s.target;
            out.gpr[RAX] = code;
            resume(&out);
        }
        return CONTINUE_SEARCH;
    }
    for (u32 i = dc->scope_index; i < count; i++) {
        const Scope& s = scopes[i];
        if (pc < s.begin || pc >= s.end) continue;
        if (record->flags & EXCEPTION_TARGET_UNWIND) {
            // (What is still inside this scope, or is its own __except block, does not leave the scopes around it.)
            if ((target >= s.begin && target < s.end) || (s.target && s.target == target)) break;
        }
        if (s.target) continue;
        // An exception the __finally raises goes on from this frame, with this scope and those inside it done.
        Crossing crossing = {};
        crossing.context = *dc->context;
        crossing.scope_index = i + 1;
        crossing_link(&crossing);
        call_funclet(dc->image_base + s.handler, 1, frame);
        crossing_end(&crossing);
    }
    return CONTINUE_SEARCH;
}

// Leaves a __try for a place in the function around it: its __finally blocks run.
[[noreturn]] UC_MS void rt_local_unwind(u64 frame, u64 target_ip) {
    Raise raise = {};
    raise.record.code = STATUS_UNWIND;
    context_from_entry(&raise.context);
    raise.start = raise.context;
    raise.record.address = raise.context.rip;
    WinContext out = {};
    unwind_to(&raise, frame, 0, target_ip, &out);
    out.rip = target_ip;
    resume(&out);
}

UC_MS void rt_raise_exception(u32 code, u32 flags, u32 count, const u64* parameters) {
    Raise raise = {};
    raise.record.code = code & ~0x10000000u;
    raise.record.flags = flags & EXCEPTION_NONCONTINUABLE;
    if (parameters) {
        raise.record.parameter_count = min_of(count, 15u);
        memcpy(raise.record.parameters, parameters, raise.record.parameter_count * 8);
    }
    context_from_entry(&raise.context);
    raise.start = raise.context;
    raise.record.address = raise.context.rip;
    raise_exception(&raise);
}

// ---- __CxxFrameHandler3 --------------------------------------------------------------------------------
//
// A function's code is divided into states: a number that says which objects are alive and which try
// blocks are open. The tables give the state of each address, what to run to leave each state and which
// state that leads to, and for each try block its range of states and that of its catch bodies.

struct FuncInfo {
    u32 magic;  // (its low 29 bits)
    i32 state_count;
    u32 unwind_map;
    u32 try_count;
    u32 try_map;
    u32 ip_count;
    u32 ip_map;
    i32 unwind_help;  // where in the frame the state it has been unwound to is kept (-2: none yet)
    u32 exception_specification;
    u32 flags;
};
UC_ASSERT_PLAIN_DATA(FuncInfo);
constexpr u32 FI_SYNCHRONOUS = 1, FI_NOEXCEPT = 4;

struct UnwindEntry {
    i32 to_state;
    u32 action;
};
struct TryBlock {
    i32 try_low, try_high, catch_high;
    u32 handler_count;
    u32 handlers;
};
struct Handler {
    u32 adjectives;
    u32 type;
    i32 object;    // where in the frame what is caught goes (0: nowhere)
    u32 funclet;
    i32 parent;    // where in the funclet's frame it keeps the function's own
};
struct IpState {
    u32 ip;
    i32 state;
};
constexpr u32 HT_CONST = 1, HT_VOLATILE = 2, HT_UNALIGNED = 4, HT_REFERENCE = 8, HT_ONLY_CXX = 0x40, HT_BAD_ALLOC = 0x80;

struct ThrowInfo {
    u32 attributes;
    u32 destroy;
    u32 forward_compatible;
    u32 catchable_types;
};
struct CatchableType {
    u32 properties;
    u32 type;
    i32 member_displacement, vbtable_displacement, vbase_displacement;
    u32 size;
    u32 copy;
};
constexpr u32 CT_SIMPLE = 1, CT_BY_REFERENCE_ONLY = 2, CT_BAD_ALLOC = 16;

constexpr i32 NO_STATE = -2;

// What is known of the frame a handler is asked about.
struct CxxFrame {
    const FuncInfo* info;
    u64 frame;             // the function's own frame, also when the frame asked about is a catch body's
    const TryBlock* body;  // not null: this is a catch body of that try block
    bool cleanup;          // this is a destructor's call, set apart (a funclet): it has no states of its own
    i32 state;             // of the address it is at
};
UC_ASSERT_PLAIN_DATA(CxxFrame);

i32* unwind_help(const CxxFrame* f) { return reinterpret_cast<i32*>(f->frame + static_cast<u64>(static_cast<i64>(f->info->unwind_help))); }

void cxx_frame(CxxFrame* f, const DispatcherContext* dc, u64 frame) {
    u32 info_rva = 0;
    memcpy(&info_rva, dc->handler_data, 4);
    const FuncInfo* info = at_rva<FuncInfo>(info_rva);
    f->info = info;
    f->frame = frame;
    f->state = -1;
    u32 pc = static_cast<u32>(dc->control_pc - dc->image_base);
    const IpState* ips = at_rva<IpState>(info->ip_map);
    for (u32 i = 0; i < info->ip_count && ips[i].ip <= pc; i++) f->state = ips[i].state;
    const TryBlock* tries = at_rva<TryBlock>(info->try_map);
    for (u32 t = 0; t < info->try_count; t++) {
        const Handler* handlers = at_rva<Handler>(tries[t].handlers);
        for (u32 h = 0; h < tries[t].handler_count; h++) {
            if (handlers[h].funclet != dc->function->begin) continue;
            f->body = &tries[t];
            f->frame = read_stack(frame + static_cast<u64>(static_cast<i64>(handlers[h].parent)));
            return;
        }
    }
    const UnwindEntry* unwinds = at_rva<UnwindEntry>(info->unwind_map);
    for (i32 s = 0; s < info->state_count; s++) f->cleanup |= unwinds[s].action == dc->function->begin;
}

// Runs what leaving each state from the frame's present one down to `target` asks for.
void unwind_states(CxxFrame* f, const DispatcherContext* dc, i32 target) {
    i32* help = unwind_help(f);
    i32 state = f->state;
    if (f->body) {
        // (The slot is the whole function's. It speaks of this catch body when its state is one of the body's.)
        if (*help > f->body->try_high && *help <= f->body->catch_high) state = *help;
        target = max_of(target, f->body->try_high);
    } else if (*help != NO_STATE) {
        state = *help;
    }
    const UnwindEntry* unwinds = at_rva<UnwindEntry>(f->info->unwind_map);
    while (state > target && state != -1) {
        if (state >= f->info->state_count || state < -1) give_up("a C++ state outside the function's table in", dc->control_pc);
        const UnwindEntry& u = unwinds[state];
        state = u.to_state;
        *help = state;
        if (!u.action) continue;
        // (An exception that leaves a destructor called here ends the program.)
        Crossing crossing = {};
        crossing.context = *dc->context;
        crossing.no_cxx_exceptions = true;
        crossing_link(&crossing);
        call_funclet(dc->image_base + u.action, dc->image_base + u.action, f->frame);
        crossing_end(&crossing);
    }
    *help = state;
}

u64 adjust_pointer(u64 p, const CatchableType* c) {
    u64 r = p + static_cast<u64>(static_cast<i64>(c->member_displacement));
    if (c->vbtable_displacement >= 0) {
        u64 at = p + static_cast<u64>(static_cast<i64>(c->vbtable_displacement));
        i32 displacement = 0;
        memcpy(&displacement, reinterpret_cast<const void*>(read_stack(at) + static_cast<u64>(static_cast<i64>(c->vbase_displacement))), 4);
        r += static_cast<u64>(static_cast<i64>(c->vbtable_displacement) + displacement);
    }
    return r;
}

const char* type_name(u32 type) { return at_rva<char>(type) + 16; }  // (after a TypeDescriptor's two pointers)

bool catches(const Handler* h, const CatchableType* c, const ThrowInfo* thrown) {
    if (!h->type || !*type_name(h->type)) return true;
    if ((h->adjectives & HT_BAD_ALLOC) && (c->properties & CT_BAD_ALLOC)) return true;
    if (h->type != c->type && strcmp(type_name(h->type), type_name(c->type)) != 0) return false;
    if ((c->properties & CT_BY_REFERENCE_ONLY) && !(h->adjectives & HT_REFERENCE)) return false;
    u32 qualifiers = HT_CONST | HT_VOLATILE | HT_UNALIGNED;
    return (thrown->attributes & qualifiers & ~h->adjectives) == 0;
}

// Destroys the object of an exception that is over, unless a `catch` that still runs handles the same one.
void destroy_exception(const ExceptionRecord* record) {
    if (!is_cxx(record) || !record->parameters[1] || !record->parameters[2]) return;
    for (const Crossing* c = g_crossings; c; c = c->next) {
        if (c->exception && c->exception->parameters[1] == record->parameters[1]) return;
    }
    const ThrowInfo* thrown = reinterpret_cast<const ThrowInfo*>(record->parameters[2]);
    if (thrown->destroy) call_funclet(record->parameters[3] + thrown->destroy, record->parameters[1], 0);
}

// A catch body is left by another exception, or by the same one thrown on.
void catch_body_left(const Crossing* c, const ExceptionRecord* by) {
    ExceptionRecord* handled = c->exception;
    g_current_exception = c->previous_exception;
    g_current_context = c->previous_context;
    if (is_cxx(by) && by->parameters[1] == handled->parameters[1]) return;
    Crossing crossing = {};
    crossing.context = c->context;
    crossing.no_cxx_exceptions = true;
    crossing_link(&crossing);
    destroy_exception(handled);
    crossing_end(&crossing);
}

// `h` takes the exception: gives it its parameter, unwinds to it, runs it, and goes on after it.
[[noreturn]] void run_catch(Raise* raise, u64 frame, const CxxFrame* f, const DispatcherContext* dc, const TryBlock* block, const Handler* h, const CatchableType* c) {
    ExceptionRecord* record = &raise->record;
    if (c && h->object && h->type && *type_name(h->type)) {
        u64 object = record->parameters[1];
        u8* to = reinterpret_cast<u8*>(f->frame + static_cast<u64>(static_cast<i64>(h->object)));
        if (h->adjectives & HT_REFERENCE) {
            u64 p = adjust_pointer(object, c);
            memcpy(to, &p, 8);
        } else if (c->properties & CT_SIMPLE) {
            memcpy(to, reinterpret_cast<const void*>(object), c->size);
            u64 p = 0;
            if (c->size == 8) memcpy(&p, to, 8);
            if (p && (c->member_displacement || c->vbtable_displacement >= 0)) {
                p = adjust_pointer(p, c);
                memcpy(to, &p, 8);
            }
        } else if (!c->copy) {
            memcpy(to, reinterpret_cast<const void*>(adjust_pointer(object, c)), c->size);
        } else {
            Crossing crossing = {};
            crossing.context = *dc->context;
            crossing.no_cxx_exceptions = true;
            crossing_link(&crossing);
            // (The 1 is for a class with virtual bases, whose copy constructor is told to build them too. Others do not look.)
            reinterpret_cast<UC_MS void (*)(u64, u64, int)>(dc->image_base + c->copy)(reinterpret_cast<u64>(to), adjust_pointer(object, c), 1);
            crossing_end(&crossing);
        }
    }
    raise->target_state = block->try_low;
    WinContext out = {};
    unwind_to(raise, frame, 0, 0, &out);
    if (is_cxx(record)) g_uncaught--;

    Crossing crossing = {};
    crossing.context = out;
    crossing.on_unwind = catch_body_left;
    crossing.exception = record;
    crossing.previous_exception = g_current_exception;
    crossing.previous_context = g_current_context;
    crossing_link(&crossing);
    g_current_exception = record;
    g_current_context = &raise->context;
    u64 funclet = dc->image_base + h->funclet;
    u64 after = call_funclet(funclet, funclet, f->frame);
    crossing_end(&crossing);
    g_current_exception = crossing.previous_exception;
    g_current_context = crossing.previous_context;
    if (!in_image(after)) give_up("a catch body returned no address to go on at:", funclet);

    crossing = {};
    crossing.context = out;
    crossing.no_cxx_exceptions = true;
    crossing_link(&crossing);
    destroy_exception(record);
    crossing_end(&crossing);
    *unwind_help(f) = NO_STATE;
    out.rip = after;
    resume(&out);
}

UC_MS int rt_cxx_frame_handler(ExceptionRecord* record, u64 frame, WinContext*, DispatcherContext* dc) {
    Raise* raise = reinterpret_cast<Raise*>(record);
    CxxFrame f = {};
    cxx_frame(&f, dc, frame);
    u32 magic = f.info->magic & 0x1FFFFFFF;
    if (magic < 0x19930520 || magic > 0x19930522) give_up("a table for C++ exceptions we do not read in", dc->control_pc);
    u32 flags = magic >= 0x19930522 ? f.info->flags : 0;
    // A function compiled for C++ exceptions only (/EHs) is passed over by all others.
    if (record->code != CXX_EXCEPTION && record->code != STATUS_LONGJUMP && (flags & FI_SYNCHRONOUS)) return CONTINUE_SEARCH;
    if (f.cleanup || !f.info->state_count) return CONTINUE_SEARCH;
    if (record->flags & EXCEPTION_UNWINDING) {
        i32 target = -1;
        bool jump = record->code == STATUS_LONGJUMP;
        if (record->flags & EXCEPTION_TARGET_UNWIND) {
            target = raise->target_state;
            if (jump) {
                DispatcherContext there = *dc;
                there.control_pc = dc->target_ip;
                CxxFrame g = {};
                cxx_frame(&g, &there, frame);
                target = g.state;
            }
        }
        unwind_states(&f, dc, target);
        if (jump && (record->flags & EXCEPTION_TARGET_UNWIND)) *unwind_help(&f) = NO_STATE;
        return CONTINUE_SEARCH;
    }
    // The state, or the one a catch body further in noted for the whole function: the try block this
    // address is in is not open while that body runs.
    i32 state = f.state;
    i32* help = unwind_help(&f);
    if (state > *help) *help = state; else state = *help;
    const TryBlock* tries = at_rva<TryBlock>(f.info->try_map);
    const ThrowInfo* thrown = is_cxx(record) ? reinterpret_cast<const ThrowInfo*>(record->parameters[2]) : nullptr;
    for (u32 t = 0; t < f.info->try_count; t++) {
        const TryBlock* block = &tries[t];
        if (state < block->try_low || state > block->try_high) continue;
        // (From a catch body, only the try blocks inside it. Those around it belong to the function's frame.)
        if (f.body && !(block->try_low > f.body->try_high && block->catch_high <= f.body->catch_high)) continue;
        const Handler* handlers = at_rva<Handler>(block->handlers);
        for (u32 h = 0; h < block->handler_count; h++) {
            if (!thrown) {
                if (!handlers[h].type && !(handlers[h].adjectives & HT_ONLY_CXX)) run_catch(raise, frame, &f, dc, block, &handlers[h], nullptr);
                continue;
            }
            const u32* types = at_rva<u32>(thrown->catchable_types);
            for (u32 i = 0; i < types[0]; i++) {
                const CatchableType* c = at_rva<CatchableType>(types[i + 1]);
                if (catches(&handlers[h], c, thrown)) run_catch(raise, frame, &f, dc, block, &handlers[h], c);
            }
        }
    }
    if (flags & FI_NOEXCEPT) terminate_now();
    return CONTINUE_SEARCH;
}

UC_MS int rt_gs_handler(ExceptionRecord*, u64, WinContext*, DispatcherContext*) { return CONTINUE_SEARCH; }
[[noreturn]] UC_MS void rt_frame_handler_4() { give_up("__CxxFrameHandler4 is not one of the handlers here", 0); }

// Throws from the program's last call into the runtime. With no object and no ThrowInfo it is `throw;`: the
// exception the innermost catch body handles goes on, the same object.
[[noreturn]] void throw_from_call(u64 object, u64 throw_info) {
    Raise raise = {};
    context_from_entry(&raise.context);
    raise.start = raise.context;
    raise.record.code = CXX_EXCEPTION;
    raise.record.address = raise.context.rip;
    raise.record.parameter_count = 4;
    raise.record.parameters[0] = 0x19930520;
    raise.record.parameters[1] = object;
    raise.record.parameters[2] = throw_info;
    raise.record.parameters[3] = g_image;
    if (!throw_info) {
        if (!g_current_exception) terminate_now();
        raise.record = *g_current_exception;
    }
    raise.record.flags = EXCEPTION_NONCONTINUABLE;
    if (is_cxx(&raise.record)) g_uncaught++;
    raise_exception(&raise);
}
[[noreturn]] UC_MS void rt_throw(u64 object, u64 throw_info) { throw_from_call(object, throw_info); }

[[noreturn]] UC_MS void rt_std_terminate() { terminate_now(); }
using MsTerminate = UC_MS void (*)();
UC_MS MsTerminate rt_set_terminate(MsTerminate handler) {
    MsTerminate old = g_terminate_handler;
    g_terminate_handler = handler;
    return old;
}
UC_MS MsTerminate rt_get_terminate() { return g_terminate_handler; }
UC_MS int rt_uncaught_exceptions() { return g_uncaught; }
UC_MS bool rt_uncaught_exception() { return g_uncaught != 0; }
UC_MS void* rt_current_exception() { return &g_current_exception; }
UC_MS void* rt_current_exception_context() { return &g_current_context; }
UC_MS void* rt_processing_throw() { return &g_uncaught; }

// ---- longjmp ---------------------------------------------------------------------------------------------

// longjmp leaves its frames as an exception does (that is what it is on Windows): destructors and
// __finally blocks between it and the setjmp run. The frame it goes to is the one whose stack pointer the
// buffer holds. If the walk does not find that frame, it only jumps. (The buffer: see uc_rt_setjmp.)
[[noreturn]] UC_MS void rt_longjmp(const u64* buffer, int value) {
    Raise raise = {};
    raise.record.code = STATUS_LONGJUMP;
    context_from_entry(&raise.context);
    raise.start = raise.context;
    raise.record.address = raise.context.rip;
    u64 rsp = buffer[8], rip = buffer[9];
    Walk walk = {};
    Step step = {};
    bool found = false;
    walk_begin(&walk, &raise.start, 0);
    do {
        walk_next(&walk, &step);
        found = step.kind == STEP_FRAME && step.context.gpr[RSP] == rsp;
    } while (step.kind != STEP_END && !found && step.context.gpr[RSP] <= rsp);
    WinContext out = raise.context;
    if (found) unwind_to(&raise, 0, rsp, rip, &out);
    out.gpr[3] = buffer[0];
    out.gpr[5] = buffer[1];
    out.gpr[6] = buffer[2];
    out.gpr[7] = buffer[3];
    memcpy(&out.gpr[12], &buffer[4], 32);
    out.gpr[RSP] = rsp;
    out.rip = rip;
    memcpy(&out.mxcsr, &buffer[10], 4);
    u16 x87 = 0;
    memcpy(&x87, reinterpret_cast<const u8*>(buffer) + 84, 2);
    __asm__("fldcw %0" : : "m"(x87));
    memcpy(&out.xmm[6], &buffer[12], 160);
    out.gpr[RAX] = value ? static_cast<u32>(value) : 1;
    resume(&out);
}

#define UC_F(name, function) {name, reinterpret_cast<void*>(function), RT_FUNCTION, 0, nullptr}
const RtSymbol g_symbols[] = {
    UC_F("_CxxThrowException", rt_throw), UC_F("__CxxFrameHandler3", rt_cxx_frame_handler), UC_F("__CxxFrameHandler4", rt_frame_handler_4),
    UC_F("__C_specific_handler", rt_c_specific_handler), UC_F("__GSHandlerCheck", rt_gs_handler), UC_F("_local_unwind", rt_local_unwind),
    UC_F("RaiseException", rt_raise_exception), UC_F("longjmp", rt_longjmp),
    UC_F("__std_terminate", rt_std_terminate), UC_F("terminate", rt_std_terminate), UC_F("?terminate@@YAXXZ", rt_std_terminate),
    UC_F("set_terminate", rt_set_terminate), UC_F("?set_terminate@@YAP6AXXZP6AXXZ@Z", rt_set_terminate),
    UC_F("_get_terminate", rt_get_terminate), UC_F("__uncaught_exceptions", rt_uncaught_exceptions), UC_F("__uncaught_exception", rt_uncaught_exception),
    UC_F("?uncaught_exception@std@@YA_NXZ", rt_uncaught_exception), UC_F("?uncaught_exceptions@std@@YAHXZ", rt_uncaught_exceptions),
    UC_F("__current_exception", rt_current_exception), UC_F("__current_exception_context", rt_current_exception_context),
    UC_F("__processing_throw", rt_processing_throw),
};

}  // namespace

namespace uc {

void crossing_link(Crossing* c) {
    c->next = g_crossings;
    g_crossings = c;
}

void crossing_begin(Crossing* c) {
    context_from_entry(&c->context);
    crossing_link(c);
}

void crossing_end(const Crossing* c) { g_crossings = c->next; }

void rt_throw_here(u64 object, u64 throw_info) { throw_from_call(object, throw_info); }

const RtSymbol* rt_unwind_symbols(u32* count) {
    *count = sizeof(g_symbols) / sizeof(g_symbols[0]);
    return g_symbols;
}

void rt_unwind_init(const RtStart& start, u64 stack_top) {
    g_image = start.image;
    g_image_end = start.image_end;
    g_functions = start.functions;
    g_function_count = start.function_count;
    g_describe = start.describe;
    g_fault_unhandled = start.fault_unhandled;
    g_stack_top = stack_top;
}

void rt_fault(RtFault* fault) {
    Raise raise = {};
    ExceptionRecord* record = &raise.record;
    raise.context = fault->context;
    record->address = fault->context.rip;
    switch (fault->signal_number) {
        case SIGFPE:
            record->code = fault->integer ? STATUS_INTEGER_DIVIDE_BY_ZERO : STATUS_FLOAT_INVALID;
            break;
        case SIGILL:
            record->code = STATUS_ILLEGAL_INSTRUCTION;
            break;
        case SIGTRAP:
            // (Windows has both at the int3, Linux after it.)
            record->code = STATUS_BREAKPOINT;
            record->address--;
            raise.context.rip--;
            record->parameter_count = 1;
            break;
        default:
            record->code = fault->signal_number == SIGBUS ? STATUS_IN_PAGE_ERROR : STATUS_ACCESS_VIOLATION;
            record->parameter_count = 2;
            record->parameters[0] = fault->access;
            record->parameters[1] = fault->address;
            break;
    }
    raise.start = raise.context;
    if (!in_image(raise.context.rip)) {
        u64 rsp = raise.context.gpr[RSP];
        if (in_image(read_stack(rsp))) {
            // A call to an address with no code: only the return address has been pushed.
            raise.start.rip = read_stack(rsp);
            raise.start.gpr[RSP] = rsp + 8;
        } else {
            // In the runtime, on behalf of the program: from its call. (If the last call noted is one that
            // has since returned, the walk starts here, and passes the runtime's frames by a crossing.)
            const Crossing* c = g_crossings;
            while (c && c->context.gpr[RSP] <= rsp) c = c->next;
            if (g_rt_entry.rsp > rsp && (!c || g_rt_entry.rsp < c->context.gpr[RSP])) context_from_entry(&raise.start);
        }
    }
    dispatch(&raise);
    g_fault_unhandled(fault->signal_number, fault->context.rip, fault->address);
    unhandled(&raise);
}

}  // namespace uc

#endif
