// Integer constant expressions: array bounds, enumerator values, bit-field widths, template
// arguments.
//
// Evaluates the syntax tree the parser built, with the usual arithmetic conversions of the
// integer types of x64 Windows (int and long are 32 bits). Names are read in an instance
// (Env): a template parameter stands for its argument, and a member of a class template is
// looked up in the specialization that is named. What it cannot evaluate (a call of a
// constexpr function, a parameter that has no argument) fails with the reason.
#if defined(_MSC_VER) && !defined(__clang__)
#include <intrin.h>
#endif
#include "sema/sema_internal.h"
#include "lex/lexer.h"

#include <bit>
#include <cstdlib>
#include <cstring>
#include <cstdio>

namespace uc {

namespace {

// The parameters and local variables of a constexpr function being called, with their values.
struct Frame {
    u32* decls;
    Value* values;
    u32 count;
    u32 cap;
    Frame* caller;  // of the call this one was made in; null for the outermost
    u32 depth;      // how many are around it
    u32 captures;   // of a lambda's call: how many of its entries, the first, are what it captured
    u32 args;       // of a lambda's call: how many arguments it has
    u32* own;       // for each entry, its declaration again if it is a variable that holds its own value, not a reference
    u32 living;     // how many of Cells::living there were when its body began
    Value making;   // of a constructor's or a destructor's call: the object, which is of no class derived from its own yet or any more
    Value** returned_place;  // Eval::returned_place as it was for this call: where its return statements put what they name
};

// An entry of a frame that is no value but the place of one, for what refers to a number or a pointer
// (a reference, a lambda's "[&n]"). `object` is 0 and `bits` an entry of a call in progress
// (place_in_frame), or `object` is a slot among the cells.
enum : u8 { kWidthPlace = 2 };

// Among Eval::arg_places: the argument names an object whose class has a copy or a move constructor of its
// own, `bits` its category. A parameter that takes it by value is made by that constructor.
// `object`, where it is not 0: the block of a copy of the object as it was when the argument was
// evaluated, which a later one may have changed. That is what a parameter that takes it by value gets.
enum : u8 { kWidthNamedObject = 4 };

// Among Eval::arg_places: the argument is the lvalue of a number or a pointer that a later argument
// may change, and where it is is not known: not for a parameter that refers to it.
enum : u8 { kWidthUnknownPlace = 6 };

// How a marker among what a closure holds says that its variable was captured (above its bits' first 32).
enum : u64 { kCapturedByCopy = 1 };
enum : u8 { kMarkerThis = 3 };

// What *Eval::returned_place holds before a call whose value will do where the place is not known.
static Value g_place_if_known;  // (only its address is used)
constexpr Value* kPlaceIfKnown = &g_place_if_known;

static Value place_in_frame(const Frame* frame, u32 index) {
    Value v = {};
    v.bits = (u64{frame->depth} << 48) | (u64{index} << 32) | frame->decls[index];
    v.width = kWidthPlace;
    return v;
}

// The cells one evaluation has, for all the calls it makes: 16K, 384 KB of scratch, not zeroed.
// (UE 5.9's UE_LOGFMT checks its format string in consteval functions whose objects,
// FArgFields, hold over 2,000 cells; its checks in the engine's modules need under 8K.)
// And what a program's longest string takes, twice: LLVM's option parsers have one of 61,000 characters, which a constant is made from.
// (Up to 256K characters: 12 MB.)
constexpr u32 kEvalCells = 1 << 14;
constexpr u32 kMostSteps = 1000000;  // (Cells::steps)
constexpr u32 kMostText = 1 << 18;
static u32 text_cells(const Sema* s) { return 2 * (s->p->longest_text < kMostText ? s->p->longest_text : kMostText); }
static u32 eval_cells(const Sema* s) { return kEvalCells + text_cells(s); }

// The elements of the local arrays of the calls in progress. An array is a cell that holds its
// length, then its elements; a pointer into it is Value::object, the first element's index, and
// Value::bits, which element.
struct Attempt;

// An object made in this evaluation whose destructor does something: where it is (Value::object and Value::bits), and what is
// to become of it.
enum : u32 {
    kLivingTemporary,  // until its full-expression ends, or something is initialized with it, which it then is
    kLivingNamed,      // a variable, or what a reference keeps: until its scope ends
    kLivingResult,     // what a call that is ending gives
    kLivingGone,
};
struct Living {
    u32 object;
    u32 bits;
    QualType type;
    u32 state;
};
UC_ASSERT_PLAIN_DATA(Living);
constexpr u32 kMostLiving = 256;

struct Cells {
    Value* data;
    u32 count;
    u32 end;    // how many there is room for
    u32 cap;    // that, less what the boxes at the end take (boxed)
    u32 steps;  // statements run in loops, to stop one that does not end
    bool pointers;     // a pointer to a local variable or to an object made here was asked for
    bool missed;       // an object ended whose destructor does something, and that was not run
    bool spoiled;      // something is written that the evaluation would not have written (attempt_again): its value is not known
    Attempt* attempt;  // the innermost in progress
    u32 allocated;     // how many objects "new" made that "delete" has not ended
    bool for_image;    // for the bytes of an object in the function being generated, whose static variables have addresses (own_static)
    bool out_of_union; // a member was named that its union did not have: what pointers and references read is looked at (in_use)
    bool misused;      // "new" or "delete" was used as no constant evaluation may (misuses_heap)
    Living* living;    // room for kMostLiving, in the order they were begun
    u32 living_count;
};

// An evaluation whose expression may have to be evaluated another way after it. What it wrote meanwhile stays written, and
// evaluated again it would write once more ("T t({f(n), g(n)});", its list taken as an array first, then as the parameter's class).
struct Attempt {
    Attempt* outer;
    u32 cells;   // how many were in use when it began
    u32 frames;  // and how many calls were in progress
    u32 living;  // Cells::living_count when it began
    bool wrote;  // something that was there before it
    bool made;   // an object whose destructor does something
};

// How a block's first cell says that what is after it is still being made (block_of).
enum : u8 { kHeadUnfinished = 5 };

// Whether cell `at` is in use: one of a call's blocks, or a box.
static bool cell_in_use(const Cells* cells, u32 at) { return at < cells->count || (at >= cells->cap && at < cells->end); }

// Room for `room` cells in the zero-filled `cells`.
static void cells_make(Cells* cells, Arena* arena, u32 room) {
    cells->data = push_array<Value>(arena, room);
    cells->end = room;
    cells->cap = room;
    cells->living = push_array<Living>(arena, kMostLiving);
}

// What a member that is looked for is wanted for: of a union only the one it has may be read.
enum MemberUse : u8 {
    kUseRead = 0,
    kUseNamed = 1,     // its address or a reference to it, which any member has
    kUseAssigned = 2,  // to be assigned to: the union has that member from here on
};

struct Eval {
    Sema* s;
    Env env;
    Why why;       // the first reason an evaluation failed
    Frame* frame;  // inside a call: its parameters and locals
    u32 calls;     // calls in progress
    Cells* cells;  // inside a call: where local arrays are
    Value this_value;  // inside a constructor: the object it makes; else `object` is 0
    Value** returned_place;  // for a call whose result is assigned to, "r[i] = v" by a class's
                             // operator[]: where its return statement puts the place it names
                             // (or null, if that is not known and it held kPlaceIfKnown)
    bool in_default_argument;  // a parameter's default argument
    u32 call_site;             // in one, or in a default member initializer: the token where the call or the object is that takes it, which is where
                               // "__builtin_LINE()" is (of one within another, the outermost's), or kNoSite where that is not known; else 0
    u32 braces;                // the list in braces an aggregate is being made from, or 0
    u32 call_node;             // the call eval_call is about to make, for eval_call_in (which is given a copy)
    bool without_suffix;       // of the string evaluated its characters are wanted, whatever suffix it has
    u8 member_use;             // what the expression being evaluated is wanted for (MemberUse)
    u32 seek;                  // a switch jumping to its label inside the body: that Case or Default node, until it is reached
    // Something was evaluated that no constant expression may do ([expr.const]): a variable that
    // is not constant read, a function that is not constexpr called, a division by zero, a
    // signed overflow. A failure without it is only one this has no answer to.
    u8 never;
    u8 followed;  // how many constants' initializers never_constant_node has followed to here
    const Value* arg_places;  // for a call: a frame's entry for the place each argument has, or nothing (Value{})
    u32 named_at;              // for local_object, which takes it: the token that names the object, or 0
    u32 made_at;               // for construct, which takes it: where the object is made (as call_site, for the constructor's defaults), or 0
    const Value* made_from_places;  // the same for the constructor `construct` is about to run
    QualType closure;           // inside a lambda's call: the lambda's type
    QualType closure_function;  // ... and of a generic one, the type its function has in this call
    bool by_name;               // the call about to be made names the function's class, "B::f()": that one, though it is virtual
    // The member place_of or eval_member was last asked for: how wide, if it is a bit-field (else 0), and of what type.
    u32 member_bits;
    QualType member_type;
    u32 addressed;  // the node whose address is taken: "&a[3]" of an int[3] is a place, and "a[3]" is not
};

// The bits of a pointer into a variable whose contents are not known, at a place that is not known either: a virtual base of it.
constexpr u64 kLostPlace = u64{1} << 40;
static bool opaque_variable_block(const Sema* s, u32 object);
static void note_read(Eval* e, u32 node);

constexpr u32 kNoSite = ~0u;  // Eval::call_site

// Eval::call_site, or where the generator makes an object whose member's default initializer this evaluates (Sema::default_site).
static u32 site_of(const Eval* e) {
    const DefaultSite& at = e->s->default_site;
    return e->call_site == 0 && at.member != 0 && e->env.of == at.member ? at.tok : e->call_site;
}

// Goes on to the default initializer of member `field` (of instance `inst` of its class), which an object made at token `site` takes.
static void enter_default_member(Eval* e, u32 inst, u32 field, u32 site) {
    e->call_site = site_of(e);
    if (e->call_site == 0) e->call_site = site != 0 ? site : kNoSite;
    e->env = Env{inst, field};
    e->frame = nullptr;
}

// A parameter declared inside a function's body, not one of the function's own: a
// requires-expression's, or a lambda's ("[]<uint32... I>(const T (&V)[N], ...)"), whose scope no
// function declaration opened.
static bool foreign_param(const Parser* p, u32 param) {
    const Scope& scope = p->scopes.data[p->decls.data[param].scope];
    return scope.reserved == kScopeOfRequires || scope.owner == 0;
}

// What entry `v` of a frame holds: itself, or what is in the place it says. Null if that is gone.
static Value* referred(Eval* e, Value* v) {
    while (v != nullptr && v->width == kWidthPlace) {
        if (v->object != 0) return e->cells != nullptr && cell_in_use(e->cells, v->object) ? e->cells->data + v->object : nullptr;
        const u32 depth = static_cast<u32>(v->bits >> 48);
        const u32 index = static_cast<u32>(v->bits >> 32) & 0xFFFFu;
        Frame* frame = e->frame;
        while (frame != nullptr && frame->depth > depth) frame = frame->caller;
        if (frame == nullptr || frame->depth != depth || index >= frame->count || frame->decls[index] != static_cast<u32>(v->bits)) return nullptr;
        v = &frame->values[index];
    }
    return v;
}

static void frame_enter(Frame* frame, Frame* caller) {
    frame->caller = caller;
    frame->depth = caller != nullptr ? caller->depth + 1 : 0;
}

// `place` (place_of's) as a frame's entry says it. False for one that is not held by this
// evaluation (a constant's), or that is gone.
static bool place_entry(Eval* e, const Value* place, Value* out) {
    if (e->cells != nullptr && place >= e->cells->data && place < e->cells->data + e->cells->end && cell_in_use(e->cells, static_cast<u32>(place - e->cells->data))) {
        *out = {};
        out->width = kWidthPlace;
        out->object = static_cast<u32>(place - e->cells->data);
        return true;
    }
    for (const Frame* frame = e->frame; frame != nullptr; frame = frame->caller) {
        if (place < frame->values || place >= frame->values + frame->count) continue;
        *out = place_in_frame(frame, static_cast<u32>(place - frame->values));
        return true;
    }
    return false;
}

bool fail(Eval* e, Why why) {
    if (e->why == Why::None) e->why = why;
    return false;
}

// ---- pointers to local numbers ---------------------------------------------------------------
//
// A number or a pointer that is a local variable is in its frame, where no pointer can point. Once
// its address is asked for it moves into a box: a block of one slot at the end of the cells, which
// the frame's entry then refers to, as a reference's does. The boxes are not among the calls'
// blocks, which end with the call or the expression that made them: a box lasts as long as its
// variable. Its first cell says in `object` which variable that is.

// What "new" makes is there too, a block of as many slots as it takes, until "delete": its first cell says kHeapLive, and then
// kHeapGone. The room is had again once nothing newer is before it.
enum : u32 { kStandIn = 0xFFFFFFFD, kHeapLive = 0xFFFFFFFE, kHeapGone = 0xFFFFFFFF };

// And a stand-in, for a number or a pointer that is, or is part of, a variable of static storage, so that a reference can be bound to
// it: a block of two slots, what it holds (kWidthUnknown where that is no constant) and its address. It is never written.
static bool is_stand_in(const Cells* cells, u32 block) { return block > cells->cap && block < cells->end && cells->data[block - 1].object == kStandIn; }

static bool is_heap(const Cells* cells, const Value& v) {
    return v.object != 0 && !(v.object & kValuePersist) && v.object - 1 >= cells->cap && cells->data[v.object - 1].object == kHeapLive;
}

// The first cell of the box, or of the block "new" made, that cell `at` is one of.
static u32 end_head_of(const Cells* cells, u32 at) {
    u32 head = cells->cap;
    while (head + 1 + static_cast<u32>(cells->data[head].bits) <= at) head += 1 + static_cast<u32>(cells->data[head].bits);
    return head;
}

static u32 box_owner(u32 depth, u32 index) { return depth << 8 | index; }

// The frame that holds the variable of the box whose first cell is `head`, or null if the variable is gone.
static const Frame* box_frame(const Eval* e, u32 head) {
    const u32 owner = e->cells->data[head].object;
    const Frame* frame = e->frame;
    while (frame != nullptr && frame->depth > owner >> 8) frame = frame->caller;
    if (frame == nullptr || frame->depth != owner >> 8 || (owner & 0xFF) >= frame->count) return nullptr;
    const Value& entry = frame->values[owner & 0xFF];
    return entry.width == kWidthPlace && entry.object == head + 1 ? frame : nullptr;
}

// Whether what `v` points into lasts longer than e's frame, a box of a variable of another call or what "new" made.
static bool points_to_outer_box(const Eval* e, const Value& v) {
    if (v.object == 0 || (v.object & kValuePersist) || v.object - 1 < e->cells->cap) return false;
    if (is_heap(e->cells, v)) return true;
    const Frame* frame = box_frame(e, v.object - 1);
    return frame != nullptr && frame != e->frame;
}

static void spoil(Cells* cells) {
    cells->spoiled = true;
    cells->steps = kMostSteps;  // (and no loop goes on)
}

// An object ended whose destructor was not run. Through a pointer that could change what is read after it, so an evaluation
// has either of the two. False if this one has both.
static bool note_missed(Cells* cells) {
    cells->missed = true;
    if (cells->pointers) spoil(cells);
    return !cells->pointers;
}

static void attempt_begin(const Eval* e, Attempt* a) {
    if (e->cells == nullptr) return;  // (nothing that it could write)
    a->outer = e->cells->attempt;
    a->cells = e->cells->count;
    a->living = e->cells->living_count;
    a->frames = e->frame != nullptr ? e->frame->depth + 1 : 0;
    e->cells->attempt = a;
}
static void attempt_end(const Eval* e, Attempt* a) {
    if (e->cells == nullptr) return;
    e->cells->attempt = a->outer;
    a->made = a->made || e->cells->living_count > a->living;
}

// What `a` evaluated is evaluated another way now, or left out.
static void attempt_again(const Eval* e, const Attempt& a) {
    if (a.made) note_missed(e->cells);
    if (a.wrote) spoil(e->cells);
}

// `place`, which is no part of an object being made, is about to be written.
static void note_write(const Eval* e, const Value* place) {
    Cells* cells = e->cells;
    if (cells == nullptr) return;
    if (place >= cells->data + cells->cap && place < cells->data + cells->end && is_stand_in(cells, end_head_of(cells, static_cast<u32>(place - cells->data)) + 1)) spoil(cells);
    if (cells->attempt == nullptr) return;
    u32 at = ~0u;
    u32 frames = 0;  // (one more than the depth of the frame it is in)
    if (place >= cells->data && place < cells->data + cells->end) {
        at = static_cast<u32>(place - cells->data);
        if (at >= cells->cap) {
            const u32 owner = cells->data[end_head_of(cells, at)].object;
            frames = owner < kStandIn ? (owner >> 8) + 1 : 0;  // (a box: its variable's)
            at = ~0u;
        }
    } else {
        for (const Frame* frame = e->frame; frame != nullptr && frames == 0; frame = frame->caller) {
            if (place >= frame->values && place < frame->values + frame->count) frames = frame->depth + 1;
        }
    }
    for (Attempt* a = cells->attempt; a != nullptr; a = a->outer) a->wrote = a->wrote || (at != ~0u ? at < a->cells : frames <= a->frames);
}

// The room of boxes and blocks at the end of the cells that are gone, had again.
static void end_reclaim(Eval* e) {
    Cells* cells = e->cells;
    while (cells->cap < cells->end) {
        const Value& head = cells->data[cells->cap];
        if (head.object == kHeapLive || head.object == kStandIn || (head.object != kHeapGone && box_frame(e, cells->cap) != nullptr)) return;
        cells->cap += 1 + static_cast<u32>(head.bits);
    }
}

// The variable at `place`, an entry of a call in progress, moved into a box: the cell it is in now. 0 if
// the entry is no variable's own value, or there is no room.
static u32 boxed(Eval* e, const Value* place) {
    Cells* cells = e->cells;
    Frame* frame = e->frame;
    while (frame != nullptr && (place < frame->values || place >= frame->values + frame->count)) frame = frame->caller;
    if (frame == nullptr || frame->depth > 0xFFFFu) return 0;
    const u32 index = static_cast<u32>(place - frame->values);
    if (index > 0xFF || frame->own[index] != frame->decls[index]) return 0;
    end_reclaim(e);
    if (cells->count + 2 > cells->cap) return 0;
    cells->cap -= 2;
    Value head = {};
    head.bits = 1;
    head.width = 64;
    head.is_unsigned = true;
    head.object = box_owner(frame->depth, index);
    const u32 at = cells->cap + 1;
    cells->data[at - 1] = head;
    cells->data[at] = *place;
    Value entry = {};
    entry.width = kWidthPlace;
    entry.object = at;
    frame->values[index] = entry;
    return at;
}

static bool note_pointer(Eval* e) {
    e->cells->pointers = true;
    if (e->cells->missed) spoil(e->cells);
    return !e->cells->missed;
}

// `object`, of type `type`, is being made: its destructor is to run.
static bool note_object(Eval* e, QualType type, u32 object) {
    Cells* cells = e->cells;
    if (cells->missed && !cells->pointers) return true;  // (no destructor matters any more)
    if (ends_trivially(e->s, type)) return true;
    if (cells->living_count == kMostLiving || canonical_type(e->s, type).kind == TypeKind::Closure) return note_missed(cells);
    Living entry = {};
    entry.object = object;
    entry.type = type;
    cells->living[cells->living_count++] = entry;
    return true;
}

// The entry among Cells::living, from `from` on, of the object at `at`, or null.
static Living* living_at(Cells* cells, const Value& at, u32 from) {
    for (u32 i = cells->living_count; i-- > from;) {
        Living& entry = cells->living[i];
        if (entry.object == at.object && entry.bits == at.bits && entry.state != kLivingGone) return &entry;
    }
    return nullptr;
}

// Object `from`, a temporary, is now the one at `to`, which is one of its own or a part of another. (One made before the call
// in progress is no temporary of it.)
static bool living_moved(Eval* e, const Value& from, const Value& to) {
    Cells* cells = e->cells;
    if (cells->living_count == 0) return false;
    Living* entry = living_at(cells, from, e->frame != nullptr ? e->frame->living : 0);
    if (entry == nullptr || entry->state != kLivingTemporary) return false;
    entry->state = kLivingGone;
    if (is_heap(cells, to)) return true;
    for (u32 i = cells->living_count; i-- > 0;) {
        const Living& around = cells->living[i];
        if (around.state != kLivingGone && around.object == to.object && around.bits <= to.bits) return true;
    }
    note_missed(cells);  // (part of something that is not known to end)
    return true;
}

// Object `v` is held by something whose end is not followed, a closure.
static void living_lost(Eval* e, const Value& v) {
    Living* entry = e->cells != nullptr ? living_at(e->cells, v, 0) : nullptr;
    if (entry == nullptr) return;
    entry->state = kLivingGone;
    note_missed(e->cells);
}

// The cells from `count` on are given up.
static void cells_cut(Cells* cells, u32 count) {
    cells->count = count;
    while (cells->living_count != 0) {
        const Living& last = cells->living[cells->living_count - 1];
        if (last.state != kLivingGone && last.object - 1 < count) return;
        if (last.state != kLivingGone) note_missed(cells);
        --cells->living_count;
    }
}

static bool end_objects(Eval* e, u32 from, bool temporaries, u32 depth);
static bool living_named(Eval* e, const Value& v, QualType type);
static bool living_bound(Eval* e, u32 init, const Value& v, u32 from);

// The block that cell `at` is a slot of, as Value::object says it; 0 if that is not known.
static u32 block_of(const Cells* cells, u32 at) {
    if (at >= cells->cap) return end_head_of(cells, at) + 1;
    for (u32 head = 0; head < cells->count;) {
        const Value& first = cells->data[head];
        if (first.width != 64 || first.bits > cells->count) return 0;
        const u32 end = head + 1 + static_cast<u32>(first.bits);
        if (at < end) return at > head ? head + 1 : 0;
        head = end;
    }
    return 0;
}

bool is_constexpr_function(const Sema* s, u32 fn);
static bool runtime_alone(Sema* s, u32 node, Env env);
// A failure that is an answer: the expression is certainly not a constant one.
static bool not_constant(Eval* e, u8 kind = kNeverConstant) {
    if (e->why == Why::None && e->never != kNeverConstant) e->never = kind;
    return fail(e, Why::Constant);
}

// A call whose body, run by `inner`, gave no value: what it ran that no constant expression does says so of the call too.
static bool call_failed(Eval* e, const Eval& inner) {
    if (inner.why != Why::None && inner.why != Why::Constant) return fail(e, inner.why);
    if (inner.never != 0 && e->why == Why::None && e->never != kNeverConstant) e->never = inner.never;
    return fail(e, Why::Call);
}

// Whether the call at `node` is of a function declared and given no body anywhere, so certainly one no constant expression
// calls. Not what clang may know as a builtin: of a system header, of C's linkage, or of a reserved name.
static bool runtime_alone(Sema* s, u32 node, Env env) {
    const Parser* p = s->p;
    u32 fn = 0;
    u32 inst = 0;
    if (p->lang_c || !operator_function(s, node, env, &fn, &inst, nullptr) || inst != 0 || fn == 0) return false;
    const Decl& f = p->decls.data[fn];
    if (f.kind != DeclKind::Function || f.init != 0 || f.name == 0 || f.name >= kNameSpecial || (f.flags & (kDeclTemplated | kDeclSpecialization | kDeclLambda | kDeclFriend)) ||
        (f.reserved & kDeclCLinkage) || decl_is_dependent(s, fn) || is_constexpr_function(s, fn)) return false;
    const u32 defined = definition_of(s, fn, 0);
    if (defined != 0 && defined != fn) return false;
    u32 near = 0;
    const Str name = ident_text(s, f.name);
    return name.len != 0 && name.data[0] != '_' && !pp_in_system_header(p->pp, p->toks.data[f.tok].loc, &near);
}

// Whether variable `decl` is declared constexpr or constinit, here or before: "constexpr float pi = 3.14; extern const float pi;".
static bool declared_constant(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const u32 scope = p->decls.data[decl].scope;
    for (u32 one = decl, steps = 0; one != 0 && steps < 64; one = p->decls.data[one].prev_named, ++steps) {
        const DeclSyntax* ox = p->decls.data[one].scope == scope ? syntax_or_null(s, one) : nullptr;
        for (u32 t = ox != nullptr ? ox->spec_first : 0; ox != nullptr && t < ox->spec_end; ++t) {
            if (kw_at(s, t) == Kw::constexpr_ || kw_at(s, t) == Kw::constinit_) return true;
        }
    }
    return false;
}

// Whether `decl` is a variable that is neither const nor constexpr nor a reference: no constant
// expression reads it. A variable of a namespace or a static member; and, where nothing is being
// called (`outside`), a local or a parameter of the function the expression is written in.
// (`depth`: how many constants' initializers have been followed to here, "const int n = g(); const int m = n;".)
static bool never_readable(Sema* s, u32 decl, u32 inst, bool outside, u32 depth) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (p->lang_c || (d.kind != DeclKind::Var && d.kind != DeclKind::Param) || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclPack))) return false;
    ScopeKind home = p->scopes.data[d.scope].kind;
    bool local = d.kind == DeclKind::Param || (d.flags & kDeclLocal) || (home != ScopeKind::Namespace && home != ScopeKind::Class);
    if (local && !outside) return false;
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr) return false;
    if (declared_constant(s, decl)) return false;
    QualType type = decl_type(s, decl, inst);
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    const u32 quals = qt_quals(canonical(s, type));
    // A constant is read where its initializer is one: not a volatile, nor a floating or a pointer one that is not constexpr.
    if ((quals & kQualConst) && !(quals & kQualVolatile) && !(c.kind == TypeKind::Builtin && !builtin_is_integer(c.builtin))) {
        if (c.kind != TypeKind::Enum && c.kind != TypeKind::Builtin) return false;
        if (d.kind != DeclKind::Var) return false;
        if (d.init != 0) return depth < 4 && never_constant_node(s, d.init, Env{inst, decl}, depth + 1) == kNeverConstant;
        // ("extern const int m;" given no value anywhere.)
        bool is_extern = false;
        for (u32 t = sx->spec_first; t < sx->spec_end; ++t) is_extern = is_extern || kw_at(s, t) == Kw::extern_;
        if (!is_extern || home != ScopeKind::Namespace) return false;
        for (u32 other = 1; other < p->decls.count; ++other) {
            const Decl& o = p->decls.data[other];
            if (o.kind == DeclKind::Var && o.name == d.name && o.scope == d.scope && o.init != 0) return false;
        }
        return true;
    }
    return c.kind == TypeKind::Pointer || c.kind == TypeKind::Enum || (c.kind == TypeKind::Builtin && c.builtin != Builtin::Void);
}

// Whether the signed result of "a op b", of `width` bits, is not the true one.
static bool overflows(Tok op, i64 a, i64 b, u8 width) {
    if (width < 32 || width > 64) return false;
    const i64 most = width == 64 ? static_cast<i64>(~u64{0} >> 1) : (i64{1} << (width - 1)) - 1;
    const i64 least = -most - 1;
    switch (op) {
        case Tok::Plus: return b > 0 ? a > most - b : a < least - b;
        case Tok::Minus: return b < 0 ? a > most + b : a < least + b;
        case Tok::Star:
            if (a == 0 || b == 0) return false;
            if (a > 0) return b > 0 ? a > most / b : b < least / a;
            return b > 0 ? a < least / b : b < most / a;
        case Tok::Slash: case Tok::Percent: return b == -1 && a == least;
        default: return false;
    }
}

// A slot given a value this stage does not hold, a function's address
// ("Funcs[i] = &Convert<A, B>;" in a constexpr constructor): the object is still made, and
// reading that slot fails. (Not null, so that it is never constant data either.)
enum : u8 { kWidthUnknown = 1 };
// The width of the head of a block in Sema::const_cells that is a variable's own storage (its
// object is the variable): a pointer into it is the variable's address. (Any other block's head
// is 64 wide.)
enum : u8 { kHeadVariable = 63 };
Value unknown_value() {
    Value v = {};
    v.bits = 1;
    v.width = kWidthUnknown;
    return v;
}

Value make_value(u64 bits, u8 width, bool is_unsigned) {
    Value v = {};
    v.width = width;
    v.is_unsigned = is_unsigned;
    v.bits = width == 64 ? bits : (bits & 0xFFFFFFFFull);
    return v;
}

Value int_value(i64 x) { return make_value(static_cast<u64>(x), 32, false); }

Value bool_value(Sema* s, bool x) {
    Value v = int_value(x ? 1 : 0);
    v.type = type_builtin(s, Builtin::Bool);
    return v;
}

// The value with the width and sign the usual arithmetic conversions give `a` and `b`.
void common(Value* a, Value* b) {
    u8 width = max_of(a->width, b->width);
    bool is_unsigned = false;
    if (a->width == b->width) {
        is_unsigned = a->is_unsigned || b->is_unsigned;
    } else {
        is_unsigned = a->width > b->width ? a->is_unsigned : b->is_unsigned;
    }
    // Widening keeps the value: sign-extend a signed 32-bit value.
    if (a->width < width) a->bits = a->is_unsigned ? a->bits : static_cast<u64>(value_signed(*a));
    if (b->width < width) b->bits = b->is_unsigned ? b->bits : static_cast<u64>(value_signed(*b));
    *a = make_value(a->bits, width, is_unsigned);
    *b = make_value(b->bits, width, is_unsigned);
}

i64 as_signed(Value v) { return value_signed(v); }

// A floating value has a floating `type` (float, double, long double, which is a double here)
// and in `bits` the double it is: a float's value, widened.
bool is_floating_type(const Sema* s, QualType t) {
    if (t == 0) return false;
    const Type& c = canonical_type(s, t);
    return c.kind == TypeKind::Builtin && (c.builtin == Builtin::Float || c.builtin == Builtin::Double || c.builtin == Builtin::LongDouble);
}

bool is_floating(const Sema* s, const Value& v) { return v.object == 0 && is_floating_type(s, v.type); }

// The evaluator's own kinds of value, which what asks it for a value does not read: a floating
// one, and a vector ("__m128"), which it holds as its elements.
bool own_kind(const Sema* s, const Value& v) {
    // (And a lambda's closure: an object, not a number, though one that captures nothing holds
    // no bits; read as a number it would be a null pointer, "void (*F)() = [] {};".)
    if (v.type == 0 || is_unresolved(s, v.type)) return is_floating(s, v);
    const TypeKind kind = canonical_type(s, v.type).kind;
    return is_floating(s, v) || kind == TypeKind::Closure || (v.object != 0 && kind == TypeKind::Vector);
}

double as_double(const Value& v) {
    double d = 0;
    std::memcpy(&d, &v.bits, sizeof(d));
    return d;
}

// What a value is as a double: a floating one's own, an integer's converted.
double number_double(const Sema* s, const Value& v) {
    if (is_floating(s, v)) return as_double(v);
    if (v.width == 64) return v.is_unsigned ? static_cast<double>(v.bits) : static_cast<double>(static_cast<i64>(v.bits));
    return v.is_unsigned ? static_cast<double>(static_cast<u32>(v.bits)) : static_cast<double>(value_signed(v));
}

// The value `d` of floating type `type`: rounded to a float's precision if it is a float.
Value floating_value(const Sema* s, double d, QualType type) {
    if (canonical_type(s, type).builtin == Builtin::Float) d = static_cast<double>(static_cast<float>(d));
    u64 bits = 0;
    std::memcpy(&bits, &d, sizeof(bits));
    Value v = make_value(bits, 64, false);
    v.type = type;
    return v;
}

// What a value is converted to floating type `type`: rounded to a float once if that is a
// float, an integer straight to it (not through a double, which could round it twice).
double number_in(const Sema* s, const Value& v, QualType type) {
    if (canonical_type(s, type).builtin != Builtin::Float) return number_double(s, v);
    if (is_floating(s, v)) return static_cast<double>(static_cast<float>(as_double(v)));
    if (v.width == 64) return v.is_unsigned ? static_cast<double>(static_cast<float>(v.bits)) : static_cast<double>(static_cast<float>(static_cast<i64>(v.bits)));
    return v.is_unsigned ? static_cast<double>(static_cast<float>(static_cast<u32>(v.bits))) : static_cast<double>(static_cast<float>(value_signed(v)));
}

// "a op b" where either is floating: in the floating type of the two that is wider, each
// operand converted to it first ("16777217 == 16777216.0f" is true).
bool floating_binary(Sema* s, Tok op, Value a, Value b, Value* out) {
    QualType type = 0;
    if (is_floating(s, a)) type = a.type;
    if (is_floating(s, b) && (type == 0 || (canonical_type(s, b.type).builtin != Builtin::Float && canonical_type(s, type).builtin != Builtin::LongDouble))) type = b.type;
    if (a.object != 0 || b.object != 0 || type == 0) return false;
    double x = number_in(s, a, type);
    double y = number_in(s, b, type);
    switch (op) {
        case Tok::Plus: *out = floating_value(s, x + y, type); return true;
        case Tok::Minus: *out = floating_value(s, x - y, type); return true;
        case Tok::Star: *out = floating_value(s, x * y, type); return true;
        case Tok::Slash:
            // (Not a constant in C++. In C, IEEE's infinity or NaN, as clang folds "0.0 / 0.0" in
            // a static's initializer: C17 F.8.4.)
            if (y == 0 && !s->p->lang_c) return false;
            *out = floating_value(s, x / y, type);
            return true;
        case Tok::EqualEqual: *out = bool_value(s, x == y); return true;
        case Tok::ExclaimEqual: *out = bool_value(s, x != y); return true;
        case Tok::Less: *out = bool_value(s, x < y); return true;
        case Tok::Greater: *out = bool_value(s, x > y); return true;
        case Tok::LessEqual: *out = bool_value(s, x <= y); return true;
        case Tok::GreaterEqual: *out = bool_value(s, x >= y); return true;
        default: return false;
    }
}

// A floating literal: "1.5", "1.f", "2e3", "0x1p-2", with its type (float for an f suffix,
// long double, which holds what a double does, for an l; else double).
static bool floating_of_text(Sema* s, Str text, Value* out);
bool eval_floating(Sema* s, u32 tok, Value* out) {
    const PpToken& token = tok_at(s, tok);
    if (token.kind != Tok::Number || (token.flags & kTokHasUdSuffix)) return false;
    Temp temp = temp_begin(&s->scratch);
    bool ok = floating_of_text(s, pp_spelling(s->p->pp, &s->scratch, token), out);
    temp_end(temp);
    return ok;
}

static bool floating_of_text(Sema* s, Str text, Value* out) {
    char digits[128] = {};
    u32 count = 0;
    bool hex = text.len > 1 && text.data[0] == '0' && (text.data[1] == 'x' || text.data[1] == 'X');
    Builtin b = Builtin::Double;
    bool ok = true;
    for (u64 i = 0; i < text.len; ++i) {
        char c = text.data[i];
        if (c == '\'') continue;
        if ((c == 'f' || c == 'F') && !hex && i + 1 == text.len) {
            b = Builtin::Float;
            continue;
        }
        if ((c == 'f' || c == 'F') && hex && i + 1 == text.len && count > 0 && digits[0] != 0) {
            // ("0x1p-2f": after the exponent, an f is the suffix.)
            bool exponent = false;
            for (u32 k = 0; k < count; ++k) exponent = exponent || digits[k] == 'p' || digits[k] == 'P';
            if (exponent) {
                b = Builtin::Float;
                continue;
            }
        }
        if ((c == 'l' || c == 'L') && i + 1 == text.len) {
            b = Builtin::LongDouble;
            continue;
        }
        if (count + 1 >= sizeof(digits)) {
            ok = false;
            break;
        }
        digits[count++] = c;
    }
    if (!ok || count == 0) return false;
    // (Only a floating literal: one with a point or an exponent.)
    bool floating = false;
    for (u32 k = 0; k < count; ++k) {
        char c = digits[k];
        floating = floating || c == '.' || (hex ? (c == 'p' || c == 'P') : (c == 'e' || c == 'E'));
    }
    if (!floating) return false;
    char* end = nullptr;
    // (A float literal is rounded once, from its digits: through a double it could be rounded twice.)
    double d = b == Builtin::Float ? static_cast<double>(std::strtof(digits, &end)) : std::strtod(digits, &end);
    if (end != digits + count) return false;
    *out = floating_value(s, d, type_builtin(s, b));
    return true;
}

// (A floating value is false at zero, -0.0 too.)
bool is_closure_value(const Sema* s, const Value& v);
bool is_record_value(const Sema* s, const Value& v);

static bool plain_base_offset(Sema* s, const RecordLayout* layout, const RecordLayout* target, u64* offset, u32 depth);

// A pointer to a data member: its `bits` are the member's offset, and all ones where it is null, whatever its class makes of
// null in memory (see null_data_member_is_zero).
bool data_member_value(const Sema* s, const Value& v) {
    if (v.object != 0 || v.type == 0 || is_unresolved(s, v.type)) return false;
    const Type& c = canonical_type(s, v.type);
    return c.kind == TypeKind::MemberPointer && canonical_type(s, c.a).kind != TypeKind::Function;
}

// The null pointer to a member that `type` is of, what a slot given no value holds.
static Value null_member_pointer(const Sema* s, QualType type) {
    const Type c = canonical_type(s, type);
    Value null = make_value(canonical_type(s, c.a).kind == TypeKind::Function ? 0 : kNullDataMember, 64, false);
    null.type = canonical(s, type) & ~kQualMask;
    return null;
}

// A null pointer constant, "nullptr" or 0.
static bool null_constant(const Sema* s, const Value& v) {
    if (v.object != 0 || v.bits != 0 || v.width == 0 || is_floating(s, v)) return false;
    if (v.type == 0) return true;
    if (is_unresolved(s, v.type)) return false;
    const Type& c = canonical_type(s, v.type);
    return c.kind == TypeKind::Builtin && (c.builtin == Builtin::NullPtr || builtin_is_integer(c.builtin));
}

// (A pointer into an array is never null, at its first element too: "if (InString)" of a
// string literal's characters, whose `bits` are the index 0.)
bool is_true(const Sema* s, Value v) {
    if (data_member_value(s, v)) return v.bits != kNullDataMember;
    if (v.object != 0 && !is_record_value(s, v)) return true;
    // (A lambda's closure: true, as the pointer to its function it converts to is.)
    if (is_closure_value(s, v)) return true;
    return is_floating(s, v) ? as_double(v) != 0 : v.bits != 0;
}

// An integer literal: its value and type (int, long long or their unsigned forms; long is
// 32 bits here, as int is).
bool eval_number(Sema* s, u32 tok, Value* out) {
    Temp temp = temp_begin(&s->scratch);
    Str text = pp_spelling(s->p->pp, &s->scratch, tok_at(s, tok));
    bool ok = true;
    u64 i = 0;
    u32 base = 10;
    if (text.len > 2 && text.data[0] == '0' && (text.data[1] == 'x' || text.data[1] == 'X')) {
        base = 16;
        i = 2;
    } else if (text.len > 2 && text.data[0] == '0' && (text.data[1] == 'b' || text.data[1] == 'B')) {
        base = 2;
        i = 2;
    } else if (text.len > 1 && text.data[0] == '0') {
        base = 8;
        i = 1;
    }
    u64 value = 0;
    for (; i < text.len; ++i) {
        char c = text.data[i];
        u32 digit = 0;
        if (c == '\'') continue;
        if (c >= '0' && c <= '9') {
            digit = static_cast<u32>(c - '0');
        } else if (base == 16 && c >= 'a' && c <= 'f') {
            digit = static_cast<u32>(c - 'a' + 10);
        } else if (base == 16 && c >= 'A' && c <= 'F') {
            digit = static_cast<u32>(c - 'A' + 10);
        } else {
            break;
        }
        if (digit >= base) {
            ok = false;
            break;
        }
        value = value * base + digit;
    }
    bool is_unsigned = false;
    u32 longs = 0;
    u32 microsoft = 0;  // "i8", "i16": the width the suffix names
    for (; ok && i < text.len; ++i) {
        char c = text.data[i];
        if (c == 'u' || c == 'U') {
            is_unsigned = true;
        } else if (c == 'l' || c == 'L') {
            ++longs;
        } else if ((c == 'i' || c == 'I') && i + 2 < text.len && text.data[i + 1] == '6' && text.data[i + 2] == '4') {
            microsoft = 64;
            i += 2;
        } else if ((c == 'i' || c == 'I') && i + 2 < text.len && text.data[i + 1] == '3' && text.data[i + 2] == '2') {
            microsoft = 32;
            i += 2;
        } else if ((c == 'i' || c == 'I') && i + 2 < text.len && text.data[i + 1] == '1' && text.data[i + 2] == '6') {
            microsoft = 16;
            i += 2;
        } else if ((c == 'i' || c == 'I') && i + 1 < text.len && text.data[i + 1] == '8') {
            microsoft = 8;
            i += 1;
        } else if (c == 'z' || c == 'Z') {
            longs = 2;
        } else {
            ok = false;  // a floating literal or a user-defined one
        }
    }
    temp_end(temp);
    if (!ok) return false;
    if (microsoft == 32 || microsoft == 64) {
        // Exactly that type, signed however large.
        if (microsoft == 32 && value > 0xFFFFFFFFull) return false;
        *out = make_value(microsoft == 32 && !is_unsigned ? static_cast<u64>(static_cast<i64>(static_cast<i32>(static_cast<u32>(value)))) : value, static_cast<u8>(microsoft), is_unsigned);
        return true;
    }
    if (microsoft != 0) {
        // A char or a short, or the unsigned type of that width: one too large for it is left.
        if (value > (microsoft == 8 ? (is_unsigned ? 0xFFull : 0x7Full) : (is_unsigned ? 0xFFFFull : 0x7FFFull))) return false;
        *out = make_value(value, 32, false);  // (as a value it is promoted: an int)
        return true;
    }
    bool wide = longs >= 2;
    if (!wide) {
        if (is_unsigned) {
            wide = value > 0xFFFFFFFFull;
        } else if (base == 10) {
            wide = value > 0x7FFFFFFFull;
        } else if (value > 0x7FFFFFFFull) {
            if (value <= 0xFFFFFFFFull) {
                is_unsigned = true;
            } else {
                wide = true;
            }
        }
    }
    // ("LL" and "i64" are signed however large, as MSVC has them.)
    if (wide && !is_unsigned && value > 0x7FFFFFFFFFFFFFFFull && (longs < 2 || s->options.strict)) is_unsigned = true;
    *out = make_value(value, wide ? 64 : 32, is_unsigned);
    if (longs == 1 && !wide) out->type = type_builtin(s, is_unsigned ? Builtin::ULong : Builtin::Long);  // (32 bits, but no int)
    return true;
}

// One character of a character literal's text at text[i], escapes read: its value, with i at its
// last byte. False where it cannot be read.
static bool char_at(Str text, u64& i, bool narrow, u64* out) {
    bool ok = true;
    u64 value = 0;
    char c = text.data[i];
    if (c != '\\') {
        value = static_cast<u8>(c);
        u32 more = value >= 0xF0 ? 3 : value >= 0xE0 ? 2 : value >= 0xC0 ? 1 : 0;
        if (!narrow && more != 0 && i + more < text.len) {
            // (A character the source spells in UTF-8, written as itself: its code point.)
            value &= 0x3F >> more;
            for (u32 k = 1; k <= more; ++k) value = (value << 6) | (static_cast<u8>(text.data[i + k]) & 0x3F);
        }
        if (narrow && value >= 0x80) value = static_cast<u64>(static_cast<i64>(static_cast<i8>(value)));
    } else {
        ++i;
        ok = i < text.len;
        c = ok ? text.data[i] : 0;
        u64 brace = i + 1;
        u32 braced = 0;
        if (brace < text.len && text.data[brace] == '{' && (c == 'x' || c == 'u' || c == 'o')) {
            ok = read_braced_escape(c, text.data, text.len, &brace, &braced);
            value = braced;
            i = ok ? brace - 1 : i;
            c = 0;
        }
        switch (c) {
            case 0: break;
            case 'n': value = '\n'; break;
            case 't': value = '\t'; break;
            case 'r': value = '\r'; break;
            case '0': case '1': case '2': case '3': case '4': case '5': case '6': case '7':
                for (u32 n = 0; n < 3 && i < text.len && text.data[i] >= '0' && text.data[i] <= '7'; ++n, ++i) value = value * 8 + (text.data[i] - '0');
                --i;
                break;
            case 'x':
                for (++i; i < text.len; ++i) {
                    char h = text.data[i];
                    u32 d = h >= '0' && h <= '9' ? h - '0' : h >= 'a' && h <= 'f' ? h - 'a' + 10 : h >= 'A' && h <= 'F' ? h - 'A' + 10 : 99;
                    if (d == 99) break;
                    value = value * 16 + d;
                }
                --i;
                break;
            case 'u': case 'U': {
                // A universal character name, TEXT('\u066B'): its code point.
                u32 digits = c == 'u' ? 4 : 8;
                for (u32 k = 0; k < digits; ++k) {
                    char h = ++i < text.len ? text.data[i] : 0;
                    u32 d = h >= '0' && h <= '9' ? h - '0' : h >= 'a' && h <= 'f' ? h - 'a' + 10 : h >= 'A' && h <= 'F' ? h - 'A' + 10 : 99;
                    if (d == 99) {
                        ok = false;
                        break;
                    }
                    value = value * 16 + d;
                }
                break;
            }
            case 'a': value = 7; break;
            case 'b': value = 8; break;
            case 'f': value = 12; break;
            case 'v': value = 11; break;
            default: value = static_cast<u8>(c); break;
        }
        if (narrow && value >= 0x80 && value < 0x100) value = static_cast<u64>(static_cast<i64>(static_cast<i8>(value)));
    }
    *out = value;
    return ok;
}

bool eval_char(Sema* s, u32 tok, Value* out) {
    const PpToken& t = tok_at(s, tok);
    Temp temp = temp_begin(&s->scratch);
    Str text = pp_spelling(s->p->pp, &s->scratch, t);
    u64 i = 0;
    while (i < text.len && text.data[i] != '\'') ++i;
    bool ok = i + 2 <= text.len;
    bool narrow = t.kind == Tok::CharConstant || t.kind == Tok::Utf8CharConstant;
    u64 value = 0;
    u32 several = 0;
    if (ok) {
        ++i;
        ok = char_at(text, i, narrow, &value);
        // (A plain one of several characters, 'EFCI': an int, each character a byte of it, the
        // first the highest, as clang and MSVC have it.)
        for (; ok && t.kind == Tok::CharConstant && several < 3 && i + 1 < text.len && text.data[i + 1] != '\''; ++several) {
            ++i;
            u64 next = 0;
            ok = char_at(text, i, narrow, &next);
            u64 high = several == 0 ? (value & 0xFF) : value;
            value = static_cast<u64>(static_cast<i64>(static_cast<i32>(static_cast<u32>((high << 8) | (next & 0xFF)))));
        }
    }
    temp_end(temp);
    if (!ok) return false;
    *out = make_value(value, 32, t.kind == Tok::Utf32CharConstant);
    Builtin b = Builtin::Char;
    switch (t.kind) {
        case Tok::WideCharConstant: b = Builtin::WChar; break;
        case Tok::Utf8CharConstant: b = Builtin::Char8; break;
        case Tok::Utf16CharConstant: b = Builtin::Char16; break;
        case Tok::Utf32CharConstant: b = Builtin::Char32; break;
        default: break;
    }
    if (several != 0) b = Builtin::Int;
    out->type = type_builtin(s, b);
    return true;
}

// Whether `v` is the address of a function: a pointer to a function, its `bits` the function's
// declaration and instance as a kArgFunction argument has them ("&Construct<S>" given to a
// constexpr constructor). Its bits are no number: it is compared, copied and written as an address,
// and nothing else.
static bool variable_address(Eval* e, u32 node, Value* out);
static bool opaque_array(Sema* s, u32 decl, u32 inst, Value* out, QualType* whole);

bool function_address_value(const Sema* s, const Value& v) {
    if (v.object != 0 || v.bits == 0 || v.type == 0 || is_unresolved(s, v.type)) return false;
    const Type& c = canonical_type(s, v.type);
    return c.kind == TypeKind::Pointer && canonical_type(s, c.a).kind == TypeKind::Function;
}

// Whether `v` is a pointer to a member function that is not null, with the function and its instance as function_address_value has them.
static bool member_function_value(const Sema* s, const Value& v) {
    if (v.object != 0 || v.bits == 0 || v.type == 0 || is_unresolved(s, v.type)) return false;
    const Type& c = canonical_type(s, v.type);
    return c.kind == TypeKind::MemberPointer && canonical_type(s, c.a).kind == TypeKind::Function;
}

// Pointer `v` to a variable whose contents are not known, whose bits count bytes (opaque_variable_block), as one of type `t`: moved to where the
// base is, or back to the derived class. What the program's type says is all that says where it points once it is a "void*".
static void convert_opaque(Sema* s, QualType t, Value* v) {
    const Type from = canonical_type(s, v->type);
    const Type to = canonical_type(s, t);
    if (from.kind != TypeKind::Pointer) return;
    const QualType from_class = canonical(s, from.a) & ~kQualMask;
    const QualType to_class = canonical(s, to.a) & ~kQualMask;
    if (from_class != to_class && canonical_type(s, from_class).kind == TypeKind::Record && canonical_type(s, to_class).kind == TypeKind::Record && v->bits < kLostPlace) {
        Why why = Why::None;
        const RecordLayout* one = sema_type_layout(s, from_class, &why);
        const RecordLayout* other = sema_type_layout(s, to_class, &why);
        u64 offset = 0;
        bool base = false;
        if (one != nullptr && other != nullptr && plain_base_offset(s, one, other, &offset, 0)) {
            v->bits += offset;
        } else if (one != nullptr && other != nullptr && plain_base_offset(s, other, one, &offset, 0) && v->bits >= offset) {
            v->bits -= offset;
        } else if (is_base_of(s, Entity{canonical_type(s, to_class).a, canonical_type(s, to_class).d}, Entity{canonical_type(s, from_class).a, canonical_type(s, from_class).d}, &base, &why, 0) && base) {
            v->bits = kLostPlace;  // (a virtual base)
        }
    }
    v->type = type_of(s, t).canonical;
}

// The value an integer of type `t` would hold: the type's width and sign, then promoted.
Value convert_to(const Sema* s, Value v, QualType t, bool* ok) {
    if (v.width == kWidthUnknown && v.object == 0) {
        *ok = false;
        return v;
    }
    const Type& c = canonical_type(s, t);
    if (c.kind == TypeKind::Pointer && v.object != 0 && opaque_variable_block(s, v.object) && v.type != 0 && !is_unresolved(s, v.type) && !is_unresolved(s, c.a) &&
        canonical_type(s, v.type).kind == TypeKind::Pointer) {
        *ok = true;
        convert_opaque(const_cast<Sema*>(s), t, &v);
        return v;
    }
    Builtin b = Builtin::None;
    if (v.object != 0 && (c.kind == TypeKind::Builtin || c.kind == TypeKind::Enum || c.kind == TypeKind::Pointer) && is_record_value(s, v)) {
        *ok = false;  // (an object of a class: only a function of its class makes a number of it, member_value)
        return v;
    }
    if (function_address_value(s, v)) {
        // A function's address: to a pointer to a function, itself; to bool, true; to nothing else.
        // (To a function, for a reference to one, "F&& f" given "sq": the address it stays.)
        if (c.kind == TypeKind::Function) {
            *ok = true;
            return v;
        }
        *ok = (c.kind == TypeKind::Pointer && canonical_type(s, c.a).kind == TypeKind::Function) || (c.kind == TypeKind::Builtin && c.builtin == Builtin::Bool);
        if (!*ok) return v;
        if (c.kind == TypeKind::Builtin) {
            Value r = int_value(1);
            r.type = type_of(s, t).canonical;
            return r;
        }
        v.type = type_of(s, t).canonical;
        return v;
    }
    if (c.kind == TypeKind::MemberPointer && v.object == 0 && v.type != 0 && !is_unresolved(s, v.type) &&
        ((canonical(s, v.type) & ~kQualMask) == (canonical(s, t) & ~kQualMask) ||
         (canonical_type(s, c.a).kind != TypeKind::Function && canonical_type(s, v.type).kind == TypeKind::MemberPointer &&
          (type_of(s, canonical_type(s, v.type).b).canonical & ~kQualMask) == (type_of(s, c.b).canonical & ~kQualMask) &&
          same_but_qualifiers(s, canonical_type(s, v.type).a, c.a)))) {
        // A pointer to a member, of its own type, or a data member's that only says more of the member ("const int (M::*)[2]"
        // for "int (M::*)[2]"): itself (a data member's offset, or a null one).
        *ok = true;
        return v;
    }
    if (c.kind == TypeKind::MemberPointer && canonical_type(s, c.a).kind != TypeKind::Function && v.object == 0 && data_member_value(s, v) && is_true(s, v)) {
        // A base's data member as one of a derived class, "constexpr int D::* m = &B::b;": the offset grows by where the base is.
        const Type from = canonical_type(s, v.type);
        Why why = Why::None;
        Sema* laying = const_cast<Sema*>(s);  // (a class is laid out when first asked for)
        const RecordLayout* base = sema_type_layout(laying, canonical(s, from.b) & ~kQualMask, &why);
        const RecordLayout* derived = sema_type_layout(laying, canonical(s, c.b) & ~kQualMask, &why);
        u64 offset = 0;
        if (base != nullptr && derived != nullptr && same_but_qualifiers(s, from.a, c.a) && plain_base_offset(laying, derived, base, &offset, 0)) {
            *ok = true;
            Value moved = make_value(v.bits + offset, 64, false);
            moved.type = type_of(s, t).canonical;
            return moved;
        }
    }
    if (c.kind == TypeKind::MemberPointer && null_constant(s, v)) {
        *ok = true;
        return null_member_pointer(s, t);
    }
    if (data_member_value(s, v)) {
        // (To bool, or to nothing else but its own type.)
        *ok = c.kind == TypeKind::Builtin && c.builtin == Builtin::Bool;
        if (!*ok) return v;
        Value r = int_value(is_true(s, v) ? 1 : 0);
        r.type = type_of(s, t).canonical;
        return r;
    }
    if (c.kind == TypeKind::Builtin && c.builtin == Builtin::Bool && is_closure_value(s, v)) {
        // A lambda's closure to bool, "bool b = [] {};": true, as the pointer to its function it
        // converts to is.
        *ok = true;
        Value r = int_value(1);
        r.type = type_of(s, t).canonical;
        return r;
    }
    if (c.kind == TypeKind::Builtin && c.builtin == Builtin::Bool && v.object != 0 && !is_record_value(s, v)) {
        // A pointer into an array, to bool: true, at its first element too ("bool b = Str;").
        *ok = true;
        Value r = int_value(1);
        r.type = type_of(s, t).canonical;
        return r;
    }
    if (v.object != 0 && (c.kind == TypeKind::Enum || (c.kind == TypeKind::Builtin && builtin_is_integer(c.builtin)))) {
        // (An address as a number, "(size_t)&Items[1]": known when the program is linked, not here.)
        *ok = false;
        return v;
    }
    if (c.kind == TypeKind::Builtin) {
        b = c.builtin;
    } else if (c.kind == TypeKind::Enum) {
        *ok = true;
        v.type = type_of(s, t).canonical;
        return v;  // the enum's own type: its value stays as it is
    } else if (c.kind == TypeKind::Pointer && v.object == 0 && v.bits == 0 && v.type != 0 && !is_unresolved(s, v.type) &&
               (canonical_type(s, v.type).kind == TypeKind::Pointer ||
                (canonical_type(s, v.type).kind == TypeKind::Builtin && canonical_type(s, v.type).builtin == Builtin::NullPtr))) {
        // A null pointer, "nullptr" or one of another pointer type, given to a pointer: null.
        *ok = true;
        v.type = type_of(s, t).canonical;
        return v;
    } else if (c.kind == TypeKind::Pointer && v.object == 0 && v.bits == 0 && v.width != 0 && !is_floating(s, v) &&
               (v.type == 0 || (!is_unresolved(s, v.type) && canonical_type(s, v.type).kind == TypeKind::Builtin && builtin_is_integer(canonical_type(s, v.type).builtin)))) {
        // A null pointer constant, "SRWLOCK Mutex = { 0 };" (valid code gives a pointer no other
        // integer): null.
        *ok = true;
        v.type = type_of(s, t).canonical;
        return v;
    } else {
        *ok = false;
        return v;
    }
    if (b == Builtin::Float || b == Builtin::Double || b == Builtin::LongDouble) {
        // To a floating type: an integer's value, or a floating one's, rounded to the type.
        if (v.object != 0) {
            *ok = false;
            return v;
        }
        *ok = true;
        return floating_value(s, number_in(s, v, type_of(s, t).canonical), type_of(s, t).canonical);
    }
    if (b == Builtin::NullPtr && v.object == 0 && v.type != 0 && !is_unresolved(s, v.type) && canonical_type(s, v.type).kind == TypeKind::Builtin &&
        canonical_type(s, v.type).builtin == Builtin::NullPtr) {
        *ok = true;  // ("static_cast<T&&>(t)" of a "T" that is std::nullptr_t, "constexpr auto d = nullptr;")
        return v;
    }
    // (A _BitInt's value is not worked out: it has a width of its own.)
    if (!builtin_is_integer(b) || b == Builtin::BitInt || b == Builtin::UBitInt) {
        *ok = false;
        return v;
    }
    if (is_floating(s, v)) {
        // From a floating value: toward zero, which must fit.
        double d = as_double(v);
        if (b == Builtin::Bool) {
            v = int_value(d != 0 ? 1 : 0);
        } else if (d > -9223372036854775808.0 && d < 9223372036854775808.0) {
            v = make_value(static_cast<u64>(static_cast<i64>(d)), 64, false);
        } else if (d >= 0 && d < 18446744073709551616.0) {
            v = make_value(static_cast<u64>(d), 64, true);
        } else {
            *ok = false;
            return v;
        }
    }
    *ok = true;
    QualType type = 0;
    // (Int, unsigned, long long and unsigned long long are what the width and the sign say.)
    if (b != Builtin::Int && b != Builtin::UInt && b != Builtin::LongLong && b != Builtin::ULongLong) {
        type = type_of(s, t).canonical;
    }
    if (b == Builtin::Bool) {
        Value r = int_value(v.bits != 0 ? 1 : 0);
        r.type = type;
        return r;
    }
    u32 size = builtin_size(b);
    bool is_signed = builtin_is_signed(b);
    u64 bits = v.width == 64 || v.is_unsigned ? v.bits : static_cast<u64>(value_signed(v));
    if (size < 8) {
        u64 mask = (1ull << (size * 8)) - 1;
        bits &= mask;
        if (is_signed && (bits >> (size * 8 - 1)) & 1) bits |= ~mask;
    }
    Value r = {};
    if (size <= 4) {
        // Promoted to int, unless it is a 32-bit unsigned type.
        bool is_unsigned = size == 4 && !is_signed;
        r = make_value(bits, 32, is_unsigned);
    } else {
        r = make_value(bits, 64, !is_signed);
    }
    r.type = type;
    return r;
}

// A template argument that is a value, as a Value.
Value value_of_arg(const Sema* s, const TArg& arg) {
    if (arg.reserved == kArgObject || arg.reserved == kArgParamObject) {
        // An object in Sema::const_cells; an array is a pointer to its first element.
        Value v = make_value(0, 64, true);
        v.object = static_cast<u32>(arg.value);
        if (arg.type != 0 && (canonical_type(s, arg.type).kind == TypeKind::Record || canonical_type(s, arg.type).kind == TypeKind::Closure)) v.type = arg.type;
        return v;
    }
    if (arg.reserved == kArgLambda) {
        // (The closure, which is called as the function would be.)
        Value v = make_value(0, 64, true);
        v.object = static_cast<u32>(arg.value >> 32);
        v.type = static_cast<QualType>(arg.value & 0xFFFFFFFFu);
        return v;
    }
    Value v = make_value(arg.value, 64, false);
    if (arg.type == 0) return v;
    if (const Type& c = canonical_type(s, arg.type); c.kind == TypeKind::Builtin && c.builtin == Builtin::NullPtr) {
        v = make_value(0, 64, true);  // (as "nullptr" itself)
        v.type = canonical(s, arg.type) & ~kQualMask;
        return v;
    }
    if (const Type& c = canonical_type(s, arg.type); c.kind == TypeKind::MemberPointer && canonical_type(s, c.a).kind != TypeKind::Function) {
        v.type = canonical(s, arg.type) & ~kQualMask;  // (see data_member_value)
        return v;
    }
    if (arg.reserved == kArgFloating) {
        v.type = arg.type;
        return v;
    }
    if (arg.reserved == kArgFunction && canonical_type(s, arg.type).kind == TypeKind::Pointer && canonical_type(s, canonical_type(s, arg.type).a).kind == TypeKind::Function) {
        // (A function's address: see function_address_value.)
        v.is_unsigned = true;
        v.type = canonical(s, arg.type) & ~kQualMask;
        return v;
    }
    bool ok = false;
    Value converted = convert_to(s, v, arg.type, &ok);
    return ok ? converted : v;
}

bool eval(Eval* e, u32 node, Value* out, u32 depth);
bool eval_call(Eval* e, const Node& n, Value* out, u32 depth);

// The type of an expression, as far as sizeof needs it: names, subscripts, dereferences.
bool resolve_name(Eval* e, const Node& n, u32* out_decl, u32* out_inst);

bool is_record_value(const Sema* s, const Value& v);
bool is_closure_value(const Sema* s, const Value& v);
static u32 conversion_function(Eval* e, const Value& v, u32 node, QualType target, bool direct, u32* inst);
static bool cast_by_conversion(Eval* e, const Value& v, u32 node, QualType target, bool direct, Value* out, u32 depth);
static bool convert_operand(Eval* e, u32 node, const Value* have, Tok op, Value* out, u32 depth);
constexpr u32 kNodeUnknown = ~0u;

// `v`, the value of expression `node` (kNodeUnknown if that is not kept), as a variable, member, element or parameter of type `type`, a number or a
// pointer, is given it: converted, by the class's conversion function where it is an object, an explicit one too in a `direct` initialization.
static bool loses_class(Sema* s, QualType to, const Value& v);
static bool move_for_void(Eval* e, u32 node, QualType to, Value* v, u32 depth);
static bool pointer_as(Eval* e, u32 node, QualType to, Value* v, u32 depth);

static bool scalar_value(Eval* e, const Value& v, u32 node, QualType type, bool direct, Value* out, u32 depth) {
    bool ok = false;
    if (is_record_value(e->s, v)) {
        const QualType target = canonical(e->s, type) & ~kQualMask;
        u32 inst = 0;
        return conversion_function(e, v, node, target, direct, &inst) != 0 && cast_by_conversion(e, v, node, target, direct, out, depth);
    }
    if (loses_class(e->s, type, v)) {
        *out = v;
        return move_for_void(e, node, type, out, depth);
    }
    *out = convert_to(e->s, v, type, &ok);
    return ok;
}

static bool eval_operand(Eval* e, u32 node, Tok op, Value* out, u32 depth);

// The number that `v`, an object the expression `node` gave (0 for a variable declared as a condition), is where the operator `op`
// (Tok::None for a switch, a case or an array's bound) takes one: by the one conversion function of its class. `node` is not
// evaluated again.
static bool number_of_object(Eval* e, const Value& v, u32 node, Tok op, Value* out, u32 depth) {
    Value converted = {};
    if (!convert_operand(e, node, &v, op, &converted, depth)) return false;
    if (is_record_value(e->s, converted) || converted.object != 0) return fail(e, Why::Constant);
    *out = converted;
    return true;
}

// Whether `v`, the value of the condition `node` (0 for a variable declared as one), is true, in `*truth`: of an object, by its
// class's conversion function to bool, an explicit one too, or else by its one to a number. False if that is no constant.
static bool condition_value(Eval* e, const Value& v, u32 node, bool* truth, u32 depth) {
    Sema* s = e->s;
    *truth = false;
    if (!is_record_value(s, v)) {
        *truth = is_true(s, v);
        return true;
    }
    const QualType to_bool = type_builtin(s, Builtin::Bool);
    Value converted = {};
    u32 inst = 0;
    const bool ok = conversion_function(e, v, node, to_bool, true, &inst) != 0 ? cast_by_conversion(e, v, node, to_bool, true, &converted, depth + 1)
                                                                              : number_of_object(e, v, node, Tok::Exclaim, &converted, depth + 1);
    if (ok) *truth = is_true(s, converted);
    return ok;
}

constexpr u32 kMostArrows = 8;

// "v->m" where `node` is v, of a class: the operator-> functions called, v's and that of what each returns, in `fns` and `insts` (as many as
// kMostArrows), and what the pointer the last one gives points to. 0 where v is of no class (*count is 0 then) or that is not known.
static QualType arrow_pointee(Eval* e, u32 node, u32* fns, u32* insts, u32* count, u32 depth) {
    Sema* s = e->s;
    *count = 0;
    if (depth > 64) return 0;
    bool invalid = false;
    Expr on = unevaluated_expr(s, node, e->env, &invalid);
    if (invalid || on.type == 0 || is_unresolved(s, on.type)) return 0;
    while (canonical_type(s, on.type).kind == TypeKind::Record) {
        if (*count == kMostArrows) return 0;
        const OverloadResult r = resolve_operator(s, e->env.of, kNameOperatorTok + static_cast<u32>(Tok::Arrow), &on, 1, false);
        ++*count;
        if (r.kind != Overload::Chosen || r.worst != 1) return 0;
        fns[*count - 1] = r.decl;
        insts[*count - 1] = r.inst;
        const QualType type = decl_type(s, r.decl, r.inst);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || is_unresolved(s, ft.a)) return 0;
        const Type rt = canonical_type(s, ft.a);
        const bool refers = rt.kind == TypeKind::LValueRef || rt.kind == TypeKind::RValueRef;
        on = {};
        on.type = refers ? rt.a : ft.a;
        on.category = rt.kind == TypeKind::LValueRef ? kLvalue : refers ? kXvalue : kPrvalue;
    }
    const Type c = *count != 0 ? canonical_type(s, on.type) : Type{};
    return c.kind == TypeKind::Pointer && canonical_type(s, c.a).kind == TypeKind::Record ? c.a : 0;
}

// The class whose member "v->m" names, through v's own operator->.
static Type class_through_arrow(Eval* e, u32 node, u32 depth) {
    u32 fns[kMostArrows] = {};
    u32 insts[kMostArrows] = {};
    u32 count = 0;
    const QualType to = arrow_pointee(e, node, fns, insts, &count, depth);
    return to != 0 ? canonical_type(e->s, to) : Type{};
}

QualType expression_type(Eval* e, u32 node, u32 depth) {
    Sema* s = e->s;
    if (node == 0 || depth > 64) return 0;
    const Node& n = s->p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Paren: return expression_type(e, n.first, depth + 1);
        // (A string literal: the array of its characters, "const C (&)[N]" deduced from "ab".)
        case NodeKind::String: return string_literal_type(s, node);
        case NodeKind::This:
            // (In a call on an object made here: a pointer to the object's class.)
            return is_record_value(s, e->this_value) ? type_pointer(s, canonical(s, e->this_value.type) & ~kQualMask) : 0;
        case NodeKind::Name: {
            if (n.ref == 0) return 0;
            DeclKind kind = s->p->decls.data[n.ref].kind;
            // (A parameter, named in its function's own declaration: "auto f(T& t) -> char(&)[sizeof(t)]".)
            if (kind == DeclKind::Param && !(s->p->decls.data[n.ref].flags & kDeclPack)) {
                // (A generic lambda's "auto" parameter, bound for one call's types: that type,
                // "constexpr int n = sizeof(x);".)
                for (u32 i = s->pack_subs.count; i-- > 0;) {
                    const PackSub& sub = s->pack_subs.data[i];
                    if (sub.param != n.ref) continue;
                    if (sub.arg.kind == ArgKind::Type && sub.arg.type != 0 && !is_unresolved(s, sub.arg.type)) return sub.arg.type;
                    break;
                }
                TArg bound = {};
                if (find_binding(s, e->env.inst, n.ref, &bound) && bound.kind == ArgKind::Type) return bound.type;
                return decl_type(s, n.ref, e->env.inst);
            }
            if (kind == DeclKind::TemplateValueParam) {
                // (One that refers to a variable, "template <auto& E>" given "perm4": the variable's
                // type. One of a class, "template <TStringLiteral Fmt>": the object's, for
                // "Fmt.Size".)
                TArg arg = {};
                if (!find_binding(s, e->env.inst, n.ref, &arg) || arg.kind != ArgKind::Value) return 0;
                if (arg.reserved == kArgObject || (arg.reserved == kArgParamObject && arg.reserved2 == 0)) return arg.type;
                // (One declared "auto": the value's own type, which an element of a pack of them has apart from the others.)
                if (arg.reserved == kArgFloating || (arg.reserved == 0 && arg.reserved2 == kArgAutoType)) return arg.type;
                if (arg.reserved != kArgVariable && arg.reserved != kArgSubobject) return 0;
                if (canonical_type(s, arg.type).kind == TypeKind::LValueRef) return canonical_type(s, arg.type).a;
                return canonical_type(s, arg.type).kind == TypeKind::Pointer ? 0 : arg.type;
            }
            if (kind != DeclKind::Var && kind != DeclKind::Field) return 0;
            bool outside = false;
            u32 owner = owner_inst(s, n.ref, e->env.inst, &outside);
            if (outside) {
                // (A static member of another instance, "G<L>::Name.Size": as the name types,
                // with its qualifier.)
                bool invalid = false;
                return kind == DeclKind::Var ? unevaluated_type(s, node, e->env, &invalid) : 0;
            }
            QualType declared = decl_type(s, n.ref, owner);
            if ((declared == 0 || is_unresolved(s, declared)) && e->frame != nullptr) {
                // ("auto t{a};": a local whose type was deduced, as its object has it.)
                for (u32 i = e->frame->count; i-- > 0;) {
                    if (e->frame->decls[i] != n.ref) continue;
                    if (const Value* held = referred(e, &e->frame->values[i]); held != nullptr && is_record_value(s, *held)) return held->type;
                    break;
                }
            }
            if ((declared == 0 || is_unresolved(s, declared)) && kind == DeclKind::Var) {
                // ("auto t = GetParam(); float o[t.outputCount()];": a local of the function the
                // expression is in, whose type was deduced, as the function's body types it.)
                bool invalid = false;
                QualType typed = unevaluated_type(s, node, e->env, &invalid);
                if (typed != 0) return typed;
            }
            return declared;
        }
        case NodeKind::Member: {
            // "o.m" and "p->m" of a data member: the member's type, in the object's class.
            const PpToken& name = tok_at(s, n.tok);
            if (n.first == 0 || name.kind != Tok::Identifier || name.reserved != 0 || (n.tok > 0 && tok_is(s, n.tok - 1, Tok::ColonColon))) return 0;
            QualType object = expression_type(e, n.first, depth + 1);
            Type oc = object != 0 && !is_unresolved(s, object) ? canonical_type(s, object) : Type{};
            if (oc.kind == TypeKind::LValueRef || oc.kind == TypeKind::RValueRef) oc = canonical_type(s, oc.a);
            if (oc.kind == TypeKind::Pointer && static_cast<Tok>(n.op) == Tok::Arrow) oc = canonical_type(s, oc.a);
            else if (oc.kind == TypeKind::Record && static_cast<Tok>(n.op) == Tok::Arrow) oc = class_through_arrow(e, n.first, depth);
            u32 found = 0;
            u32 found_inst = 0;
            Why why = Why::None;
            if (oc.kind != TypeKind::Record || lookup_in_class(s, oc.a, oc.d, name.ident, &found, &found_inst, &why, 0) != Found::Yes) return 0;
            DeclKind kind = s->p->decls.data[found].kind;
            return kind == DeclKind::Field || kind == DeclKind::Var ? decl_type(s, found, found_inst) : 0;
        }
        case NodeKind::Subscript:
        case NodeKind::Unary: {
            if (n.kind == NodeKind::Unary && n.op != static_cast<u16>(Tok::Star)) return 0;
            QualType inner = expression_type(e, n.first, depth + 1);
            if (inner == 0 || is_unresolved(s, inner)) return 0;
            Type c = canonical_type(s, inner);
            // ("1[a]" is "a[1]".)
            if (n.kind == NodeKind::Subscript && c.kind == TypeKind::Builtin && n.first != 0 && s->p->nodes.data[n.first].next != 0) {
                inner = expression_type(e, s->p->nodes.data[n.first].next, depth + 1);
                if (inner == 0 || is_unresolved(s, inner)) return 0;
                c = canonical_type(s, inner);
            }
            if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) c = canonical_type(s, c.a);  // (a reference is what it refers to)
            if (c.kind == TypeKind::Array || c.kind == TypeKind::Pointer) return c.a;
            return 0;
        }
        case NodeKind::Binary: {
            // "a + 1", "p - n" of an array or a pointer and a number: a pointer to the element.
            Tok op = static_cast<Tok>(n.op);
            if ((op != Tok::Plus && op != Tok::Minus) || n.first == 0) return 0;
            u32 right = s->p->nodes.data[n.first].next;
            // (Not "p - q" of two pointers, a difference.)
            auto pointer = [&](u32 side_node) -> QualType {
                QualType side = side_node != 0 ? expression_type(e, side_node, depth + 1) : 0;
                if (side == 0 || is_unresolved(s, side)) return 0;
                QualType held = canonical(s, side);
                Type c = type_of(s, held);
                if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) held = canonical(s, c.a);
                c = type_of(s, held);
                if (c.kind == TypeKind::Array) return type_pointer(s, c.a);
                return c.kind == TypeKind::Pointer ? held & ~kQualMask : 0;
            };
            QualType a = pointer(n.first);
            QualType b = pointer(right);
            if ((a != 0) == (b != 0) || (b != 0 && op == Tok::Minus)) return 0;
            // (With an object of a class, or what is not told, "x + "ab"", an operator function may be meant.)
            const u32 other = a != 0 ? right : n.first;
            const QualType with = s->p->nodes.data[other].kind == NodeKind::Number ? type_builtin(s, Builtin::Int) : expression_type(e, other, depth + 1);
            if (with == 0 || is_unresolved(s, with)) return 0;
            Type number = canonical_type(s, with);
            if (number.kind == TypeKind::LValueRef || number.kind == TypeKind::RValueRef) number = canonical_type(s, number.a);
            if (number.kind != TypeKind::Builtin && number.kind != TypeKind::Enum) return 0;
            return a != 0 ? a : b;
        }
        case NodeKind::Construct: {
            // "T()", "T(x)": a T.
            const Node type_node = n.first != 0 ? s->p->nodes.data[n.first] : Node{};
            if (type_node.kind != NodeKind::Type) return 0;
            return read_type_id(s, type_node.tok, type_node.extra, e->env);
        }
        case NodeKind::Call: {
            // "f(T())", as "sizeof(Resolve(T()))" asks which overload takes a T: the functions of
            // that name where it was found, chosen for arguments that are each a "T(...)".
            if (n.first == 0) return 0;
            const Node callee = s->p->nodes.data[n.first];
            if (callee.kind != NodeKind::Name) return 0;
            u32 found = 0;
            u32 inst = 0;
            Why saved = e->why;
            u8 never = e->never;
            bool named = resolve_name(e, callee, &found, &inst);
            e->why = saved;
            e->never = never;
            if (!named) return 0;
            DeclKind kind = s->p->decls.data[found].kind;
            if (kind != DeclKind::Function && kind != DeclKind::FunctionTemplate) return 0;
            // (Not with template arguments written, "f<A, B>()", which are not read here: a pack of them would be taken as empty.)
            if (kind == DeclKind::FunctionTemplate && tok_is(s, callee.tok + 1, Tok::Less)) return 0;
            Expr args[8] = {};
            u32 argc = 0;
            for (u32 arg = callee.next; arg != 0; arg = s->p->nodes.data[arg].next) {
                // An argument is a "T(...)", or a variable's name ("sizeof(Count(Array))").
                NodeKind arg_kind = s->p->nodes.data[arg].kind;
                if (argc == 8 || (arg_kind != NodeKind::Construct && arg_kind != NodeKind::Name)) return 0;
                QualType type = expression_type(e, arg, depth + 1);
                if (type == 0 || is_unresolved(s, type)) return 0;
                const Type c = canonical_type(s, type);
                bool is_reference = c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef;
                if (is_reference && arg_kind != NodeKind::Name) return 0;
                args[argc].type = is_reference ? c.a : type;
                args[argc].category = arg_kind == NodeKind::Name ? kLvalue : kPrvalue;
                ++argc;
            }
            const u32 pointers_before = s->numbers_to_pointers;
            OverloadResult r = resolve_call(s, 0, found, s->p->decls.data[found].name, inst, nullptr, args, argc, false, nullptr, 0);
            if (r.kind != Overload::Chosen && r.kind != Overload::AllReturn) return 0;
            // (A number, which may be a null pointer by its value, "f(n)" with "const int n = 0;": the typer's to say.)
            if (s->numbers_to_pointers != pointers_before) return 0;
            // ("T::f()" of a member function that is not static: whether there is an object is the typer's to say.)
            const bool qualified = callee.extra != 0 && callee.extra < callee.tok && s->p->scopes.data[s->p->decls.data[found].scope].kind == ScopeKind::Class;
            if (qualified && (r.kind != Overload::Chosen || r.decl == 0 || !is_static_member(s, r.decl))) return 0;
            return r.value.type;
        }
        default: return 0;
    }
}

// What an operator makes of numbers of which one is a long, "2L + 1": a long, which is as wide as an int and so is not told by
// the result's width.
static void keep_long(Sema* s, const Value& a, const Value& b, Value* out) {
    if ((a.type == 0 && b.type == 0) || out->type != 0 || out->width != 32 || out->object != 0) return;
    const QualType types[2] = {a.type, b.type};
    for (u32 i = 0; i < 2; ++i) {
        if (types[i] == 0 || is_unresolved(s, types[i])) continue;
        const Type& c = canonical_type(s, types[i]);
        if (c.kind != TypeKind::Builtin || (c.builtin != Builtin::Long && c.builtin != Builtin::ULong)) continue;
        out->type = type_builtin(s, out->is_unsigned ? Builtin::ULong : Builtin::Long);
        return;
    }
}

static bool apply_binary_numbers(Sema* s, Tok op, Value a, Value b, Value* out);

// The result of a binary operator other than && and ||.
bool apply_binary(Sema* s, Tok op, Value a, Value b, Value* out) {
    if (!apply_binary_numbers(s, op, a, b, out)) return false;
    const bool shift = op == Tok::LessLess || op == Tok::GreaterGreater;
    keep_long(s, a, shift ? a : b, out);
    return true;
}

static bool apply_binary_numbers(Sema* s, Tok op, Value a, Value b, Value* out) {
    if (is_floating(s, a) || is_floating(s, b)) return floating_binary(s, op, a, b, out);
    if (data_member_value(s, a) || data_member_value(s, b)) {
        if (op != Tok::EqualEqual && op != Tok::ExclaimEqual) return false;
        const u64 x = null_constant(s, a) ? kNullDataMember : a.bits;
        const u64 y = null_constant(s, b) ? kNullDataMember : b.bits;
        *out = bool_value(s, (x == y) == (op == Tok::EqualEqual));
        return true;
    }
    if (op == Tok::LessLess || op == Tok::GreaterGreater) {
        u64 shift = b.bits;
        if (shift >= a.width) return false;
        if (op == Tok::LessLess) {
            *out = make_value(a.bits << shift, a.width, a.is_unsigned);
        } else if (a.is_unsigned) {
            *out = make_value(a.bits >> shift, a.width, true);
        } else {
            *out = make_value(static_cast<u64>(as_signed(a) >> shift), a.width, false);
        }
        return true;
    }
    common(&a, &b);
    bool u = a.is_unsigned;
    switch (op) {
        case Tok::Plus: *out = make_value(a.bits + b.bits, a.width, u); return true;
        case Tok::Minus: *out = make_value(a.bits - b.bits, a.width, u); return true;
        case Tok::Star: *out = make_value(a.bits * b.bits, a.width, u); return true;
        case Tok::Slash:
        case Tok::Percent: {
            if (b.bits == 0) return false;
            u64 r = 0;
            if (u) {
                r = op == Tok::Slash ? a.bits / b.bits : a.bits % b.bits;
            } else {
                i64 x = as_signed(a);
                i64 y = as_signed(b);
                if (y == -1) {
                    r = op == Tok::Slash ? 0 - static_cast<u64>(x) : 0;
                } else {
                    r = static_cast<u64>(op == Tok::Slash ? x / y : x % y);
                }
            }
            *out = make_value(r, a.width, u);
            return true;
        }
        case Tok::Amp: *out = make_value(a.bits & b.bits, a.width, u); return true;
        case Tok::Pipe: *out = make_value(a.bits | b.bits, a.width, u); return true;
        case Tok::Caret: *out = make_value(a.bits ^ b.bits, a.width, u); return true;
        case Tok::EqualEqual: *out = bool_value(s, a.bits == b.bits); return true;
        case Tok::ExclaimEqual: *out = bool_value(s, a.bits != b.bits); return true;
        case Tok::Less: *out = bool_value(s, u ? a.bits < b.bits : as_signed(a) < as_signed(b)); return true;
        case Tok::Greater: *out = bool_value(s, u ? a.bits > b.bits : as_signed(a) > as_signed(b)); return true;
        case Tok::LessEqual: *out = bool_value(s, u ? a.bits <= b.bits : as_signed(a) <= as_signed(b)); return true;
        case Tok::GreaterEqual: *out = bool_value(s, u ? a.bits >= b.bits : as_signed(a) >= as_signed(b)); return true;
        default: return false;
    }
}

// The declaration among those of one name that has a value: a function may be declared after.
u32 value_decl(const Sema* s, u32 decl) {
    const Parser* p = s->p;
    u32 steps = 0;
    for (u32 x = decl; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        switch (p->decls.data[x].kind) {
            case DeclKind::Var: case DeclKind::Enumerator: case DeclKind::TemplateValueParam: case DeclKind::VarTemplate:
            case DeclKind::UsingDecl: case DeclKind::Field:
                return x;
            default: break;
        }
    }
    return decl;
}

// What an id-expression names: the latest declaration of the name, and the instance it is in.
bool resolve_name(Eval* e, const Node& n, u32* out_decl, u32* out_inst) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 name_tok = n.tok;
    u32 first = n.extra != 0 ? n.extra : n.tok;
    const PpToken& name = tok_at(s, name_tok);
    if (name.kind != Tok::Identifier || name.reserved != 0) return fail(e, Why::Constant);
    u32 decl = n.ref;
    u32 inst = 0;
    bool resolved = false;
    if (first != name_tok) {
        // Qualified: what is before the last "::" says where the name is looked up.
        u32 qualifier_end = name_tok - 1;
        if (kw_at(s, qualifier_end) == Kw::template_ && qualifier_end > first) --qualifier_end;
        QualType type = 0;
        bool is_namespace = false;
        Why why = Why::None;
        if (qualifier_end > first && !read_qualifier(s, first, qualifier_end, e->env, &type, &is_namespace, &why)) return fail(e, why == Why::None ? Why::Constant : why);
        if (type != 0) {
            if (is_unresolved(s, type)) return fail(e, unresolved_why(s, type));
            const Type ct = canonical_type(s, type);
            if (ct.kind == TypeKind::Record) {
                bool use_parsed = false;
                if (ct.d == 0 && decl != 0) {
                    bool outside = false;
                    owner_inst(s, decl, 0, &outside);
                    use_parsed = !outside && !in_other_specialization(s, decl, ct.a);
                }
                if (!use_parsed) {
                    u32 found = 0;
                    u32 found_inst = 0;
                    switch (lookup_in_class(s, ct.a, ct.d, name.ident, &found, &found_inst, &why, 0)) {
                        case Found::Yes: break;
                        case Found::Unknown: return fail(e, why);
                        default: return fail(e, Why::Substitution);
                    }
                    // (Declared by two unrelated bases, "&Derived::flow" of "struct Derived : T, Fallback": ambiguous.)
                    if (name.kind == Tok::Identifier && member_in_unrelated_bases(s, ct.a, ct.d, name.ident)) return fail(e, Why::Substitution);
                    decl = found;
                    inst = found_inst;
                    resolved = true;
                }
            } else if (ct.kind == TypeKind::Enum) {
                u32 def = enum_definition_in(s, ct.a, ct.d);
                u32 scope = def != 0 ? p->decls.data[def].own_scope : 0;
                const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | name.ident) : nullptr;
                if (found == nullptr || *found == 0) return fail(e, def == 0 ? Why::Incomplete : Why::Substitution);
                decl = *found;
                inst = ct.d;
                resolved = true;
            } else {
                return fail(e, Why::Substitution);
            }
        }
    }
    if (!resolved) {
        bool outside = false;
        if (decl != 0) inst = owner_inst(s, decl, e->env.inst, &outside);
        const bool elsewhere = decl != 0 && !outside && in_other_specialization(s, decl, e->env.of);
        if (decl == 0 || outside || elsewhere) {
            u32 found = 0;
            u32 found_inst = 0;
            Why why = Why::None;
            switch (lookup_inherited(s, e->env, name.ident, &found, &found_inst, &why)) {
                case Found::Yes: break;
                case Found::Unknown:
                    if (elsewhere) break;
                    return fail(e, why);
                default:
                    if (elsewhere) break;
                    return fail(e, decl == 0 ? Why::Constant : Why::Dependent);
            }
            if (found != 0) {
                decl = found;
                inst = found_inst;
            }
        }
    }
    *out_decl = decl;
    *out_inst = inst;
    return true;
}

bool eval_concept(Eval* e, u32 decl, const TArg* args, u32 arg_count, Value* out);

// Whether an argument certainly cannot be formed, "typename T::Spec" of a T that has no Spec.
static bool any_arg_failed(const Sema* s, const TArg* args, u32 count) {
    for (u32 i = 0; i < count; ++i) {
        const TArg& a = args[i];
        if (a.kind == ArgKind::Dependent && static_cast<Why>(a.value) == Why::Substitution) return true;
        if (a.kind == ArgKind::Type && a.type != 0 && is_unresolved(s, a.type) && unresolved_why(s, a.type) == Why::Substitution) return true;
        if (a.kind == ArgKind::Pack && any_arg_failed(s, s->targs.data + pack_first(a), pack_count(a))) return true;
    }
    return false;
}

// "C<T, 3>": the concept's expression with the arguments for its parameters. Arguments that cannot be formed
// make it fail, whatever the concept does with them, so that "!C<typename T::X>" is false too.
static bool concept_id_value(Eval* e, const Node& n, Value* out) {
    Sema* s = e->s;
    const u32 concept_decl = named_concept(s->p, n.ref);
    const u32 less = n.tok + 1;
    if (!tok_is(s, less, Tok::Less) || skip_template_args(s, less) == 0) return fail(e, Why::Constraint);
    Temp temp = temp_begin(&s->scratch);
    Array<TArg> args = {};
    args.init(&s->scratch, 8);
    Why why = Why::None;
    bool ok = read_template_args(s, less, e->env, &args, &why);
    if (ok && any_arg_failed(s, args.data, args.count)) {
        ok = false;
        why = Why::Substitution;
    }
    const bool held = ok && eval_concept(e, concept_decl, args.data, args.count, out);
    temp_end(temp);
    if (!ok) return fail(e, why == Why::None ? Why::Constraint : why);
    return held;
}

// A constraint's value ([temp.constr.normal]): the operands of "&&" and "||", in parentheses or
// not, are constraints themselves; any other expression is an atomic one, false where
// substituting the arguments into it fails ("std::is_empty_v<typename T::Spec>" of a T that has
// no Spec). Other failures are not answers: false, with *why set.
static bool eval_constraint(Sema* s, u32 node, Env env, Value* out, Why* why, u32 depth) {
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (depth < 64 && n.kind == NodeKind::Paren && n.first != 0) return eval_constraint(s, n.first, env, out, why, depth + 1);
    Tok op = n.kind == NodeKind::Binary ? static_cast<Tok>(n.op) : Tok::None;
    u32 right = n.first != 0 ? p->nodes.data[n.first].next : 0;
    if (depth < 64 && (op == Tok::AmpAmp || op == Tok::PipePipe) && right != 0) {
        Value a = {};
        const bool either = op == Tok::PipePipe;
        Value b = {};
        if (!eval_constraint(s, n.first, env, &a, why, depth + 1)) {
            // (One that is not told decides nothing where the other settles it, "X && false".)
            Why other = Why::None;
            if (!eval_constraint(s, right, env, &b, &other, depth + 1) || is_true(s, b) != either) return false;
            *out = bool_value(s, either);
            return true;
        }
        if (is_true(s, a) == either) {
            *out = bool_value(s, either);
            return true;
        }
        if (!eval_constraint(s, right, env, &b, why, depth + 1)) return false;
        *out = bool_value(s, is_true(s, b));
        return true;
    }
    Why inner = Why::None;
    // (An operator that does not take its operands with the arguments, "T(-1) < T(0)" of a class
    // without one, fails the substitution too.)
    if (op != Tok::None && env.inst != 0) {
        bool invalid = false;
        ++s->judged_operands;
        unevaluated_expr(s, node, env, &invalid);
        --s->judged_operands;
        if (invalid) {
            *out = bool_value(s, false);
            return true;
        }
    }
    if (eval_node(s, node, env, out, &inner)) return true;
    if (inner != Why::Substitution && env.inst != 0 && s->judged_operands == 0) {
        // (Not told: once more, with the operands of "decltype" and "sizeof" judged.)
        Why judged = Why::None;
        ++s->judged_operands;
        const bool told = eval_node(s, node, env, out, &judged);
        --s->judged_operands;
        if (told) return true;
        if (judged == Why::Substitution) inner = judged;
    }
    if (inner == Why::Substitution) {
        *out = bool_value(s, false);
        return true;
    }
    *why = inner;
    return false;
}

// The value of concept `decl` for the arguments. A parameter pack is followed only as the last
// parameter, which takes the arguments after the others ("CHasFactoryFunction<T, A, B>").
bool eval_concept(Eval* e, u32 decl, const TArg* args, u32 arg_count, Value* out) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 init = p->decls.data[decl].init;
    if (init == 0) return fail(e, Why::Constraint);
    u32 params[64];  // plain-data-ok: template_params fills `count`
    u32 count = template_params(s, decl, params, 64);
    bool ends_in_pack = count != 0 && (p->decls.data[params[count - 1]].flags & kDeclPack);
    u32 fixed = ends_in_pack ? count - 1 : count;
    if (ends_in_pack ? arg_count < fixed : count < arg_count) return fail(e, Why::Constraint);
    TArg filled[64] = {};
    if (!ends_in_pack && arg_count < count) {
        // "C<T>" of "template <class T, class Cat = P> concept C": the defaults for the rest,
        // each read with the arguments before it.
        for (u32 i = 0; i < arg_count; ++i) filled[i] = args[i];
        for (u32 i = arg_count; i < count; ++i) {
            u32 param = params[i];
            const Decl& pd = p->decls.data[param];
            Env env = {function_template_inst(s, decl, 0, filled, i), param};
            if (pd.kind == DeclKind::TemplateTypeParam) {
                const DeclSyntax* sx = syntax_or_null(s, param);
                if (sx == nullptr || sx->spec_first == 0) return fail(e, Why::Constraint);
                QualType type = read_type_id(s, sx->spec_first, sx->spec_end, env);
                // (A default that cannot be formed, "class R = typename A::type" of a class with
                // no such member: the concept-id is not satisfied, [temp.deduct]/8.)
                if (type != 0 && is_unresolved(s, type) && unresolved_why(s, type) == Why::Substitution) {
                    *out = bool_value(s, false);
                    return true;
                }
                if (type == 0 || is_unresolved(s, type)) return fail(e, Why::Constraint);
                filled[i].kind = ArgKind::Type;
                filled[i].type = type;
            } else if (pd.kind == DeclKind::TemplateValueParam && pd.init != 0) {
                Value v = {};
                Why w = Why::None;
                if (!eval_node(s, pd.init, env, &v, &w)) return fail(e, w == Why::None ? Why::Constraint : w);
                filled[i].kind = ArgKind::Value;
                filled[i].type = v.type;
                filled[i].value = v.width == 64 || v.is_unsigned ? v.bits : static_cast<u64>(value_signed(v));
                if (function_address_value(s, v)) filled[i].reserved = kArgFunction;  // (a function's address)
            } else {
                return fail(e, Why::Constraint);
            }
        }
        args = filled;
        arg_count = count;
    }
    for (u32 i = 0; i < fixed; ++i) {
        if (p->decls.data[params[i]].flags & kDeclPack) return fail(e, Why::Constraint);
        // (A template for a template template parameter, "C<iterator_t, R>", too.)
        if (args[i].kind != ArgKind::Type && args[i].kind != ArgKind::Value && args[i].kind != ArgKind::Template) return fail(e, Why::Constraint);
    }
    TArg given[64] = {};
    if (ends_in_pack) {
        for (u32 i = 0; i < fixed; ++i) given[i] = args[i];
        if (arg_count == count && args[fixed].kind == ArgKind::Pack) {
            given[fixed] = args[fixed];  // (the pack as a whole, "C<T, Args...>" with Args known)
        } else {
            for (u32 i = fixed; i < arg_count; ++i) {
                if (args[i].kind != ArgKind::Type && args[i].kind != ArgKind::Value && args[i].kind != ArgKind::Template) return fail(e, Why::Constraint);
            }
            given[fixed].kind = ArgKind::Pack;
            given[fixed].value = (u64{s->targs.count} << 32) | (arg_count - fixed);
            for (u32 i = fixed; i < arg_count; ++i) s->targs.push(args[i]);
        }
        args = given;
        arg_count = count;
    }
    for (u32 i = 0; i < fixed; ++i) {
        if (args[i].kind != ArgKind::Value) continue;
        // (Into a list of its own where the arguments are still the caller's.)
        TArg* own = args == given ? given : filled;
        if (args != own) {
            for (u32 k = 0; k < arg_count; ++k) own[k] = args[k];
            args = own;
        }
        convert_concept_arg(s, decl, params[i], own, i);
    }
    u32 inst = function_template_inst(s, decl, 0, args, arg_count);
    Why inner = Why::None;
    if (!eval_constraint(s, init, Env{inst, decl}, out, &inner, 0)) return fail(e, inner == Why::None ? Why::Constraint : inner);
    return true;
}

// "{ e } -> C<A>": whether C<decltype((e)), A> holds, for the type `of_expression` that
// decltype((e)) is. 1, 0, or -1 with the reason in the Eval.
int type_constraint_holds(Eval* e, const Node& r, QualType of_expression) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Why why = Why::None;
    // The concept's name is the last name before its arguments, or the last token.
    u32 less = 0;
    for (u32 tok = r.ref; tok < r.extra && less == 0; ++tok) {
        if (tok_is(s, tok, Tok::Less) && skip_template_args(s, tok) != 0) less = tok;
    }
    u32 concept_tok = less != 0 ? less - 1 : r.extra - 1;
    u32 concept_decl = named_concept(p, concept_tok < p->tok_ref.count ? p->tok_ref.data[concept_tok] : 0);
    if (concept_decl == 0) {
        fail(e, Why::Constraint);
        return -1;
    }
    Temp temp = temp_begin(&s->scratch);
    Array<TArg> args = {};
    args.init(&s->scratch, 8);
    TArg first = {};
    first.kind = ArgKind::Type;
    first.type = of_expression;
    args.push(first);
    bool ok = less == 0 || read_template_args(s, less, e->env, &args, &why);
    Value v = {};
    bool evaluated = ok && eval_concept(e, concept_decl, args.data, args.count, &v);
    temp_end(temp);
    if (!ok) fail(e, why == Why::None ? Why::Constraint : why);
    if (!evaluated) return -1;
    return v.bits != 0 ? 1 : 0;
}

// Whether one requirement of a requires-expression holds: 1, 0, or -1 with the reason in the
// Eval if that is not decided here. An expression is only judged where it is a qualified name,
// "T::member": valid if the class has the member. Other expressions are not judged.
int requirement_holds(Eval* e, const Node& r) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (r.op == 1) {
        QualType type = read_type_id(s, r.tok, r.extra, e->env);
        if (type == 0) return fail(e, Why::Constraint) ? 1 : -1;
        if (!is_unresolved(s, type)) return 1;
        Why why = unresolved_why(s, type);
        if (why == Why::Substitution) return 0;
        fail(e, why == Why::None ? Why::Constraint : why);
        return -1;
    }
    if (r.first == 0) {
        fail(e, Why::Constraint);
        return -1;
    }
    if (r.op == 3) {
        Value v = {};
        Why why = Why::None;
        ++s->judged_operands;
        const bool told = eval_constraint(s, r.first, e->env, &v, &why, 0);
        --s->judged_operands;
        if (!told) {
            if (why == Why::Substitution) return 0;
            fail(e, why == Why::None ? Why::Constraint : why);
            return -1;
        }
        return v.bits != 0 ? 1 : 0;
    }
    // An expression: "T::member", possibly in parentheses.
    Node n = p->nodes.data[r.first];
    while (n.kind == NodeKind::Paren && n.first != 0) n = p->nodes.data[n.first];
    u32 end = n.tok;
    if (n.kind == NodeKind::Name && n.extra != 0 && n.extra != n.tok) {
        while (end > n.extra && !tok_is(s, end - 1, Tok::ColonColon)) --end;
    }
    const PpToken& name = tok_at(s, n.tok);
    const bool of_class_or_namespace = n.kind == NodeKind::Name && end == n.tok && end > n.extra + 1 && name.kind == Tok::Identifier && name.reserved == 0;
    QualType qualifier = 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (of_class_or_namespace && !read_qualifier(s, n.extra, end - 1, e->env, &qualifier, &is_namespace, &why)) {
        if (why == Why::Substitution) return 0;
        fail(e, why == Why::None ? Why::Constraint : why);
        return -1;
    }
    if (!of_class_or_namespace || is_namespace) {
        // Any other expression: whether the expression typer finds it well-formed with the
        // arguments, as far as that is certain, and for "{ e } -> C" what decltype((e)) is.
        QualType of_expression = 0;
        int holds = requirement_expr(s, r.first, e->env, &of_expression);
        if (holds == 0) return 0;
        // ("{ e } noexcept": false where e certainly may throw. Where that is not told, as before.)
        if (holds == 1 && (r.reserved & kRequirementNoexcept) && noexcept_operand(s, r.first, e->env) > 0) return 0;
        if (holds == 1 && (r.op != 2 || r.ref == 0)) return 1;
        if (holds == 1 && of_expression != 0) return type_constraint_holds(e, r, of_expression);
        fail(e, Why::Constraint);
        return -1;
    }
    if (qualifier == 0) {
        fail(e, Why::Constraint);
        return -1;
    }
    if (is_unresolved(s, qualifier)) {
        Why unresolved = unresolved_why(s, qualifier);
        if (unresolved == Why::Substitution) return 0;
        fail(e, unresolved == Why::None ? Why::Constraint : unresolved);
        return -1;
    }
    const Type c = canonical_type(s, qualifier);
    if (c.kind != TypeKind::Record) {
        // "int::x" names nothing. "E::x" names an enumerator, if the enum has one of that name:
        // if it has none the requirement fails; if it has one, what follows is not judged. (An
        // enum only declared, "enum class E : u8;", has none.)
        if (c.kind == TypeKind::Enum) {
            bool defined = false;
            bool has = false;
            // Every declaration of the enum, the latest first: one of them may define it.
            const u32* latest = p->names.find((u64{p->decls.data[c.a].scope} << 32) | p->decls.data[c.a].name);
            for (u32 x = latest != nullptr ? *latest : c.a; x != 0 && !defined; x = p->decls.data[x].prev_named) {
                const Decl& d = p->decls.data[x];
                if (d.kind != DeclKind::Enum || tag_key(s, x) != tag_key(s, c.a) || !(d.flags & kDeclDefinition)) continue;
                defined = true;
                for (u32 child = d.first_child; child != 0; child = p->decls.data[child].next) {
                    if (p->decls.data[child].kind == DeclKind::Enumerator && p->decls.data[child].name == name.ident) has = true;
                }
            }
            if (!has) return 0;
            fail(e, Why::Constraint);
            return -1;
        }
        return 0;
    }
    u32 decl = 0;
    u32 inst = 0;
    Found found = lookup_in_class(s, c.a, c.d, name.ident, &decl, &inst, &why, 0);
    if (found == Found::No) return 0;
    if (found == Found::Unknown) {
        fail(e, why == Why::None ? Why::Constraint : why);
        return -1;
    }
    if (c.d != 0 && (s->insts.data[c.d].flags & kInstAmbiguous)) return 0;
    if (r.reserved & kRequirementNamed) return 1;
    if (p->decls.data[decl].kind == DeclKind::FunctionTemplate) return 0;
    // (A type is no expression.)
    if (p->decls.data[decl].kind == DeclKind::Class || p->decls.data[decl].kind == DeclKind::Enum || p->decls.data[decl].kind == DeclKind::Typedef) return 0;
    // (Private, or found in a base that may be: judged as an expression.)
    if (const u8 access = p->decls.data[decl].reserved & kDeclAccessMask; access == kDeclPrivate || access == kDeclProtected || tag_key(s, p->scopes.data[p->decls.data[decl].scope].owner) != c.a) {
        QualType unused = 0;
        if (requirement_expr(s, r.first, e->env, &unused) == 0) return 0;
    }
    if (p->decls.data[decl].kind == DeclKind::Function) {
        // (A member function that is not static is only called or has its address taken, and of several no one is meant.)
        // (One defined outside the class is there twice.)
        const QualType own = canonical(s, decl_type(s, decl, inst));
        bool several = false;
        for (u32 x = p->decls.data[decl].prev_named; x != 0 && !several; x = p->decls.data[x].prev_named) {
            const DeclKind other = p->decls.data[x].kind;
            several = p->decls.data[x].scope == p->decls.data[decl].scope && (other == DeclKind::FunctionTemplate || (other == DeclKind::Function && canonical(s, decl_type(s, x, inst)) != own));
        }
        if (several || !is_static_member(s, decl)) return 0;
    }
    if (r.op != 2 || r.ref == 0) return 1;
    // "{ e } -> C<A>": C<decltype((e)), A> must hold. The member's declared type says what
    // decltype((e)) is: a variable or field is an lvalue of it.
    DeclKind kind = p->decls.data[decl].kind;
    if (kind != DeclKind::Var && kind != DeclKind::Field) {
        fail(e, Why::Constraint);
        return -1;
    }
    QualType declared = decl_type(s, decl, inst);
    if (declared == 0 || is_unresolved(s, declared)) {
        fail(e, declared != 0 ? unresolved_why(s, declared) : Why::Constraint);
        return -1;
    }
    const Type dc = canonical_type(s, declared);
    QualType of_expression = dc.kind == TypeKind::LValueRef || dc.kind == TypeKind::RValueRef ? type_reference(s, dc.a, false)
                                                                                             : type_reference(s, canonical(s, declared), false);
    return type_constraint_holds(e, r, of_expression);
}

bool is_constexpr_function(const Sema* s, u32 fn);
bool local_object(Eval* e, QualType type, u32 init, Value* out, u32 depth);

// A local declared with a class template's name and "= init", "constexpr NumAndArray NA =
// filter(X, f);": the object init makes, when it is one of that template's specializations (a
// copy deduces the class it is, [over.match.class.deduct]). False, having set nothing, if not.
static bool placeholder_object(Eval* e, u32 decl, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    const NodeKind init_kind = p->nodes.data[d.init].kind;
    if (init_kind == NodeKind::InitList || init_kind == NodeKind::ParenInit) return false;
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr || sx->spec_end <= sx->spec_first) return false;
    u32 name_tok = sx->spec_end - 1;
    u32 named = name_tok < p->tok_ref.count && tok_at(s, name_tok).kind == Tok::Identifier ? p->tok_ref.data[name_tok] : 0;
    if (named == 0 || p->decls.data[named].kind != DeclKind::ClassTemplate) return false;
    Eval probe = *e;
    Value made = {};
    if (!eval(&probe, d.init, &made, depth + 1) || !is_record_value(s, made)) return false;
    const Type mc = canonical_type(s, made.type);
    if (mc.d == 0 || s->insts.data[mc.d].tmpl == 0 || template_key(s, s->insts.data[mc.d].tmpl) != template_key(s, named)) return false;
    e->why = probe.why;
    *out = made;
    return true;
}

// The lambda that initializes variable `var`, "auto Twice = [](int x) { return x * 2; };", as a value, if it captures nothing: whatever
// the variable is, nothing of it is read. False if it is initialized by anything else.
static bool lambda_of_variable(Sema* s, u32 var, u32 inst, Value* out) {
    const Parser* p = s->p;
    u32 init = p->decls.data[var].init;
    while (init != 0 && (p->nodes.data[init].kind == NodeKind::Paren ||
                         ((p->nodes.data[init].kind == NodeKind::InitList || p->nodes.data[init].kind == NodeKind::ParenInit) && p->nodes.data[init].first == p->nodes.data[init].last))) {
        init = p->nodes.data[init].first;
    }
    if (init == 0 || p->nodes.data[init].kind != NodeKind::Lambda) return false;
    const u32 captures = p->nodes.data[init].tok;
    if (!tok_is(s, captures, Tok::LSquare) || !tok_is(s, captures + 1, Tok::RSquare)) return false;
    *out = make_value(0, 64, true);
    out->type = type_closure(s, init, inst);
    return out->type != 0;
}

// An id-expression: an enumerator, a constant variable, a template value parameter, or a
// variable template's specialization.
bool eval_name(Eval* e, const Node& n, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 name_tok = n.tok;
    // A parameter or local of the function being evaluated.
    if (e->frame != nullptr && n.ref != 0) {
        for (u32 i = e->frame->count; i-- > 0;) {
            if (e->frame->decls[i] == n.ref) {
                // (A pointer to member given to the call, whose value is not held: only its
                // type, which deduced the template's arguments, is known.)
                const Value* held = referred(e, &e->frame->values[i]);
                if (held == nullptr || held->width == 0) return fail(e, Why::Call);
                if (held->width == kWidthUnknown) return fail(e, Why::Constant);
                *out = *held;
                return true;
            }
        }
    }
    if (named_concept(p, n.ref) != 0) return concept_id_value(e, n, out);
    u32 decl = 0;
    u32 inst = 0;
    if (!resolve_name(e, n, &decl, &inst)) return false;
    decl = value_decl(s, decl);
    for (u32 steps = 0; steps < 8; ++steps) {
        const Decl& d = p->decls.data[decl];
        switch (d.kind) {
            case DeclKind::TemplateValueParam: {
                TArg arg = {};
                if (!find_binding(s, e->env.inst, decl, &arg)) return fail(e, Why::Dependent);
                // An argument that could not be evaluated: for the reason it could not.
                if (arg.kind == ArgKind::Dependent && static_cast<Why>(arg.value) != Why::None) return fail(e, static_cast<Why>(arg.value));
                if (arg.kind != ArgKind::Value) return fail(e, Why::Dependent);
                if (arg.reserved == kArgUuid) return fail(e, Why::Constant);  // (an address: not held)
                if (arg.reserved == kArgSubobject) {
                    // An element or a member it refers to: as it was written. (Its address: not held.)
                    if (canonical_type(s, arg.type).kind == TypeKind::Pointer) return fail(e, Why::Constant);
                    const u64 written = s->targs.data[static_cast<u32>(arg.value) + 2].value;
                    const Env outer = e->env;
                    e->env = Env{static_cast<u32>(written >> 32), 0};
                    const bool read = eval(e, static_cast<u32>(written), out, depth + 1);
                    e->env = outer;
                    return read;
                }
                if (arg.reserved == kArgVariable) {
                    // A variable it refers to: that variable. (Its address: not held.)
                    if (canonical_type(s, arg.type).kind == TypeKind::Pointer) return fail(e, Why::Constant);
                    decl = static_cast<u32>(arg.value);
                    inst = static_cast<u32>(arg.value >> 32);
                    continue;
                }
                *out = value_of_arg(s, arg);
                if (e->cells != nullptr && arg.reserved == kArgFunction && arg.type != 0 && !is_unresolved(s, arg.type) && canonical_type(s, arg.type).kind == TypeKind::MemberPointer) {
                    out->type = canonical(s, arg.type) & ~kQualMask;  // (as function_value gives one)
                }
                return true;
            }
            case DeclKind::Enumerator:
            case DeclKind::Var: {
                Why why = Why::None;
                if (decl_value_any(s, decl, inst, out, &why)) {
                    // (A pointer to a member function only among an evaluation's objects, as function_value has it.)
                    return e->cells != nullptr || !member_function_value(s, *out) || fail(e, Why::Constant);
                }
                // (A constexpr local of a class, "constexpr auto Idx = std::integral_constant<size_t,
                // I>();": the object its initializer makes, where objects can be made.)
                if (d.kind == DeclKind::Var && d.init != 0 && e->cells != nullptr && p->scopes.data[d.scope].kind != ScopeKind::Namespace &&
                    p->scopes.data[d.scope].kind != ScopeKind::Class && is_constexpr_function(s, decl)) {
                    QualType type = decl_type(s, decl, e->env.inst);
                    if (type == 0 || is_unresolved(s, type)) type = expression_type(e, d.init, depth + 1);
                    if (type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Record) return local_object(e, type, d.init, out, depth + 1);
                    // (Of a class template's name, "constexpr NumAndArray NA = filter(...);": the
                    // object the initializer makes, of the class it is deduced to.)
                    if ((type == 0 || is_unresolved(s, type)) && placeholder_object(e, decl, out, depth)) return true;
                }
                // (An array whose elements are not known, "Buffer + 2": the address of its first is.)
                if (QualType whole = 0; d.kind == DeclKind::Var && e->cells != nullptr && opaque_array(s, decl, inst, out, &whole)) {
                    out->type = type_pointer(s, canonical(s, canonical_type(s, whole).a));
                    return true;
                }
                if (d.kind == DeclKind::Var && e->cells != nullptr && lambda_of_variable(s, decl, inst, out)) return true;
                return fail(e, why == Why::None ? Why::Constant : why);
            }
            case DeclKind::UsingDecl: {
                // "using Base::Rows;" where the base depends on the class's arguments: the base's
                // member in this instance, looked up among the instance's bases.
                u32 named = decl;
                u32 named_inst = inst;
                through_using(s, &named, &named_inst);
                if (named != decl) {
                    decl = value_decl(s, named);
                    inst = named_inst;
                    continue;
                }
                if (d.target == 0) return fail(e, Why::Dependent);
                decl = value_decl(s, d.target);
                bool outside = false;
                inst = owner_inst(s, decl, inst, &outside);
                if (outside) return fail(e, Why::Template);
                continue;
            }
            case DeclKind::VarTemplate: {
                u32 less = name_tok + 1;
                if (!tok_is(s, less, Tok::Less) || skip_template_args(s, less) == 0) return fail(e, Why::Constant);
                Temp temp = temp_begin(&s->scratch);
                Array<TArg> args = {};
                args.init(&s->scratch, 8);
                Why why = Why::None;
                bool ok = read_template_args(s, less, e->env, &args, &why) &&
                          variable_template_value(s, template_key(s, decl), inst, args.data, args.count, out, &why);
                temp_end(temp);
                if (ok) return true;
                // (A lambda, "constexpr auto Twice = [](T x) { return x * 2; };", is no number: it is read from the initializer.)
                temp = temp_begin(&s->scratch);
                args = {};
                args.init(&s->scratch, 8);
                u32 pattern = 0;
                u32 made = 0;
                Why other = Why::None;
                ok = e->cells != nullptr && read_template_args(s, less, e->env, &args, &other) &&
                     variable_template_instance(s, template_key(s, decl), inst, args.data, args.count, &pattern, &made, &other) && lambda_of_variable(s, pattern, made, out);
                temp_end(temp);
                return ok || fail(e, why == Why::None ? Why::Constant : why);
            }
            default: return fail(e, Why::Constant);
        }
    }
    (void)depth;
    return fail(e, Why::Constant);
}

// The packs a pack expansion "pattern..." opens: template parameter packs bound in the
// instance or for this reading, and function parameter packs held in the frame (one entry for
// each element, one after another, as fill_frame puts them).
struct Opened {
    u32 tmpl[8];
    u32 tmpl_count;
    u32 params[4];
    u32 param_at[4];
    u32 param_count;
    u32 count;  // elements in each
    u32 outer;  // Sema::const_pack_at before this element
};

// Opens the packs named from the first token of `pattern` to `end` (the "..."). False if there
// is none, or their lengths are not known or differ.
static bool open_packs(Eval* e, u32 pattern, u32 end, Opened* o) {
    Sema* s = e->s;
    const Parser* p = s->p;
    *o = {};
    if (pattern == 0) return false;
    u32 first = first_token(p, pattern, 0);
    u32 count = 0;
    bool known = find_packs(s, first, end, e->env, o->tmpl, 8, &o->tmpl_count, &count);
    if (!known && o->tmpl_count != 0) return false;
    bool have = o->tmpl_count != 0;
    // (With no frame, a noexcept condition's "(noexcept(a) && ...)": a function parameter pack
    // is bound by its type, element by element, as a template's is.)
    for (u32 tok = first; tok < end && e->frame == nullptr; ++tok) {
        u32 decl = tok_at(s, tok).kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
        if (decl == 0 || p->decls.data[decl].kind != DeclKind::Param || !(p->decls.data[decl].flags & kDeclPack)) continue;
        bool seen = false;
        for (u32 k = 0; k < o->tmpl_count; ++k) seen = seen || o->tmpl[k] == decl;
        if (seen) continue;
        u32 at = 0;
        u32 n = 0;
        u32 types = 0;
        if (!param_pack_range(s, decl, e->env.inst, &at, &n, &types)) {
            const DeclSyntax* sx = syntax_or_null(s, decl);
            u32 inner[8] = {};
            u32 found = 0;
            if (sx == nullptr || sx->spec_first >= sx->decl_end || !find_packs(s, sx->spec_first, sx->decl_end, e->env, inner, 8, &found, &n) || found == 0) continue;
        }
        if (o->tmpl_count == 8 || (have && n != count)) return false;
        o->tmpl[o->tmpl_count++] = decl;
        count = n;
        have = true;
    }
    for (u32 tok = first; tok < end && e->frame != nullptr; ++tok) {
        u32 decl = tok_at(s, tok).kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
        if (decl == 0 || p->decls.data[decl].kind != DeclKind::Param || !(p->decls.data[decl].flags & kDeclPack)) continue;
        bool seen = false;
        for (u32 k = 0; k < o->param_count; ++k) seen = seen || o->params[k] == decl;
        if (seen) continue;
        u32 at = 0;
        while (at < e->frame->count && e->frame->decls[at] != decl) ++at;
        u32 n = 0;
        while (at + n < e->frame->count && e->frame->decls[at + n] == decl) ++n;
        if (o->param_count == 4 || (have && n != count)) return false;
        o->params[o->param_count] = decl;
        o->param_at[o->param_count++] = at;
        count = n;
        have = true;
    }
    o->count = count;
    return have;
}

// The `index`th element of each pack, for one reading of the pattern; pack_step_end undoes it.
static bool pack_step_begin(Eval* e, Opened& o, u32 index) {
    if (o.param_count != 0 && e->frame->count + o.param_count > e->frame->cap) return false;
    if (o.tmpl_count != 0) pack_begin(e->s, o.tmpl, o.tmpl_count, e->env, index);
    o.outer = e->s->const_pack_at;
    e->s->const_pack_at = index + 1;
    for (u32 k = 0; k < o.param_count; ++k) {
        // (Found again by name after those before it: eval_name reads the frame from its end.)
        e->frame->decls[e->frame->count] = o.params[k];
        // (A number or a pointer: the element's place, which the pattern may write to.)
        const Value element = e->frame->values[o.param_at[k] + index];
        const bool held = element.width <= kWidthPlace || is_record_value(e->s, element) || is_closure_value(e->s, element);
        e->frame->values[e->frame->count] = held ? element : place_in_frame(e->frame, o.param_at[k] + index);
        ++e->frame->count;
    }
    return true;
}

static void pack_step_end(Eval* e, const Opened& o) {
    e->s->const_pack_at = o.outer;
    if (o.tmpl_count != 0) pack_end(e->s, o.tmpl_count);
    if (o.param_count != 0) e->frame->count -= o.param_count;
}

// (pack op ...) and (... op pack): the operand once for each element of its packs.
// (init op ... op pack) and (pack op ... op init): init, then the pattern once for each element
// of its packs, from the first for the first, from the last for the second.
bool eval_binary_fold(Eval* e, const Node& n, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Tok op = static_cast<Tok>(n.op);
    u32 close = skip_group(s, n.tok, p->toks.count);
    u32 second = first_token(p, n.last, 0);
    if (close == 0 || second <= n.tok + 1 || second >= close) return fail(e, Why::Constant);
    // The operand that names packs is the pattern (template parameter packs, or a function's
    // parameter pack held in the frame).
    Opened o = {};
    bool pack_first = open_packs(e, n.first, second, &o);
    if (!pack_first && !open_packs(e, n.last, close, &o)) return fail(e, Why::Dependent);
    u32 count = o.count;
    u32 pattern = pack_first ? n.first : n.last;
    Value acc = {};
    if (!eval(e, pack_first ? n.last : n.first, &acc, depth + 1)) return false;
    bool logical = op == Tok::AmpAmp || op == Tok::PipePipe;
    // (Over no elements the fold is the other operand as it is, of its own type.)
    if (logical && count != 0) acc = bool_value(s, is_true(s, acc));
    for (u32 k = 0; k < count; ++k) {
        // (A logical operator stops at the operand that decides it, which for "pack && ... &&
        // init" is the first element, so the elements are read from the first then too.)
        if (logical && is_true(s, acc) == (op == Tok::PipePipe) && !pack_first) break;
        u32 i = pack_first && !logical ? count - 1 - k : k;
        if (!pack_step_begin(e, o, i)) return fail(e, Why::Call);
        Value one = {};
        bool ok = eval(e, pattern, &one, depth + 1);
        pack_step_end(e, o);
        if (!ok) return false;
        if (logical) {
            bool truth = is_true(s, one);
            if (pack_first && truth == (op == Tok::PipePipe)) {
                *out = bool_value(s, truth);
                return true;
            }
            if (!pack_first) acc = bool_value(s, truth);
        } else if (op == Tok::Comma) {
            if (!pack_first) acc = one;
        } else if (!(pack_first ? apply_binary(s, op, one, acc, &acc) : apply_binary(s, op, acc, one, &acc))) {
            return fail(e, Why::Constant);
        }
    }
    *out = acc;
    return true;
}

bool eval_fold(Eval* e, const Node& n, Value* out, u32 depth) {
    Sema* s = e->s;
    if (n.first == 0) return fail(e, Why::Constant);
    if (n.first != n.last) return eval_binary_fold(e, n, out, depth);
    Tok op = static_cast<Tok>(n.op);
    u32 close = skip_group(s, n.tok, s->p->toks.count);
    u32 packs[8] = {};
    u32 found = 0;
    u32 count = 0;
    Opened o = {};
    bool opened = open_packs(e, n.first, close, &o);
    if (!opened && !find_packs(s, n.tok, close, e->env, packs, 8, &found, &count)) {
        // Packs that are all known and are not of one length: the expansion cannot be written.
        u32 length = 0;
        bool known = found != 0 && found <= 8;
        bool differ = false;
        for (u32 i = 0; i < found && known; ++i) {
            TArg arg = {};
            known = find_binding(s, e->env.inst, packs[i], &arg) && arg.kind == ArgKind::Pack;
            for (u32 k = 0; known && k < pack_count(arg); ++k) known = s->targs.data[pack_first(arg) + k].kind != ArgKind::Expansion;
            if (!known) break;
            if (i != 0 && pack_count(arg) != length) differ = true;
            length = pack_count(arg);
        }
        return fail(e, known && differ ? Why::Substitution : Why::Dependent);
    }
    if (opened) count = o.count;
    if (count == 0) {
        if (op == Tok::AmpAmp) {
            *out = bool_value(s, true);
            return true;
        }
        if (op == Tok::PipePipe) {
            *out = bool_value(s, false);
            return true;
        }
        return fail(e, Why::Substitution);
    }
    Value acc = {};
    for (u32 i = 0; i < count; ++i) {
        if (!pack_step_begin(e, o, i)) return fail(e, Why::Call);
        Value one = {};
        bool ok = eval(e, n.first, &one, depth + 1);
        pack_step_end(e, o);
        if (!ok) return false;
        // (A unary fold over one element is that element, of its own type: "(... && xs)" of one int is the int.)
        if ((op == Tok::AmpAmp || op == Tok::PipePipe) && count > 1) {
            bool truth = is_true(s, one);
            acc = bool_value(s, truth);
            if (truth == (op == Tok::PipePipe)) break;
        } else if (i == 0 || op == Tok::Comma) {
            acc = one;
        } else if (!apply_binary(s, op, acc, one, &acc)) {
            return fail(e, Why::Constant);
        }
    }
    *out = acc;
    return true;
}

// ---- calls of constexpr functions -----------------------------------------------------------
//
// A part of constant evaluation: functions whose bodies are returns, ifs, loops, and local
// variables and arrays of integer type that are assigned to, called with integers and with
// pointers into such arrays. Anything else (objects, references that are written through,
// pointers to anything but a local array) fails with Why::Call.

enum class Flow : u8 { Next, Return, Fail, Break, Continue };

// A value as the place it is stored in holds it: that place's width and signedness, and its
// type if it is a bool, an enum or a character.
Value stored_as(const Value& slot, const Value& v) {
    u64 bits = v.is_unsigned || v.width == 64 ? v.bits : static_cast<u64>(value_signed(v));
    const bool sized = slot.width != 0 && slot.width != kWidthUnknown;
    Value out = make_value(bits, sized ? slot.width : v.width, sized ? slot.is_unsigned : v.is_unsigned);
    out.type = slot.type;
    return out;
}

// ---- objects ---------------------------------------------------------------------------------
//
// An object of a class is a block of cells like an array's: a cell holding how many slots it
// has (and its type), then one slot for each scalar in it, its bases' first and then its
// fields', with arrays and members of class type spread out. The object's Value has `object`
// the block, `bits` the slot it starts at and `type` the class. A pointer into an array member
// is a pointer into the block.

// A lambda's closure: its type, and if it captures something, the block in the cells where what
// it captured is kept (lambda_value).
bool is_closure_value(const Sema* s, const Value& v) { return v.type != 0 && !is_unresolved(s, v.type) && canonical_type(s, v.type).kind == TypeKind::Closure; }

// (An object of a class, or a vector, "__m128", which the evaluator holds as its elements.)
bool is_record_value(const Sema* s, const Value& v) {
    if (v.object == 0 || v.type == 0 || is_unresolved(s, v.type)) return false;
    TypeKind kind = canonical_type(s, v.type).kind;
    return kind == TypeKind::Record || kind == TypeKind::Vector;
}

// How many elements a vector type holds (`c` canonical, of kind Vector); 0 if that is not known.
u32 vector_lanes(Sema* s, const Type& c) {
    u64 each = 0;
    u32 align = 0;
    Why why = Why::None;
    if (!sema_size_align(s, c.a, &each, &align, &why) || each == 0 || c.b % each != 0 || c.b / each > 64) return 0;
    return static_cast<u32>(c.b / each);
}

// The slots of the block a pointer or an object is in, and in *length how many. Null if there
// is no such block here.
Value* block_slots(Eval* e, u32 object, u64* length) {
    Sema* s = e->s;
    if (object == 0) return nullptr;
    if (object & kValuePersist) {
        u32 base = (object & ~kValuePersist) - 1;
        if (base >= s->const_cells.count) return nullptr;
        *length = s->const_cells.data[base].bits;
        return s->const_cells.data + base + 1;
    }
    if (e->cells == nullptr || (object > e->cells->count && !(object > e->cells->cap && object < e->cells->end))) return nullptr;
    if (object > e->cells->cap && e->cells->data[object - 1].object == kHeapGone) {
        e->cells->misused = true;  // (read or written after "delete")
        return nullptr;
    }
    *length = e->cells->data[object - 1].bits;
    return e->cells->data + object;
}

bool is_persistent_slot(const Sema* s, const Value* slot) {
    return s->const_cells.count != 0 && slot >= s->const_cells.data && slot < s->const_cells.data + s->const_cells.count;
}

// How many slots an object of type `t` takes: one for a scalar, the elements' for an array, and
// for a class its bases' and then its fields'. 0 if that is not known here (an incomplete class,
// one with virtual bases, an anonymous member).
// The type of member `field` of a class laid out as `layout`: its declared type, or for an
// unnamed struct or union in it ("union { struct { float R, G, B, A; }; float RGBA[4]; }" of
// FLinearColor), that class. 0 for anything else.
static QualType member_type(Sema* s, const RecordLayout* layout, u32 field) {
    const Decl& d = s->p->decls.data[field];
    if (d.kind == DeclKind::Field) return decl_type(s, field, layout->inst);
    if (d.kind == DeclKind::Class && d.name == 0) return type_record(s, tag_key(s, field), layout->inst);
    return 0;
}

u32 slot_count(Sema* s, QualType t, u32 depth);

}  // namespace

// How many slots the members of union `layout` share, each from the first on. The slot after them holds the number of the member the
// union has, among its fields: 0, its first, where nothing says another. 0 slots if no member can be held.
u32 union_slots(Sema* s, const RecordLayout* layout, u32 depth) {
    const RecordLayout own = *layout;  // (laying out a member's class may move the layouts)
    u32 most = 0;
    for (u32 i = 0; i < own.field_count; ++i) {
        const QualType type = member_type(s, &own, s->field_decls.data[own.first_field + i]);
        const u32 slots = type != 0 ? slot_count(s, type, depth + 1) : 0;
        if (slots > most) most = slots;
    }
    return most;
}

namespace {

// The unions a member is in, the unnamed ones of a class among them, as field_slot goes through them: for each, where the slot is that
// says which member it has, the member that has to be, and how many slots the members share (they are before that slot).
struct UnionsAround {
    u32 told_at[4];
    u32 member[4];
    u32 shared[4];
    u32 count;
};
UC_ASSERT_PLAIN_DATA(UnionsAround);

u32 slot_count(Sema* s, QualType t, u32 depth) {
    if (t == 0 || depth > 16 || is_unresolved(s, t)) return 0;
    const Type c = canonical_type(s, t);
    switch (c.kind) {
        case TypeKind::Builtin:
        case TypeKind::Enum:
        case TypeKind::Pointer:
        case TypeKind::MemberPointer:
        case TypeKind::LValueRef:  // (a member that is a reference: a pointer to what it is bound to)
        case TypeKind::RValueRef:
            return 1;
        case TypeKind::Array: {
            if (c.flags & kTypeIncomplete) return 0;
            u64 total = u64{slot_count(s, c.a, depth + 1)} * c.b;
            return total > 1u << 20 ? 0 : static_cast<u32>(total);
        }
        case TypeKind::Vector: return vector_lanes(s, c);  // (its elements are numbers: a slot each)
        case TypeKind::Record: {
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
            if (layout == nullptr || layout->vbase_count != 0) return 0;
            if (layout->flags & kLayoutUnion) {
                // A union holds one member at a time: as many slots as the one that takes the most, and one
                // that says which member it is, the last (see union_slots). (An empty union: one slot.)
                if (layout->field_count == 0) return 1;
                const u32 most = union_slots(s, layout, depth);
                return most == 0 || most >= 1u << 20 ? 0 : most + 1;
            }
            u64 total = 0;
            for (u32 i = 0; i < layout->base_count; ++i) {
                const BasePlace b = s->bases.data[layout->first_base + i];
                u32 n = slot_count(s, type_record(s, b.decl, b.inst), depth + 1);
                if (n == 0) return 0;
                total += n;
            }
            for (u32 i = 0; i < layout->field_count; ++i) {
                QualType ft = member_type(s, layout, s->field_decls.data[layout->first_field + i]);
                u32 n = ft != 0 ? slot_count(s, ft, depth + 1) : 0;
                if (n == 0) return 0;
                total += n;
            }
            if (total == 0) return 1;  // (an empty class: one slot, which nothing reads)
            return total > 1u << 20 ? 0 : static_cast<u32>(total);
        }
        default: return 0;
    }
}

// Where field `field` is among the slots of an object of class type `record`, and its type.
// Looked for in the class's own fields, then in its bases'. *unions, if not null, is given the unions it is in.
static bool field_slot(Sema* s, QualType record, u32 field, u32* at, QualType* type, u32 depth, UnionsAround* unions = nullptr) {
    const Type c = canonical_type(s, record);
    Why why = Why::None;
    const RecordLayout* layout = c.kind == TypeKind::Record && depth < 16 ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || layout->vbase_count != 0) return false;
    if (layout->flags & kLayoutUnion) {
        // (Every member's slots begin where the union's do. Or those of an unnamed struct's or union's, its members'.)
        const RecordLayout own = *layout;
        for (u32 i = 0; i < own.field_count; ++i) {
            const u32 f = s->field_decls.data[own.first_field + i];
            const QualType ft = f == field || s->p->decls.data[f].kind == DeclKind::Class ? member_type(s, &own, f) : 0;
            if (ft == 0 || slot_count(s, ft, depth + 1) == 0) {
                if (f == field) return false;
                continue;
            }
            *at = 0;
            if (f == field) *type = ft;
            else if (!field_slot(s, ft, field, at, type, depth + 1, unions)) continue;
            if (unions != nullptr) {
                if (unions->count == 4) return false;
                unions->shared[unions->count] = union_slots(s, &own, depth);
                unions->told_at[unions->count] = unions->shared[unions->count];
                unions->member[unions->count++] = i;
            }
            return true;
        }
        return false;
    }
    u32 offset = 0;
    u32 base_slots[16] = {};
    for (u32 i = 0; i < layout->base_count && i < 16; ++i) {
        const BasePlace b = s->bases.data[layout->first_base + i];
        base_slots[i] = offset;
        offset += slot_count(s, type_record(s, b.decl, b.inst), depth + 1);
    }
    for (u32 i = 0; i < layout->field_count; ++i) {
        u32 f = s->field_decls.data[layout->first_field + i];
        QualType ft = member_type(s, layout, f);
        if (f == field) {
            *at = offset;
            *type = ft;
            return true;
        }
        // (A member of an unnamed struct or union in it: in that one's slots.)
        u32 inner = 0;
        const u32 around = unions != nullptr ? unions->count : 0;
        if (s->p->decls.data[f].kind == DeclKind::Class && ft != 0 && field_slot(s, ft, field, &inner, type, depth + 1, unions)) {
            for (u32 k = around; unions != nullptr && k < unions->count; ++k) unions->told_at[k] += offset;
            *at = offset + inner;
            return true;
        }
        offset += slot_count(s, ft, depth + 1);
    }
    for (u32 i = 0; i < layout->base_count && i < 16; ++i) {
        const BasePlace b = s->bases.data[layout->first_base + i];
        u32 inner = 0;
        const u32 around = unions != nullptr ? unions->count : 0;
        if (field_slot(s, type_record(s, b.decl, b.inst), field, &inner, type, depth + 1, unions)) {
            for (u32 k = around; unions != nullptr && k < unions->count; ++k) unions->told_at[k] += base_slots[i];
            *at = base_slots[i] + inner;
            return true;
        }
    }
    return false;
}

// A block of `length` zero slots for an object of type `type`, among the call's cells.
bool new_block(Eval* e, QualType type, u32 length, Value* out) {
    Cells* cells = e->cells;
    if (cells == nullptr || length == 0 || u64{cells->count} + length + 1 > cells->cap || (type != 0 && !note_object(e, type, cells->count + 1))) return false;
    u32 base = cells->count;
    std::memset(static_cast<void*>(cells->data + base), 0, (u64{length} + 1) * sizeof(Value));
    cells->data[base] = make_value(length, 64, true);
    cells->data[base].type = type;
    cells->count += length + 1;
    *out = make_value(0, 64, true);
    out->object = base + 1;
    out->type = type;
    return true;
}

static bool in_use(Eval* e, u32 object, u64 at, QualType wanted, bool make);

static void object_contents(Sema* s, Value* v);

// `length` slots from where `from` is to where `to` is.
static bool copy_slots(Eval* e, u32 length, const Value& given, const Value& to) {
    Value from = given;
    object_contents(e->s, &from);
    u64 have_from = 0;
    u64 have_to = 0;
    const Value* source = block_slots(e, from.object, &have_from);
    Value* target = block_slots(e, to.object, &have_to);
    if (source == nullptr || target == nullptr || from.bits + length > have_from || to.bits + length > have_to) return false;
    for (u32 i = 0; i < length; ++i) target[to.bits + i] = source[from.bits + i];
    return true;
}

// The slots of object `from`, of class (or vector) `type`, put where `to` is. (An object of a class with a
// copy constructor of its own is only ever moved so, just made: what points into it, as a short string's
// pointer to its characters does, points into it where it is now.)
static bool move_slots(Eval* e, QualType type, const Value& from, const Value& to) {
    Sema* s = e->s;
    const u32 length = slot_count(s, type, 0);
    if (!copy_slots(e, length, from, to)) return false;
    const bool moved = living_moved(e, from, to);
    if (!moved && !copies_by_constructor(s, type)) return true;
    u64 have = 0;
    Value* target = block_slots(e, to.object, &have) + to.bits;
    for (u32 i = 0; i < length; ++i) {
        if (target[i].object != from.object || target[i].bits < from.bits || target[i].bits > from.bits + length) continue;
        target[i].object = to.object;
        target[i].bits += to.bits - from.bits;
    }
    // (Nothing is where it was: what still points there reads no value.)
    Value* source = moved ? block_slots(e, from.object, &have) + from.bits : nullptr;
    for (u32 i = 0; moved && i < length; ++i) source[i] = unknown_value();
    return true;
}

// A copy of an object, in a block of its own among the call's cells.
// (`named`: one of its own beside the first. Else a temporary is the copy itself.)
bool copy_object(Eval* e, const Value& given, Value* out, bool named = false) {
    Sema* s = e->s;
    Value from = given;  // (`out` may be `given`)
    object_contents(s, &from);
    u32 length = slot_count(s, from.type, 0);
    u64 have = 0;
    if (length == 0 || block_slots(e, from.object, &have) == nullptr || from.bits + length > have) return false;
    if (named && !in_use(e, from.object, from.bits, from.type, false)) return false;
    // (Not one made before this evaluation with a member declared mutable: reading that member
    // is no constant, so "const FLazyName EditorName = IMetasoundEditorModule::ModuleName;" is
    // made when the program starts, as clang makes it.)
    if ((from.object & kValuePersist) && has_mutable_member(s, from.type, 0)) return false;
    if (!new_block(e, canonical(s, from.type) & ~kQualMask, length, out)) return false;
    if (named && e->cells->living_count != 0) {
        Living* entry = living_at(e->cells, from, 0);
        const u32 state = entry != nullptr ? entry->state : 0;
        if (entry != nullptr) entry->state = kLivingNamed;
        const bool copied = move_slots(e, from.type, from, *out);
        if (entry != nullptr) entry->state = state;
        return copied;
    }
    return move_slots(e, from.type, from, *out);
}

static bool copy_closure(Eval* e, Value* v, u8 category);
bool construct(Eval* e, QualType type, const Value* args, const Expr* typed, u32 argc, Value* out, u32 depth);
bool writes_through(Sema* s, QualType pt);
Expr value_expr(Sema* s, const Value& v);
static bool names_lvalue(const Parser* p, u32 node);
static bool member_leaves(Sema* s, const RecordLayout* layout, u32* out, u32* insts, u32 cap, u32* count, u32 depth, u32 body, u64* stand_ins);
static QualType innermost_element(Sema* s, QualType element_type);
bool fill_slots(Eval* e, QualType type, u32 object, u32 at, u32* item, bool own_list, u32 depth);

// The same from the whole list `list` (0 where none is written), whose first initializer is *item.
static bool fill_slots_of(Eval* e, QualType type, u32 object, u32 at, u32 list, u32* item, u32 depth) {
    const u32 around = e->braces;
    // (A class that is no aggregate is made by its constructor.)
    const bool filled = canonical_type(e->s, type).kind != TypeKind::Record || class_is_aggregate(e->s, type);
    e->braces = filled && list != 0 && e->s->p->nodes.data[list].kind == NodeKind::InitList ? list : 0;
    const bool ok = fill_slots(e, type, object, at, item, true, depth);
    e->braces = around;
    return ok;
}

// Whether it matters which object of class `type` one is: a class with a copy or a move constructor of its own, or a destructor.
static bool has_own_life(Sema* s, QualType type) { return copies_by_constructor(s, type) || !ends_trivially(s, type); }

// Beside an object's category: named const.
enum : u8 { kNamedConst = 4 };

static u8 category_of(const Expr& x) {
    return x.category == kPrvalue ? u8{kPrvalue} : static_cast<u8>(x.category | ((x.type & kQualConst) ? u32{kNamedConst} : 0u));
}

// How expression `node`, of value `v`, names the object it gives, where that object's class has a copy or a
// move constructor of its own: kLvalue or kXvalue, and kNamedConst. kPrvalue for one that names none, and
// for any other class. (A mutable lambda's closure too: a copy of it has copies of what it captured.)
static u8 object_category(Eval* e, u32 node, const Value& v) {
    Sema* s = e->s;
    const bool closure = is_closure_value(s, v) && v.object != 0 && lambda_is_mutable(s, canonical_type(s, v.type).a);
    if (node == 0 || (!closure && (!is_record_value(s, v) || !has_own_life(s, v.type)))) return kPrvalue;
    bool invalid = false;
    const Expr x = unevaluated_expr(s, node, e->env, &invalid);
    if (x.type != 0 && !invalid) return category_of(x);
    return names_lvalue(s->p, node) ? kLvalue : kPrvalue;
}

// value_expr, with the category expression `node` has if the value is an object of such a class.
static Expr object_expr(Eval* e, u32 node, const Value& v) {
    Expr x = value_expr(e->s, v);
    if (is_record_value(e->s, v) && has_own_life(e->s, v.type)) {
        const u8 category = object_category(e, node, v);
        x.category = category & ~kNamedConst;
        if (category & kNamedConst) x.type |= kQualConst;
    }
    return x;
}

// How the argument that `place`, of Eval::arg_places, tells of names an object.
static u8 category_given(const Value& place) { return place.width == kWidthNamedObject ? static_cast<u8>(place.bits) : u8{kPrvalue}; }

// The object of class `type` that copying `given`, named as `category` says, gives: made by the class's
// constructor where it has one of its own, else its slots copied.
static bool copy_constructed(Eval* e, QualType type, const Value& given, u8 category, Value* out, u32 depth) {
    Sema* s = e->s;
    if (category == kPrvalue || !copies_by_constructor(s, type)) return copy_object(e, given, out, category != kPrvalue);
    const Value from = given;  // (`out` may be `given`)
    Expr typed = {};
    typed.type = from.type | ((category & kNamedConst) ? u32{kQualConst} : 0u);
    typed.category = category & ~kNamedConst;
    return construct(e, canonical(s, type) & ~kQualMask, &from, &typed, 1, out, depth + 1);
}

static void part_of_base(Sema* s, QualType base, Value* object);

// The part of object `v`, which expression `node` gives, that is of the expression's type: "auto a = r;" of an "A& r" that names an
// object of a class derived from A is that object's A.
static Value named_part(Eval* e, u32 node, const Value& v) {
    Sema* s = e->s;
    const Type c = canonical_type(s, v.type);
    Why why = Why::None;
    const RecordLayout* layout = node != 0 && c.kind == TypeKind::Record ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || layout->base_count == 0) return v;
    bool invalid = false;
    const Expr x = unevaluated_expr(s, node, e->env, &invalid);
    Value part = v;
    if (x.type != 0 && !invalid && canonical_type(s, x.type).kind == TypeKind::Record) part_of_base(s, canonical(s, x.type) & ~kQualMask, &part);
    return part;
}

// An object from initializer `node`, whose value `v` is one of the class itself.
static bool object_from(Eval* e, u32 node, const Value& v, Value* out, u32 depth) {
    const Value part = named_part(e, node, v);
    return copy_constructed(e, part.type, part, object_category(e, node, part), out, depth);
}

static bool assign_part(Eval* e, QualType type, const Value& from, u8 category, const Value& to, u32 depth);

// A copy of object `from`, of class `type`, by the constructor the class has without writing one: its bases
// and its members, those whose class has a constructor of its own by that.
static bool copy_part(Eval* e, QualType type, const Value& from, u8 category, const Value& to, u32 depth) {
    Sema* s = e->s;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Array) {
        const u32 each = slot_count(s, c.a, 0);
        for (u32 i = 0; i < c.b; ++i) {
            Value one = from;
            Value place = to;
            one.bits += u64{i} * each;
            place.bits += u64{i} * each;
            if (!copy_part(e, c.a, one, category, place, depth + 1)) return false;
        }
        return true;
    }
    Value one = from;
    one.type = canonical(s, type) & ~kQualMask;
    Value made = {};
    return copy_constructed(e, type, one, category, &made, depth) && move_slots(e, type, made, to);
}

// What a class's own copy constructor or, `assigns`, its own assignment does with each of its bases and
// members, of object `from`: theirs. Those that have none, and hold only slots, are copied already or, of
// an assignment, copied here.
static bool each_part(Eval* e, QualType type, const Value& from, u8 category, const Value& to, bool assigns, u32 depth) {
    Sema* s = e->s;
    const Type c = canonical_type(s, type);
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    u32 leaves[64];  // plain-data-ok: filled below up to `count`
    u32 insts[64];   // plain-data-ok: filled below up to `count`
    u32 count = 0;
    if (layout == nullptr || layout->vbase_count != 0 || !member_leaves(s, layout, leaves, insts, 64, &count, 0, 0, nullptr)) return false;
    u32 at = 0;
    for (u32 i = 0; i < layout->base_count + count; ++i) {
        const bool is_base = i < layout->base_count;
        const u32 field = is_base ? 0 : leaves[i - layout->base_count];
        const BasePlace b = is_base ? s->bases.data[layout->first_base + i] : BasePlace{};
        const QualType held = is_base ? type_record(s, b.decl, b.inst) : decl_type(s, field, insts[i - layout->base_count]);
        if (held == 0 || is_unresolved(s, held)) return false;
        u32 slot = at;
        QualType slot_type = 0;
        const u32 slots = slot_count(s, held, 0);
        if (is_base) at += slots;
        UnionsAround unions = {};
        if (!is_base && !field_slot(s, canonical(s, type) & ~kQualMask, field, &slot, &slot_type, 0, &unions)) return false;
        for (u32 k = 0; assigns && k < unions.count; ++k) {
            Value told = from;
            Value place = to;
            told.bits += unions.told_at[k];
            place.bits += unions.told_at[k];
            if (!copy_slots(e, 1, told, place)) return false;
        }
        const QualType element = innermost_element(s, held);
        Value part = from;
        Value place = to;
        part.bits += slot;
        place.bits += slot;
        if (slots != 0 && (assigns ? assigns_by_operator(s, element) : copies_by_constructor(s, element))) {
            if (assigns ? !assign_part(e, held, part, category, place, depth + 1) : !copy_part(e, held, part, category, place, depth + 1)) return false;
        } else if (assigns && !copy_slots(e, slots, part, place)) {
            return false;
        }
    }
    return true;
}

static bool copy_members(Eval* e, QualType type, const Value& from, u8 category, Value* out, u32 depth) {
    return copy_object(e, from, out, true) && each_part(e, type, from, category, *out, false, depth);
}

// Parameter `v`, declared of type `type`, where that is a class by value that is not const: an
// object of its own among the call's cells, so that what the body does to it is not done to the
// argument. `category` is how the argument names the object (object_category).
static bool own_parameter(Eval* e, QualType type, Value* v, u8 category, u32 depth) {
    Sema* s = e->s;
    if (type == 0 || is_unresolved(s, type)) return true;
    const QualType declared = canonical(s, type);
    if (is_closure_value(s, *v)) return canonical_type(s, declared).kind != TypeKind::Closure || copy_closure(e, v, category);
    if (!is_record_value(s, *v)) return true;
    if (canonical_type(s, declared).kind == TypeKind::Record) object_contents(s, v);
    if (category != kPrvalue && canonical_type(s, declared).kind == TypeKind::Record && copies_by_constructor(s, declared)) {
        return copy_constructed(e, declared, *v, category, v, depth);
    }
    if (((qt_quals(declared) & kQualConst) != 0 && ends_trivially(s, declared)) || canonical_type(s, declared).kind != TypeKind::Record) return true;
    return slot_count(s, v->type, 0) == 0 || copy_object(e, *v, v, category != kPrvalue);
}

// The object `slots` hold, kept in Sema::const_cells for as long as sema runs: one already there
// with the same type and slots, or a new one. 0 if a slot points into a call's cells.
u32 persist_block(Sema* s, QualType type, const Value* slots, u32 length) {
    for (u32 i = 0; i < length; ++i) {
        if (slots[i].width == kWidthPlace || (slots[i].object != 0 && !(slots[i].object & kValuePersist))) return 0;
    }
    Array<Value>& cells = s->const_cells;
    // (Found by a hash of what is compared: no two of these blocks are the same.)
    u64 key = hash_u64((u64{type} << 32) | length);
    for (u32 i = 0; i < length; ++i) {
        // (A zero's type and width are left out: one never written has neither.)
        const bool zero = slots[i].bits == 0 && slots[i].object == 0;
        key = hash_u64(key ^ slots[i].bits) ^ hash_u64(zero ? 0 : (u64{slots[i].object} << 32 | u64{slots[i].type}) ^ (u64{slots[i].width} << 56));
    }
    if (key == ~0ull) key = 0;
    u32* head_of = s->const_blocks.find(key);
    for (u32 b = head_of != nullptr ? *head_of : 0; b != 0; b = s->const_block_list.data[b - 1].next) {
        u32 at = s->const_block_list.data[b - 1].at;
        if (cells.data[at].bits != length || cells.data[at].type != type) continue;
        bool same = true;
        for (u32 i = 0; i < length && same; ++i) {
            const Value& a = cells.data[at + 1 + i];
            // (A member zero-filled, never written, is the same as one written zero: "P{}" and "P{0, 0}".)
            const bool unwritten = a.bits == 0 && a.object == 0 && ((a.width == 0 && a.type == 0) || (slots[i].width == 0 && slots[i].type == 0));
            same = a.bits == slots[i].bits && a.object == slots[i].object && ((a.width == slots[i].width && a.type == slots[i].type) || unwritten);
        }
        if (same) {
            for (u32 i = 0; i < length; ++i) {
                if (cells.data[at + 1 + i].width == 0 && cells.data[at + 1 + i].type == 0) cells.data[at + 1 + i] = slots[i];
            }
            return (at + 1) | kValuePersist;
        }
    }
    u32 base = cells.count;
    Value head = make_value(length, 64, true);
    head.type = type;
    cells.push(head);
    for (u32 i = 0; i < length; ++i) cells.push(slots[i]);
    ConstBlock block = {};
    block.at = base;
    block.next = head_of != nullptr ? *head_of : 0;
    s->const_block_list.push(block);
    s->const_blocks.put(key, s->const_block_list.count);
    return (base + 1) | kValuePersist;
}

// The same for the storage of array variable `decl` (of static storage, in no template's
// instance): a block of its own, which a pointer into is its address ("MakeArrayView(Params)"
// kept as a pointer to Params, not to a copy). The one block for it, if it has one already.
u32 persist_variable_block(Sema* s, u32 decl, QualType type, const Value* slots, u32 length) {
    for (u32 i = 0; i < length; ++i) {
        if (slots[i].width == kWidthPlace || (slots[i].object != 0 && !(slots[i].object & kValuePersist))) return 0;
    }
    Array<Value>& cells = s->const_cells;
    bool added = false;
    u32* known = s->const_variable_blocks.find_or_add(decl, cells.count + 1, &added);
    if (!added) return *known | kValuePersist;
    u32 base = cells.count;
    Value head = make_value(length, kHeadVariable, true);
    head.type = type;
    head.object = decl;
    cells.push(head);
    for (u32 i = 0; i < length; ++i) cells.push(slots[i]);
    return (base + 1) | kValuePersist;
}

// Whether `object` is the block of a variable whose contents are not known (variable_address):
// a pointer into it holds a byte offset in its `bits`, not a slot's, and nothing is read
// through it.
static bool opaque_variable_block(const Sema* s, u32 object) {
    if (!(object & kValuePersist)) return false;
    u32 base = (object & ~kValuePersist) - 1;
    if (base >= s->const_cells.count) return false;
    const Value head = s->const_cells.data[base];
    return head.width == kHeadVariable && head.bits == 0;
}

// Whether `object` is the block of a variable (persist_variable_block), a pointer into which is that variable's address.
static bool variable_block(const Sema* s, u32 object) {
    if (!(object & kValuePersist)) return false;
    const u32 base = (object & ~kValuePersist) - 1;
    return base < s->const_cells.count && s->const_cells.data[base].width == kHeadVariable;
}

// Whether array variable `decl` in `inst` has storage of its own a constant may point into: of
// a namespace or a class's static member, in no template's instance, and not one each thread has.
static bool addressable_array_var(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    if (inst != 0 || decl == 0 || p->decls.data[decl].kind != DeclKind::Var || (p->decls.data[decl].flags & (kDeclTemplated | kDeclLocal))) return false;
    ScopeKind where = p->scopes.data[p->decls.data[decl].scope].kind;
    if (where != ScopeKind::Namespace && where != ScopeKind::Class) return false;
    const DeclSyntax* syntax = syntax_or_null(s, decl);
    for (u32 t = syntax != nullptr ? syntax->spec_first : 0; syntax != nullptr && t < syntax->spec_end; ++t) {
        if (kw_at(s, t) == Kw::thread_local_) return false;
    }
    return true;
}

// Whether `decl` is a static variable of the function the evaluated expression is written in, whose address the generator can write. (What is
// in one that is const may be known: not asked for those.)
static bool own_static(const Eval* e, u32 decl) {
    const Parser* p = e->s->p;
    if (e->cells == nullptr || !e->cells->for_image || e->frame != nullptr || decl == 0) return false;
    const Decl& d = p->decls.data[decl];
    return d.kind == DeclKind::Var && (d.flags & kDeclLocal) && has_specifier(e->s, decl, Kw::static_) && !has_specifier(e->s, decl, Kw::thread_local_);
}

// A name of an array variable of static storage whose elements are not known here ("static
// FTestPair StaticPaths[] = {...};", not const): a pointer to its first element, into a block
// of the variable's own that holds nothing (see opaque_variable_block), and in *whole its type.
// False if `node` names no such array.
static bool opaque_array_name(Eval* e, u32 node, Value* out, QualType* whole) {
    Sema* s = e->s;
    const Parser* p = s->p;
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Name || p->nodes.data[node].ref == 0) return false;
    u32 decl = 0;
    u32 inst = 0;
    Eval probe = *e;
    if (!resolve_name(&probe, p->nodes.data[node], &decl, &inst)) return false;
    return opaque_array(s, value_decl(s, decl), inst, out, whole);
}

// The same of variable `decl`, in instance `inst` of its class.
static bool opaque_array(Sema* s, u32 decl, u32 inst, Value* out, QualType* whole) {
    if (!addressable_array_var(s, decl, inst)) return false;
    QualType type = decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Array || (c.flags & kTypeIncomplete) || is_unresolved(s, c.a)) return false;
    if (qt_quals(canonical(s, c.a)) & kQualConst) {
        // (A const one that is not constexpr, whose value was asked for and is not held: "static const int Table[3] = {1, 2, 3};".)
        Value held = {};
        Why why = Why::None;
        if (has_specifier(s, decl, Kw::constexpr_) || decl_value_any(s, decl, inst, &held, &why) || why != Why::Constant) return false;
    }
    // (One whose elements the evaluator holds has a block of them: not this.)
    u32 at = persist_variable_block(s, decl, canonical(s, type) & ~kQualMask, nullptr, 0);
    if (at == 0 || !opaque_variable_block(s, at)) return false;
    *out = make_value(0, 64, true);
    out->object = at;
    // (Of the array's type, as one a call returns a reference to is: a template's parameter
    // "T&&" deduces it, "Forward<R>(Other)" of TArrayView's constructor.)
    out->type = canonical(s, type) & ~kQualMask;
    *whole = type;
    return true;
}

// Whether what pointer `v` points into is there still when the cells from `at` on are given back.
static bool outlives(const Eval* e, const Value& v, u32 at) { return (v.object & kValuePersist) || v.object <= at || v.object > e->cells->cap; }

// The elements of an array of numbers, from its braces "{a, b}", or "{sizeof(Ts)...}" and
// "{TSize<Ts>...}" with one element for each of the pack's: pushed onto e->cells, converted to
// `element`, and in *length how many.
bool array_elements(Eval* e, const Node& in, QualType element_type, u64* length, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Cells* cells = e->cells;
    if (in.kind != NodeKind::InitList || cells == nullptr) return false;
    const bool to_pointer = e->frame != nullptr && !is_unresolved(s, element_type) && canonical_type(s, element_type).kind == TypeKind::Pointer;
    for (u32 child = in.first; child != 0; child = p->nodes.data[child].next) {
        const Node c = p->nodes.data[child];
        u32 pattern = child;
        Opened o = {};
        u32 count = 1;
        if (c.kind == NodeKind::Pack) {
            // The packs named between the pattern's first token and the "...".
            pattern = c.first;
            if (!open_packs(e, pattern, c.tok, &o)) return false;
            count = o.count;
        }
        for (u32 i = 0; i < count; ++i) {
            Value element = {};
            const u32 at = cells->count;
            if (c.kind == NodeKind::Pack && !pack_step_begin(e, o, i)) return false;
            bool ok = eval(e, pattern, &element, depth + 1);
            if (c.kind == NodeKind::Pack) pack_step_end(e, o);
            if (ok && !is_unresolved(s, element_type)) {
                const Value given = element;
                if (!to_pointer || given.object == 0 || is_record_value(s, given)) ok = scalar_value(e, given, pattern, element_type, false, &element, depth + 1);
                else ok = pointer_as(e, pattern, element_type, &element, depth);
            }
            if (!ok || (element.object != 0 && !(to_pointer && outlives(e, element, at)))) return false;
            cells_cut(cells, at);  // (the objects made for it, "N{4, 1}.a", are gone: the elements are one after another)
            if (at >= cells->cap) return false;
            cells->data[cells->count++] = element;
            ++*length;
        }
    }
    return true;
}

// The numbers an array of type `element_type`[] is made of: its innermost elements' type.
static QualType innermost_element(Sema* s, QualType element_type) {
    while (canonical_type(s, element_type).kind == TypeKind::Array) element_type = canonical_type(s, element_type).a;
    return element_type;
}

// Whether an array of `element` (or of arrays of it) holds objects of classes, pointers or pointers to members.
static bool holds_objects_or_pointers(Sema* s, QualType element) {
    const TypeKind kind = canonical_type(s, innermost_element(s, element)).kind;
    return kind == TypeKind::Record || kind == TypeKind::Pointer || kind == TypeKind::MemberPointer;
}

// The elements of an array of `element_type` from braces `in`, into e's cells one after another:
// numbers as array_elements has them, or rows that are arrays of numbers themselves, each in
// braces of its own and as many numbers as its bound (the rest zero). *length is how many rows.
static bool array_rows(Eval* e, const Node& in, QualType element_type, u64* length) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Type row = canonical_type(s, element_type);
    if (row.kind != TypeKind::Array) return array_elements(e, in, element_type, length, 1);
    if (in.kind != NodeKind::InitList) return false;
    for (u32 child = in.first; child != 0; child = p->nodes.data[child].next) {
        const Node c = p->nodes.data[child];
        u64 inner = 0;
        if (c.kind != NodeKind::InitList || !array_rows(e, c, row.a, &inner) || inner > row.b) return false;
        u64 stride = slot_count(s, row.a, 0);
        bool ok = true;
        Value zero = convert_to(s, make_value(0, 64, false), innermost_element(s, row.a), &ok);
        for (; ok && inner < row.b; ++inner) {
            for (u64 k = 0; k < stride; ++k) {
                if (e->cells->count >= e->cells->cap) return false;
                e->cells->data[e->cells->count++] = zero;
            }
        }
        if (!ok) return false;
        ++*length;
    }
    return true;
}

static QualType list_element(Sema* s, QualType param);

// A std::initializer_list's array lives as long as the list does: kept among the constants'
// objects, and the arrays of its own elements first where they are lists too. `slots` are the
// list's two members, which then point to the kept array.
static bool keep_list_array(Eval* e, QualType list, Value* slots, u32 depth) {
    Sema* s = e->s;
    const u32 from = slots[0].object;
    if (from == 0 || (from & kValuePersist)) return true;
    const QualType element = list_element(s, list);
    u64 count = 0;
    Value* elements = block_slots(e, from, &count);
    const u32 stride = element != 0 ? slot_count(s, element, 0) : 0;
    if (elements == nullptr || stride == 0 || depth > 8) return false;
    if (stride == 2 && list_element(s, element) != 0) {
        for (u64 i = 0; i + stride <= count; i += stride) {
            if (!keep_list_array(e, element, elements + i, depth + 1)) return false;
        }
    }
    const u32 array = persist_block(s, type_array(s, element | kQualConst, static_cast<u32>(count / stride), false), elements, static_cast<u32>(count));
    if (array == 0) return false;
    if (slots[1].object == from) slots[1].object = array;  // (its end, where it has one)
    slots[0].object = array;
    return true;
}

// Whether the evaluation, which is done and gave `v`, has deleted what "new" made: with the destructors of its temporaries at
// the latest. One that has not gives no constant.
static bool all_deleted(Eval* e, const Value& v) {
    if (e->cells->allocated == 0) return true;
    if (Living* entry = living_at(e->cells, v, 0)) entry->state = kLivingResult;
    return end_objects(e, 0, false, 0) && e->cells->allocated == 0 && !e->cells->spoiled;
}

// Puts what closure `v` captured, and the objects and closures among it, with the constants' objects: "constexpr auto add5 = adder(5);".
static bool persist_closure(Eval* e, Value* v, u32 depth) {
    Sema* s = e->s;
    if (v->object == 0 || (v->object & kValuePersist)) return true;
    const bool closure = is_closure_value(s, *v);
    u64 have = 0;
    const Value* slots = block_slots(e, v->object, &have);
    const u64 first = closure ? 0 : v->bits;
    const u64 length = closure ? have : slot_count(s, v->type, 0);
    if ((!closure && !is_record_value(s, *v)) || slots == nullptr || length == 0 || first + length > have || depth > 8) return false;
    const Temp temp = temp_begin(&s->scratch);
    Value* own = push_array<Value>(&s->scratch, length);
    bool ok = true;
    for (u64 i = 0; i < length && ok; ++i) {
        own[i] = slots[first + i];
        ok = persist_closure(e, &own[i], depth + 1);
    }
    const u32 at = ok ? persist_block(s, canonical(s, v->type) & ~kQualMask, own, static_cast<u32>(length)) : 0;
    temp_end(temp);
    if (at == 0) return false;
    v->object = at;
    v->bits = 0;
    return true;
}

// keep_result of a lambda's closure that holds what it captured, "return [=](int b) { return a + b; };". False where it captured a
// variable of the call by reference, or a pointer to one.
static bool keep_closure(Eval* e, Value* v, u32 keep) {
    Cells* cells = e->cells;
    u64 length = 0;
    const Value* slots = block_slots(e, v->object, &length);
    if (slots == nullptr) return false;
    bool alone = true;  // nothing it holds is another block of the call's
    for (u64 i = 0; i < length; ++i) {
        const Value& held = slots[i];
        if (held.width == kWidthPlace || held.width == kWidthUnknownPlace) return false;
        if (held.object == 0 || (held.object & kValuePersist) || held.object - 1 < keep || points_to_outer_box(e, held)) continue;
        if (!is_record_value(e->s, held) && !is_closure_value(e->s, held)) return false;
        alone = false;
    }
    if (!alone) return true;  // (Where it is, with the objects it captured: until the caller's end.)
    const Value head = slots[-1];
    cells->data[keep] = head;
    for (u64 i = 0; i < length; ++i) cells->data[keep + 1 + i] = slots[i];  // (down)
    cells_cut(cells, keep + 1 + static_cast<u32>(length));
    v->object = keep + 1;
    return true;
}

// An object made by a call that is ending, or by the outermost evaluation, as one that outlives
// it: moved down to `keep`, the first cell the call made, or into Sema::const_cells if `keep`
// is ~0u. A pointer into older cells, or into const_cells, stays as it is. The call's cells
// end at `keep`, or after the object moved there.
bool keep_result(Eval* e, Value* v, u32 keep) {
    Sema* s = e->s;
    if (keep == ~0u && !all_deleted(e, *v)) return false;
    if (keep != ~0u && (v->object == 0 || (v->object & kValuePersist) || v->object - 1 < keep || points_to_outer_box(e, *v))) {
        cells_cut(e->cells, keep);
        return true;
    }
    if (v->object == 0 || (v->object & kValuePersist)) return true;
    if (is_closure_value(s, *v)) return keep != ~0u ? keep_closure(e, v, keep) : !e->cells->spoiled && persist_closure(e, v, 0);
    if (!is_record_value(s, *v)) return false;  // a pointer into the call's own arrays: gone
    u32 length = slot_count(s, v->type, 0);
    u64 have = 0;
    Value* slots = block_slots(e, v->object, &have);
    if (length == 0 || slots == nullptr || v->bits + length > have) return false;
    slots += v->bits;
    QualType type = canonical(s, v->type) & ~kQualMask;
    if (keep == ~0u) {
        if (e->cells->spoiled) return false;
        if (length == 2 && list_element(s, type) != 0 && !keep_list_array(e, type, slots, 0)) return false;
        u32 at = persist_block(s, type, slots, length);
        if (at == 0) return false;
        v->object = at;
        v->bits = 0;
        return true;
    }
    // (What points into the object itself moves along, as in move_slots.)
    const bool own_copy = copies_by_constructor(s, type);
    const u32 was = v->object;
    const u64 first = v->bits;
    for (u32 i = 0; i < length; ++i) {
        const Value& held = slots[i];
        if (own_copy && held.object == was && held.bits >= first && held.bits <= first + length) continue;
        if (held.object != 0 && !(held.object & kValuePersist) && held.object - 1 >= keep && !points_to_outer_box(e, held)) return false;
    }
    Cells* cells = e->cells;
    Value head = make_value(length, 64, true);
    head.type = type;
    cells->data[keep] = head;
    for (u32 i = 0; i < length; ++i) {
        Value held = slots[i];  // (down: `slots` is above `keep`)
        if (own_copy && held.object == was) {
            held.object = keep + 1;
            held.bits -= first;
        }
        cells->data[keep + 1 + i] = held;
    }
    Value kept = *v;
    kept.object = keep + 1;
    kept.bits = 0;
    if (Living* entry = living_at(cells, *v, 0)) {
        entry->object = kept.object;
        entry->bits = 0;
        entry->state = kLivingTemporary;
    }
    cells_cut(cells, keep + 1 + length);
    *v = kept;
    return true;
}

// The value of a slot of type `type` at `at` in a block, as an expression reads it: an array is
// a pointer to its first element, a class an object.
Value slot_value(Sema* s, Value* slots, u32 object, u32 at, QualType type) {
    const Type c = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (c.kind == TypeKind::Array || c.kind == TypeKind::Record) {
        Value v = make_value(at, 64, true);
        v.object = object;
        if (c.kind == TypeKind::Record) v.type = canonical(s, type) & ~kQualMask;
        return v;
    }
    if (c.kind == TypeKind::MemberPointer && slots[at].width == 0 && slots[at].type == 0) return null_member_pointer(s, type);
    return slots[at];
}

// Where the slots of base class `base` begin among those of an object of class `derived` (or, `bytes`, how far into it it is).
static bool base_slot_of(Sema* s, QualType derived, QualType base, u32* at, u32 depth, bool bytes = false) {
    if ((canonical(s, derived) & ~kQualMask) == (canonical(s, base) & ~kQualMask)) {
        *at = 0;
        return true;
    }
    const Type c = canonical_type(s, derived);
    Why why = Why::None;
    const RecordLayout* layout = c.kind == TypeKind::Record && depth < 8 ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || layout->vbase_count != 0) return false;
    u32 offset = 0;
    for (u32 i = 0; i < layout->base_count; ++i) {
        const BasePlace b = s->bases.data[layout->first_base + i];
        QualType bt = type_record(s, b.decl, b.inst);
        u32 inner = 0;
        if (base_slot_of(s, bt, base, &inner, depth + 1, bytes)) {
            *at = (bytes ? static_cast<u32>(b.offset) : offset) + inner;
            return true;
        }
        if (!bytes) offset += slot_count(s, bt, 0);
    }
    return false;
}

// The class that the qualifier of the member named by `n` names, "B" of "B::x" and of "a.B::x" with an object of class `object`; 0 if none.
static QualType named_class(Eval* e, const Node& n, QualType object) {
    Sema* s = e->s;
    if (n.tok < 2 || !tok_is(s, n.tok - 1, Tok::ColonColon)) return 0;
    const u32 end = n.tok - 1;
    const u32 start = n.kind == NodeKind::Member ? member_qualifier_start(s, n.tok) : n.extra;
    if (start == 0 || start >= end) return 0;
    const Type oc = canonical_type(s, object);
    QualType named = n.kind == NodeKind::Member && start + 1 == end && oc.kind == TypeKind::Record ? class_or_base_named(s, Entity{oc.a, oc.d}, tok_at(s, start).ident) : 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (named == 0 && (!read_qualifier(s, start, end, e->env, &named, &is_namespace, &why) || is_namespace)) return 0;
    if (named == 0 || is_unresolved(s, named) || canonical_type(s, named).kind != TypeKind::Record) return 0;
    return canonical(s, named) & ~kQualMask;
}

// Makes `object` the part of it that is its base `base`, if that is one.
static void part_of_base(Sema* s, QualType base, Value* object) {
    u32 at = 0;
    if (base != 0 && is_record_value(s, *object) && opaque_variable_block(s, object->object)) {
        // (Of a variable whose contents are not known, `bits` counts bytes.)
        Why why = Why::None;
        const RecordLayout* whole = sema_type_layout(s, object->type, &why);
        const RecordLayout* part = sema_type_layout(s, base, &why);
        u64 bytes = 0;
        if (whole == nullptr || part == nullptr || whole == part || !plain_base_offset(s, whole, part, &bytes, 0)) return;
        object->bits += bytes;
        object->type = base;
        return;
    }
    if (base == 0 || !is_record_value(s, *object) || !base_slot_of(s, object->type, base, &at, 0)) return;
    object->bits += at;
    object->type = base;
}

// How many of the objects in one of class `derived` are of the class (or an instance of the class template) `key`.
static u32 parts_of_class(Sema* s, QualType derived, u32 key, u32 depth) {
    const Type c = canonical_type(s, derived);
    if (c.kind != TypeKind::Record) return 0;
    if (tag_key(s, c.a) == key) return 1;
    Why why = Why::None;
    const RecordLayout* layout = depth < 8 ? layout_of(s, c.a, c.d, &why) : nullptr;
    u32 count = 0;
    for (u32 i = 0; layout != nullptr && i < layout->base_count; ++i) {
        const BasePlace b = s->bases.data[layout->first_base + i];
        count += parts_of_class(s, type_record(s, b.decl, b.inst), key, depth + 1);
    }
    return count;
}

// Object `v` as a reference or a variable of `type` names it: whole, though `type` is a base's, as a cast back finds the rest of it;
// but where the object has several parts of that class, the one that is meant.
static Value as_named(Sema* s, QualType type, const Value& v) {
    if (type == 0 || v.object == 0 || is_unresolved(s, type)) return v;
    const bool opaque = opaque_variable_block(s, v.object);
    if (!is_record_value(s, v)) {
        bool ok = false;
        return opaque && canonical_type(s, type).kind == TypeKind::Pointer ? convert_to(s, v, type, &ok) : v;
    }
    Type c = canonical_type(s, type);
    if ((c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) && !is_unresolved(s, c.a)) c = canonical_type(s, canonical(s, c.a) & ~kQualMask);
    const QualType named = c.kind == TypeKind::Record ? c.canonical & ~kQualMask : 0;
    if (named == 0 || named == (canonical(s, v.type) & ~kQualMask) || (!opaque && parts_of_class(s, v.type, tag_key(s, c.a), 0) < 2)) return v;
    Value part = v;
    part_of_base(s, named, &part);
    return part;
}

// A pointer into a variable whose contents are not known, as `type` (or what it refers to) holds it: converted to a pointer to
// another class it is moved, as its `bits` count bytes. Any other value is given back.
static Value opaque_as(Sema* s, QualType type, const Value& v) {
    if (type == 0 || !opaque_variable_block(s, v.object) || is_record_value(s, v) || is_unresolved(s, type)) return v;
    const Type c = canonical_type(s, type);
    const bool refers = c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef;
    return as_named(s, refers ? c.a : type, v);
}

static u32 pointed_stride(Eval* e, u32 node, QualType* element, TypeKind* as, bool rows, u32 depth);

// A pointer to objects of a class (or an array of them, which decays to one), as the expression at
// `node` has it: their type and how many slots each takes. 0 for any other. (Such a pointer's `bits`
// are a slot's index, as every pointer's are, so it moves that many slots to the next object.)
static u32 class_stride(Eval* e, u32 node, QualType* element, TypeKind* as, u32 depth) { return pointed_stride(e, node, element, as, false, depth); }

// The same, and with `rows` also of a pointer to arrays, "int (*p)[3]", which steps from row to row of an array of arrays.
static u32 pointed_stride(Eval* e, u32 node, QualType* element, TypeKind* as, bool rows, u32 depth) {
    Sema* s = e->s;
    auto counted = [&](TypeKind kind) { return kind == TypeKind::Record || (rows && kind == TypeKind::Array); };
    // ("(p++)->a", "(p += 2)->a": of the type the pointer that is stepped has.)
    const Parser* p = s->p;
    for (u32 steps = 0; node != 0 && steps < 16; ++steps) {
        const Node& at = p->nodes.data[node];
        const Tok op = static_cast<Tok>(at.op);
        if (at.kind != NodeKind::Paren && at.kind != NodeKind::Postfix && at.kind != NodeKind::Assign && !(at.kind == NodeKind::Unary && (op == Tok::PlusPlus || op == Tok::MinusMinus))) break;
        node = at.first;
    }
    if (node != 0 && p->nodes.data[node].kind == NodeKind::Binary && depth < 16) {
        const Tok op = static_cast<Tok>(p->nodes.data[node].op);
        const u32 left = p->nodes.data[node].first;
        if ((op == Tok::Plus || op == Tok::Minus) && left != 0) {
            // ("&t[0] + 1", "1 + t": the pointer's side.)
            u32 stride = pointed_stride(e, left, element, as, rows, depth + 1);
            if (stride == 0 && op == Tok::Plus) stride = pointed_stride(e, p->nodes.data[left].next, element, as, rows, depth + 1);
            if (stride != 0 && as != nullptr) *as = TypeKind::Pointer;
            return stride;
        }
    }
    if (node != 0 && p->nodes.data[node].kind == NodeKind::Unary && static_cast<Tok>(p->nodes.data[node].op) == Tok::Amp) {
        // ("&t[1]": a pointer to what is named.)
        QualType named = expression_type(e, p->nodes.data[node].first, depth + 1);
        if (named == 0 || is_unresolved(s, named)) return 0;
        Type nc = canonical_type(s, named);
        if (nc.kind == TypeKind::LValueRef || nc.kind == TypeKind::RValueRef) {
            named = nc.a;
            nc = canonical_type(s, named);
        }
        if (!counted(nc.kind)) return 0;
        *element = canonical(s, named) & ~kQualMask;
        if (as != nullptr) *as = TypeKind::Pointer;
        return slot_count(s, *element, 0);
    }
    QualType type = expression_type(e, node, depth + 1);
    if (type == 0 && e->cells != nullptr && node != 0) {
        // ("list.front()->a", "static_cast<D*>(p)->a": of the type the call or the cast has.)
        bool invalid = false;
        type = unevaluated_expr(s, node, e->env, &invalid).type;
    }
    if (type == 0 || is_unresolved(s, type)) return 0;
    Type c = canonical_type(s, type);
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) c = canonical_type(s, c.a);
    if ((c.kind != TypeKind::Pointer && c.kind != TypeKind::Array) || is_unresolved(s, c.a) || !counted(canonical_type(s, c.a).kind)) return 0;
    *element = canonical(s, c.a) & ~kQualMask;
    if (as != nullptr) *as = c.kind;
    return slot_count(s, *element, 0);
}

// Whether an object of class `element` begins `offset` slots into an object of type `t`: that object
// itself, or an element, member or base of it.
static bool object_begins_at(Sema* s, QualType t, u64 offset, QualType element, u32 depth) {
    if (t == 0 || depth > 16 || is_unresolved(s, t)) return false;
    if (offset == 0 && (canonical(s, t) & ~kQualMask) == element) return true;
    const Type c = canonical_type(s, t);
    if (c.kind == TypeKind::Array) {
        const u32 stride = slot_count(s, c.a, 0);
        return stride != 0 && object_begins_at(s, c.a, offset % stride, element, depth + 1);
    }
    if (c.kind != TypeKind::Record) return false;
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    if (layout == nullptr || layout->vbase_count != 0) return false;
    u64 at = 0;
    for (u32 i = 0; i < layout->base_count + layout->field_count; ++i) {
        QualType part = 0;
        if (i < layout->base_count) {
            const BasePlace b = s->bases.data[layout->first_base + i];
            part = type_record(s, b.decl, b.inst);
        } else {
            part = member_type(s, layout, s->field_decls.data[layout->first_field + i - layout->base_count]);
        }
        const u32 length = slot_count(s, part, 0);
        if (length == 0) return false;
        if (offset >= at && offset - at < length && object_begins_at(s, part, offset - at, element, depth + 1)) return true;
        if ((layout->flags & kLayoutUnion) == 0) at += length;
    }
    return false;
}

// Pointer `v`, whose `type` is of a pointer to one class, as one to class `element`, a base of that or derived from it: its place
// moves to that part of the same object, or to the object the part is of. As it is for any other. False if the class has several
// such parts.
static bool move_to_class(Sema* s, QualType element, Value* v) {
    if (v->type == 0 || is_unresolved(s, v->type) || canonical_type(s, v->type).kind != TypeKind::Pointer) return true;
    const QualType from = canonical(s, canonical_type(s, v->type).a) & ~kQualMask;
    if (from == element || is_unresolved(s, from) || canonical_type(s, from).kind != TypeKind::Record) return true;
    u32 at = 0;
    if (base_slot_of(s, from, element, &at, 0)) {
        if (at != 0 && parts_of_class(s, from, tag_key(s, canonical_type(s, element).a), 0) != 1) return false;
        v->bits += at;
    } else if (base_slot_of(s, element, from, &at, 0)) {
        if (v->bits < at || parts_of_class(s, element, tag_key(s, canonical_type(s, from).a), 0) != 1) return false;
        v->bits -= at;
    } else {
        return true;
    }
    v->type = type_pointer(s, element);
    return true;
}

// Whether pointer `v`, converted to `to` (or bound to a reference to it), becomes a pointer to void, which no longer tells of what
// class the object it points to was meant. (One into a variable whose contents are not known has moved already: opaque_as.)
static bool loses_class(Sema* s, QualType to, const Value& v) {
    if (v.object == 0 || to == 0 || v.type == 0 || is_unresolved(s, to) || is_record_value(s, v) || is_closure_value(s, v) || opaque_variable_block(s, v.object) || is_unresolved(s, v.type)) return false;
    Type c = canonical_type(s, to);
    if ((c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) && !is_unresolved(s, c.a)) c = canonical_type(s, c.a);
    if (c.kind != TypeKind::Pointer || is_unresolved(s, c.a)) return false;
    const Type pointee = canonical_type(s, c.a);
    return pointee.kind == TypeKind::Builtin && pointee.builtin == Builtin::Void && canonical_type(s, v.type).kind == TypeKind::Pointer;
}

// Pointer `v`, the value of the expression `node`, as it is where it is converted to `to`: a pointer keeps the place and the type it
// was made with ("const Second* p = &data;": data's own), so one that becomes a pointer to void moves to the part `node`'s type names.
static bool move_for_void(Eval* e, u32 node, QualType to, Value* v, u32 depth) {
    if (node == 0 || node == kNodeUnknown || !loses_class(e->s, to, *v)) return true;
    QualType element = 0;
    class_stride(e, node, &element, nullptr, depth);
    if (element == 0) {
        // (Outside every call that has no answer for a name.)
        Sema* s = e->s;
        bool invalid = false;
        const QualType type = unevaluated_expr(s, node, e->env, &invalid).type;
        const Type c = type != 0 && !invalid && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (c.kind != TypeKind::Pointer || is_unresolved(s, c.a) || canonical_type(s, c.a).kind != TypeKind::Record) return true;
        element = canonical(s, c.a) & ~kQualMask;
    }
    return move_to_class(e->s, element, v);
}

static Value opaque_as(Sema* s, QualType type, const Value& v);

// Pointer `v`, the value of the expression `node`, converted to `to`, a pointer too, as far as the place and the type it keeps change by
// that. False if that is not known.
static bool pointer_as(Eval* e, u32 node, QualType to, Value* v, u32 depth) {
    *v = opaque_as(e->s, to, *v);
    return move_for_void(e, node, to, v, depth);
}

// The slot at which an object of type `wanted` (unqualified) is that is `byte` bytes into an object of type `t`: that object itself, or
// an element, member or base of it. False if there is none.
static bool slot_at_byte(Sema* s, QualType t, u64 byte, QualType wanted, u64* slot, u32 depth) {
    if (t == 0 || depth > 16 || is_unresolved(s, t)) return false;
    if (byte == 0 && (canonical(s, t) & ~kQualMask) == wanted) return true;
    const Type c = canonical_type(s, t);
    if (c.kind == TypeKind::Array) {
        u64 size = 0;
        u32 align = 0;
        Why why = Why::None;
        if (!sema_size_align(s, c.a, &size, &align, &why) || size == 0 || byte / size >= c.b) return false;
        *slot += byte / size * slot_count(s, c.a, 0);
        return slot_at_byte(s, c.a, byte % size, wanted, slot, depth + 1);
    }
    if (c.kind != TypeKind::Record) return false;
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    if (layout == nullptr || layout->vbase_count != 0) return false;
    u64 before = 0;
    for (u32 i = 0; i < layout->base_count + layout->field_count; ++i) {
        QualType part = 0;
        u64 at = 0;
        bool whole_bytes = true;
        if (i < layout->base_count) {
            const BasePlace b = s->bases.data[layout->first_base + i];
            part = type_record(s, b.decl, b.inst);
            at = b.offset;
        } else {
            const u32 k = layout->first_field + i - layout->base_count;
            part = member_type(s, layout, s->field_decls.data[k]);
            whole_bytes = s->field_offsets.data[k] % 8 == 0;
            at = s->field_offsets.data[k] / 8;
        }
        const u32 length = slot_count(s, part, 0);
        if (length == 0) return false;
        u64 found = *slot + before;
        if (whole_bytes && byte >= at && slot_at_byte(s, part, byte - at, wanted, &found, depth + 1)) {
            *slot = found;
            return true;
        }
        if (layout->flags & kLayoutUnion) return false;  // (Another member than its first: whether the union has it is not looked at here.)
        before += length;
    }
    return false;
}

// The other way: how many bytes into an object of type `t` the object of type `wanted` (unqualified) is that is `slot` slots into it.
static bool byte_at_slot(Sema* s, QualType t, u64 slot, QualType wanted, u64* byte, u32 depth) {
    if (t == 0 || depth > 16 || is_unresolved(s, t)) return false;
    if (slot == 0 && (canonical(s, t) & ~kQualMask) == wanted) return true;
    const Type c = canonical_type(s, t);
    Why why = Why::None;
    if (c.kind == TypeKind::Array) {
        u64 size = 0;
        u32 align = 0;
        const u32 each = slot_count(s, c.a, 0);
        if (each == 0 || !sema_size_align(s, c.a, &size, &align, &why) || slot / each >= c.b) return false;
        *byte += slot / each * size;
        return byte_at_slot(s, c.a, slot % each, wanted, byte, depth + 1);
    }
    const RecordLayout* layout = c.kind == TypeKind::Record ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || layout->vbase_count != 0 || (layout->flags & kLayoutUnion) != 0) return false;
    u64 before = 0;
    for (u32 i = 0; i < layout->base_count + layout->field_count; ++i) {
        const bool is_base = i < layout->base_count;
        const BasePlace b = is_base ? s->bases.data[layout->first_base + i] : BasePlace{};
        const u32 k = is_base ? 0 : layout->first_field + i - layout->base_count;
        const QualType part = is_base ? type_record(s, b.decl, b.inst) : member_type(s, layout, s->field_decls.data[k]);
        const u32 length = slot_count(s, part, 0);
        if (length == 0) return false;
        if (slot >= before && slot < before + length) {
            if (!is_base && s->field_offsets.data[k] % 8 != 0) return false;
            *byte += is_base ? b.offset : s->field_offsets.data[k] / 8;
            return byte_at_slot(s, part, slot - before, wanted, byte, depth + 1);
        }
        before += length;
    }
    return false;
}

// Pointer `v`, the address of a variable kept without what is in it (variable_address), or of a member of one, as one to where the
// constant that variable is has that member: what is read through it. As it is for any other pointer, and where the variable is no constant.
static void to_contents(Sema* s, Value* v) {
    if (v->object == 0 || is_record_value(s, *v) || !opaque_variable_block(s, v->object) || v->type == 0 || is_unresolved(s, v->type)) return;
    const Type pointer = canonical_type(s, v->type);
    if (pointer.kind != TypeKind::Pointer || is_unresolved(s, pointer.a)) return;
    const Value head = s->const_cells.data[(v->object & ~kValuePersist) - 1];
    const QualType type = head.type & ~kQualMask;
    if (is_unresolved(s, type)) return;
    const TypeKind kind = canonical_type(s, type).kind;
    // (A const number is one without constexpr too.)
    if (kind != TypeKind::Record && kind != TypeKind::Builtin && kind != TypeKind::Enum && kind != TypeKind::Pointer) return;
    const bool number = kind == TypeKind::Enum || (kind == TypeKind::Builtin && builtin_is_integer(canonical_type(s, type).builtin));
    if ((!number && !has_specifier(s, head.object, Kw::constexpr_)) || (kind == TypeKind::Record && has_mutable_member(s, type, 0))) return;
    u64 slot = 0;
    Value held = {};
    Why why = Why::None;
    if (!slot_at_byte(s, type, v->bits, canonical(s, pointer.a) & ~kQualMask, &slot, 0) || !decl_value_any(s, head.object, 0, &held, &why)) return;
    if (kind != TypeKind::Record) {
        held.object = persist_block(s, type, &held, 1);
        held.bits = 0;
    }
    if (held.object == 0 || !(held.object & kValuePersist)) return;
    v->object = held.object;
    v->bits = held.bits + slot;
}

// The same for object `v` in such a variable, which a reference is bound to.
static void object_contents(Sema* s, Value* v) {
    if (!is_record_value(s, *v) || !opaque_variable_block(s, v->object)) return;
    Value at = *v;
    at.type = type_pointer(s, v->type);
    to_contents(s, &at);
    v->object = at.object;
    v->bits = at.bits;
}

// The object `stride` slots long, of class `element`, that the pointer `at` points to, as a value of
// that class. False if it points to none: not into an object held here, or past its end.
static bool object_at(Eval* e, Value at, QualType element, u64 stride, Value* out) {
    Sema* s = e->s;
    to_contents(s, &at);
    if (at.object == 0 || is_record_value(s, at) || opaque_variable_block(s, at.object)) return false;
    u64 length = 0;
    if (!move_to_class(s, element, &at) || block_slots(e, at.object, &length) == nullptr || at.bits > length || length - at.bits < stride) return false;
    // (Only where an object of that class is: a pointer to a base that is not the first, converted
    // from one to the derived class, keeps the derived object's place here, and is not followed.)
    const QualType held = (at.object & kValuePersist) ? s->const_cells.data[(at.object & ~kValuePersist) - 1].type : e->cells->data[at.object - 1].type;
    if (held == 0 || is_unresolved(s, held)) return false;
    const u32 whole = slot_count(s, held, 0);
    if (whole == 0 || !object_begins_at(s, held, at.bits % whole, element, 0)) return false;
    const u32 object = at.object;
    const u64 bits = at.bits;
    *out = make_value(bits, 64, true);
    out->object = object;
    out->type = element;
    return true;
}

// Whether what is `at` slots into block `object` is an object of type `wanted` now: the unions it is in have the members it is in.
// `make`: one is made there, and they have them from here on. (Asked only where a member was named that its union did not have.)
static bool in_use(Eval* e, u32 object, u64 at, QualType wanted, bool make) {
    Sema* s = e->s;
    if (!make && (e->cells == nullptr || !e->cells->out_of_union)) return true;
    u64 have = 0;
    Value* slots = object != 0 && !opaque_variable_block(s, object) ? block_slots(e, object, &have) : nullptr;
    if (slots == nullptr || at >= have || wanted == 0 || is_unresolved(s, wanted)) return false;
    wanted = canonical(s, wanted) & ~kQualMask;
    QualType t = (object & kValuePersist) ? s->const_cells.data[(object & ~kValuePersist) - 1].type : e->cells->data[object - 1].type;
    if (t == 0 || is_unresolved(s, t)) return true;  // (numbers alone)
    const u32 whole = slot_count(s, t, 0);
    if (whole == 0) return false;
    u64 offset = at % whole;
    for (u32 steps = 0; steps < 32; ++steps) {
        t = canonical(s, t) & ~kQualMask;
        if (offset == 0 && t == wanted) return true;
        const Type c = canonical_type(s, t);
        if (c.kind == TypeKind::Array) {
            const u32 stride = slot_count(s, c.a, 0);
            if (stride == 0) return false;
            offset %= stride;
            t = c.a;
            continue;
        }
        if (c.kind != TypeKind::Record) return offset == 0;
        Why why = Why::None;
        const RecordLayout* found = layout_of(s, c.a, c.d, &why);
        if (found == nullptr || found->vbase_count != 0) return false;
        const RecordLayout layout = *found;  // (laying out a member's class may move the layouts)
        if (layout.flags & kLayoutUnion) {
            const u32 shared = union_slots(s, &layout, 0);
            const u64 first = at - offset;
            if (shared == 0 || offset >= shared || first + shared >= have) return false;
            Value* told = slots + first + shared;
            const u32 now = static_cast<u32>(told->bits);
            u32 member = layout.field_count;
            // (The one it has first, where several could be meant.)
            for (u32 i = 0; i <= layout.field_count && member == layout.field_count; ++i) {
                const u32 k = i == 0 ? now : i - 1;
                if (k >= layout.field_count) continue;
                const QualType type = member_type(s, &layout, s->field_decls.data[layout.first_field + k]);
                if (offset < slot_count(s, type, 0) && object_begins_at(s, type, offset, wanted, 0)) member = k;
                if (!make) break;
            }
            if (member == layout.field_count) return false;
            if (member != now) {
                if (is_persistent_slot(s, told)) return false;
                for (u64 k = 0; k < shared; ++k) {
                    note_write(e, &slots[first + k]);
                    slots[first + k] = Value{};
                }
                note_write(e, told);
                *told = make_value(member, 32, true);
            }
            t = member_type(s, &layout, s->field_decls.data[layout.first_field + member]);
            continue;
        }
        QualType part = 0;
        for (u32 i = 0; i < layout.base_count + layout.field_count && part == 0; ++i) {
            const BasePlace b = i < layout.base_count ? s->bases.data[layout.first_base + i] : BasePlace{};
            const QualType type = i < layout.base_count ? type_record(s, b.decl, b.inst) : member_type(s, &layout, s->field_decls.data[layout.first_field + i - layout.base_count]);
            const u32 length = slot_count(s, type, 0);
            if (length == 0) return false;
            if (offset < length) part = type;
            else offset -= length;
        }
        if (part == 0) return false;
        t = part;
    }
    return false;
}

// The same of `place`, which the expression at `node` names.
static bool place_in_use(Eval* e, u32 node, const Value* place, u32 depth) {
    if (e->cells == nullptr || !e->cells->out_of_union || place == nullptr) return true;
    Value entry = {};
    if (!place_entry(e, place, &entry) || entry.object == 0) return true;
    const u32 block = block_of(e->cells, entry.object);
    if (block == 0) return true;
    QualType type = expression_type(e, node, depth + 1);
    if (type == 0 || is_unresolved(e->s, type)) return true;
    const Type c = canonical_type(e->s, type);
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) type = c.a;
    return in_use(e, block, entry.object - block, type, false);
}

// The same of what reference `ref`, a parameter or a local that the name at `node` names, is bound to.
static bool name_in_use(Eval* e, u32 node, u32 ref, u32 depth) {
    for (u32 i = e->frame != nullptr && ref != 0 ? e->frame->count : 0; i-- > 0;) {
        if (e->frame->decls[i] != ref) continue;
        return e->frame->values[i].width != kWidthPlace || place_in_use(e, node, referred(e, &e->frame->values[i]), depth);
    }
    return true;
}

// An integer as a number of slots: it times `stride`, what a pointer moves by.
static Value scaled(const Value& n, u64 stride);

// The row of `stride` slots that a pointer to arrays, `at`, points to: as every array is named, by its first element.
static bool row_at(Eval* e, const Value& at, u64 stride, Value* out) {
    u64 length = 0;
    if (at.object == 0 || opaque_variable_block(e->s, at.object) || block_slots(e, at.object, &length) == nullptr || at.bits + stride > length || at.bits > length) return false;
    *out = make_value(at.bits, 64, true);
    out->object = at.object;
    return true;
}

static Value scaled(const Value& n, u64 stride) {
    const u64 count = n.is_unsigned || n.width == 64 ? n.bits : static_cast<u64>(value_signed(n));
    return make_value(count * stride, 64, false);
}

bool pointer_binary(Eval* e, Tok op, Value a, Value b, Value* out);
static QualType scalar_lvalue_type(Eval* e, u32 node);

bool member_slot(Eval* e, u32 node, u32* object, u32* at, QualType* type, u32 depth, u32* bit_width = nullptr);

// "&t[i]" and "&p[i]" of objects of a class, in a constant function: the pointer that moves to it.
// False, with nothing failed, where the array or pointer is not one whose objects are held here.
static bool element_address(Eval* e, u32 node, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    const Node& named = p->nodes.data[node];
    const bool own_member = named.kind == NodeKind::Name && named.ref != 0 && p->decls.data[named.ref].kind == DeclKind::Field && !tok_is(s, named.tok - 1, Tok::ColonColon) && is_record_value(s, e->this_value);
    if (named.kind == NodeKind::Member || own_member) {
        // "&x.a", and "&a" in a member function: the slot of a member of an object this evaluation holds, or
        // of an element of a constant's array, "&t[1].a". (Of another constant's: its address, which variable_address gives.)
        u32 root = node;
        for (u32 steps = 0; steps < 16 && root != 0 && (p->nodes.data[root].kind == NodeKind::Member || p->nodes.data[root].kind == NodeKind::Paren); ++steps) root = p->nodes.data[root].first;
        if (root == 0) return false;
        u32 object = 0;
        u32 at = 0;
        QualType type = 0;
        Eval probe = *e;
        probe.member_use = kUseNamed;
        if (!member_slot(&probe, node, &object, &at, &type, depth + 1) || ((object & kValuePersist) != 0 && p->nodes.data[root].kind != NodeKind::Subscript) || type == 0 || is_unresolved(s, type)) return false;
        const TypeKind kind = canonical_type(s, type).kind;
        if (kind != TypeKind::Builtin && kind != TypeKind::Enum && kind != TypeKind::Pointer && kind != TypeKind::Record) return false;
        if (!(object & kValuePersist) && !note_pointer(e)) return false;
        *out = make_value(at, 64, true);
        out->object = object;
        out->type = type_pointer(s, type);
        return true;
    }
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Subscript || p->nodes.data[node].first == 0) return false;
    const u32 base_node = p->nodes.data[node].first;
    const u32 index_node = p->nodes.data[base_node].next;
    QualType element = 0;
    u64 stride = index_node != 0 && p->nodes.data[index_node].next == 0 ? pointed_stride(e, base_node, &element, nullptr, true, depth) : 0;
    if (stride == 0 && index_node != 0 && p->nodes.data[index_node].next == 0) {
        // (Of numbers or pointers, "&v[3]" too, one past the last.)
        element = scalar_lvalue_type(e, node);
        if (element != 0) stride = 1;
    }
    if (stride == 0) return false;
    Value base = {};
    Value index = {};
    Eval probe = *e;
    if (!eval(&probe, base_node, &base, depth + 1) || base.object == 0 || is_record_value(s, base) || opaque_variable_block(s, base.object)) return false;
    // (Of a constant's array of numbers only where the elements are the variable's own, not a copy.)
    if (canonical_type(s, element).kind != TypeKind::Record && !((base.object & kValuePersist) ? variable_block(s, base.object) : note_pointer(e))) return false;
    if (!eval(e, index_node, &index, depth + 1)) return false;
    if (index.object != 0) return fail(e, Why::Constant);
    base.bits += scaled(index, stride).bits;
    u64 length = 0;
    if (block_slots(e, base.object, &length) == nullptr || base.bits > length) return fail(e, Why::Constant);
    base.type = type_pointer(s, element);
    *out = base;
    return true;
}

// The base of class `type`, or itself, that is of the class with tag key `key`; 0 if there is none, or more than one.
static QualType part_with_key(Sema* s, QualType type, u32 key, u32 depth) {
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Record || depth > 8) return 0;
    if (tag_key(s, c.a) == key) return canonical(s, type) & ~kQualMask;
    if (depth == 0 && parts_of_class(s, type, key, 0) != 1) return 0;
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    for (u32 i = 0; layout != nullptr && i < layout->base_count; ++i) {
        const BasePlace b = s->bases.data[layout->first_base + i];
        if (const QualType found = part_with_key(s, type_record(s, b.decl, b.inst), key, depth + 1); found != 0) return found;
    }
    return 0;
}

// Operand `v` of a comparison, the value of the pointer at `node`: at the object of the class that pointer is to, and in *element
// that class. (A pointer keeps the place and the type it was made with, and "this" is the whole object.) False if that is not known.
static bool compared_pointer(Eval* e, u32 node, Value* v, QualType* element, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    while (p->nodes.data[node].kind == NodeKind::Paren && p->nodes.data[node].first != 0) node = p->nodes.data[node].first;
    if (is_record_value(s, *v)) {
        // (A constant's object: see NodeKind::This.)
        QualType named = 0;
        if (p->nodes.data[node].kind == NodeKind::This) {
            u32 owner = e->env.of != 0 ? p->decls.data[e->env.of].parent : 0;
            if (owner != 0 && p->decls.data[owner].kind == DeclKind::FunctionTemplate) owner = p->decls.data[owner].parent;
            if (owner == 0 || p->decls.data[owner].kind != DeclKind::Class) return false;
            named = part_with_key(s, v->type, tag_key(s, owner), 0);
        } else {
            class_stride(e, node, &named, nullptr, depth);
        }
        if (named == 0) return false;
        part_of_base(s, named, v);
        if ((canonical(s, v->type) & ~kQualMask) != named) return false;
        v->type = type_pointer(s, named);
        *element = named;
        return true;
    }
    if (v->object == 0) return true;
    if (opaque_variable_block(s, v->object)) {
        // (One into a variable whose contents are not known has been converted wherever its type changed.)
        const Type t = v->type != 0 && !is_unresolved(s, v->type) ? canonical_type(s, v->type) : Type{};
        if (t.kind == TypeKind::Pointer && !is_unresolved(s, t.a) && canonical_type(s, t.a).kind == TypeKind::Record) *element = canonical(s, t.a) & ~kQualMask;
        return true;
    }
    class_stride(e, node, element, nullptr, depth);
    return *element == 0 || move_to_class(s, *element, v);
}

// Whether blocks `a` and `b`, of variables whose contents are not known, are of two variables by their names.
static bool of_two_variables(const Sema* s, u32 a, u32 b) {
    const u32 left = s->const_cells.data[(a & ~kValuePersist) - 1].object;
    const u32 right = s->const_cells.data[(b & ~kValuePersist) - 1].object;
    return s->p->decls.data[left].name != s->p->decls.data[right].name;
}

// "p + n", "n + p", "p - n" and "p - q" of pointers into one variable whose contents are not known, whose offsets are in bytes: moved by
// the size of what they point to, within the variable.
static bool opaque_binary(Eval* e, Tok op, Value a, Value b, Value* out) {
    Sema* s = e->s;
    if (a.object == 0) {
        if (op != Tok::Plus) return fail(e, Why::Constant);
        const Value number = a;
        a = b;
        b = number;
    }
    const Type to = a.type != 0 && !is_unresolved(s, a.type) ? canonical_type(s, a.type) : Type{};
    const QualType whole = s->const_cells.data[(a.object & ~kValuePersist) - 1].type;
    u64 each = 0;
    u64 room = 0;
    u32 align = 0;
    Why why = Why::None;
    if ((to.kind != TypeKind::Pointer && to.kind != TypeKind::Array) || is_unresolved(s, to.a) || !sema_size_align(s, to.a, &each, &align, &why) || each == 0 || whole == 0 ||
        is_unresolved(s, whole) || !sema_size_align(s, whole, &room, &align, &why) || a.bits > room) {
        return fail(e, Why::Constant);
    }
    if (b.object != 0) {
        if (op == Tok::Minus && opaque_variable_block(s, b.object) && of_two_variables(s, a.object, b.object)) return not_constant(e);
        if (b.object != a.object || op != Tok::Minus || b.type == 0 || b.bits > room) return fail(e, Why::Constant);
        const i64 apart = static_cast<i64>(a.bits) - static_cast<i64>(b.bits);
        *out = make_value(static_cast<u64>(apart / static_cast<i64>(each)), 64, false);
        return apart % static_cast<i64>(each) == 0 || fail(e, Why::Constant);
    }
    const i64 by = b.is_unsigned || b.width == 64 ? static_cast<i64>(b.bits) : value_signed(b);
    const i64 most = static_cast<i64>(room / each);
    // (Out of an array: no constant. An object may have more after it than its class says, an array of no length.)
    const bool certain = canonical_type(s, whole).kind == TypeKind::Array;
    if (by > most || by < -most) return certain ? not_constant(e) : fail(e, Why::Constant);
    const i64 moved = static_cast<i64>(a.bits) + (op == Tok::Plus ? by : -by) * static_cast<i64>(each);
    if (moved < 0 || moved > static_cast<i64>(room)) return certain ? not_constant(e) : fail(e, Why::Constant);
    *out = a;
    out->bits = static_cast<u64>(moved);
    if (to.kind == TypeKind::Array) out->type = type_pointer(s, to.a);
    return true;
}

// "a + b" and "a - b" and comparisons where a pointer to objects of a class is among them: an integer
// moves it by whole objects, a difference counts objects, and it goes no further than the end.
static bool class_pointer_binary(Eval* e, Tok op, u32 left, u32 right, Value a, Value b, Value* out, u32 depth) {
    Sema* s = e->s;
    if (op == Tok::EqualEqual || op == Tok::ExclaimEqual || op == Tok::Less || op == Tok::Greater || op == Tok::LessEqual || op == Tok::GreaterEqual) {
        QualType of_left = 0;
        QualType of_right = 0;
        if (!compared_pointer(e, left, &a, &of_left, depth) || !compared_pointer(e, right, &b, &of_right, depth)) return fail(e, Why::Constant);
        if (of_left != 0 && of_right != 0 && of_left != of_right) {
            // (Pointers to a class and to a base of it: both to the base.)
            u32 at = 0;
            if (opaque_variable_block(s, a.object) || opaque_variable_block(s, b.object)) {
                bool to_left = false;
                Why why = Why::None;
                const Type left_class = canonical_type(s, of_left);
                const Type right_class = canonical_type(s, of_right);
                if (!is_base_of(s, Entity{left_class.a, left_class.d}, Entity{right_class.a, right_class.d}, &to_left, &why, 0)) return fail(e, Why::Constant);
                Value* moved = to_left ? &b : &a;
                *moved = opaque_as(s, type_pointer(s, to_left ? of_left : of_right), *moved);
                if (moved->bits >= kLostPlace) return fail(e, Why::Constant);
                return pointer_binary(e, op, a, b, out);
            }
            const bool down = base_slot_of(s, of_right, of_left, &at, 0);
            if (!move_to_class(s, down ? of_left : of_right, down ? &b : &a)) return fail(e, Why::Constant);
        }
        return pointer_binary(e, op, a, b, out);
    }
    if ((op == Tok::Plus || op == Tok::Minus) && !is_record_value(s, a) && !is_record_value(s, b) && !is_closure_value(s, a) && !is_closure_value(s, b) &&
        opaque_variable_block(s, a.object != 0 ? a.object : b.object)) {
        return opaque_binary(e, op, a, b, out);
    }
    QualType element = 0;
    u64 stride = a.object != 0 && !opaque_variable_block(s, a.object) ? pointed_stride(e, left, &element, nullptr, true, depth) : 0;
    if (stride == 0 && b.object != 0 && !opaque_variable_block(s, b.object)) stride = pointed_stride(e, right, &element, nullptr, true, depth);
    if (stride == 0 || (op != Tok::Plus && op != Tok::Minus)) return pointer_binary(e, op, a, b, out);
    if (a.object != 0 && b.object != 0) {
        if (!pointer_binary(e, op, a, b, out)) return false;
        *out = make_value(static_cast<u64>(value_signed(*out) / static_cast<i64>(stride)), 64, false);
        return true;
    }
    if (a.object == 0) a = scaled(a, stride);
    if (b.object == 0) b = scaled(b, stride);
    if (!pointer_binary(e, op, a, b, out)) return false;
    u64 length = 0;
    return (block_slots(e, out->object, &length) != nullptr && out->bits <= length) || fail(e, Why::Constant);
}

// Whether `n` is "o.*m" or "p->*m".
static bool names_pointed_member(const Node& n) {
    return n.kind == NodeKind::Binary && n.first != 0 && (static_cast<Tok>(n.op) == Tok::PeriodStar || static_cast<Tok>(n.op) == Tok::ArrowStar);
}

// The object of "o.*m" and "p->*m" (`n`), as the class that m is a member of a pointer of, and m. False if it is not one held here, or m is
// null or no pointer to a member (an operator function's "->*").
static bool pointed_member(Eval* e, const Node& n, Value* object, Value* member, u32 depth) {
    Sema* s = e->s;
    const u32 right = s->p->nodes.data[n.first].next;
    if (!eval(e, n.first, object, depth + 1)) return false;
    if (static_cast<Tok>(n.op) == Tok::ArrowStar && !is_record_value(s, *object)) {
        QualType element = 0;
        const u64 stride = class_stride(e, n.first, &element, nullptr, depth);
        if (stride == 0 || !object_at(e, *object, element, stride, object)) return fail(e, Why::Constant);
    } else if (static_cast<Tok>(n.op) == Tok::ArrowStar && s->p->nodes.data[n.first].kind != NodeKind::This) {
        return fail(e, Why::Constant);  // (an object, by its class's operator->*)
    }
    if (!is_record_value(s, *object) || right == 0 || !eval(e, right, member, depth + 1)) return fail(e, Why::Constant);
    if (member->object != 0 || member->type == 0 || is_unresolved(s, member->type)) return fail(e, Why::Constant);
    const Type mc = canonical_type(s, member->type);
    if (mc.kind != TypeKind::MemberPointer) return fail(e, Why::Constant);
    if (!is_true(s, *member)) return not_constant(e);
    const QualType cls = canonical(s, mc.b) & ~kQualMask;
    part_of_base(s, cls, object);
    if ((canonical(s, object->type) & ~kQualMask) == cls) return true;
    return fail(e, Why::Constant);
}

static int object_through_arrow(Eval* e, u32 node, Value* out, QualType* as, u32 depth);

// Where a member of type *type is, slot *at of block *object: where it is a reference, what it is bound to (bind_member), and that one's type.
static bool follow_reference(Eval* e, u32* object, u32* at, QualType* type) {
    const Type c = canonical_type(e->s, *type);
    if (c.kind != TypeKind::LValueRef && c.kind != TypeKind::RValueRef) return true;
    u64 length = 0;
    const Value* slots = block_slots(e, *object, &length);
    if (slots == nullptr || *at >= length || slots[*at].object == 0 || slots[*at].width == kWidthUnknown || slots[*at].bits > ~0u) return false;
    const Value to = slots[*at];
    *object = to.object;
    *at = static_cast<u32>(to.bits);
    *type = c.a;
    return true;
}

// "o.f", "this->f", or "f" naming a field of the object a constructor makes: the block the
// member is in, the slot it starts at and its type. False if the object is not one held here.
// Whether the unions in `unions`, of the object `holder`, have the members it says. With `made`, they are given them, empty.
static bool union_members(Eval* e, const Value& holder, const UnionsAround& unions, bool made) {
    u64 have = 0;
    Value* slots = block_slots(e, holder.object, &have);
    for (u32 i = unions.count; i-- > 0;) {  // (the outermost first)
        const u64 told = holder.bits + unions.told_at[i];
        if (slots == nullptr || told >= have) return false;
        if (slots[told].bits == unions.member[i]) continue;
        if (!made || is_persistent_slot(e->s, &slots[told])) return false;
        for (u64 k = told - unions.shared[i]; k < told; ++k) {
            note_write(e, &slots[k]);
            slots[k] = Value{};
        }
        note_write(e, &slots[told]);
        slots[told] = make_value(unions.member[i], 32, true);
    }
    return true;
}

bool member_slot(Eval* e, u32 node, u32* object, u32* at, QualType* type, u32 depth, u32* bit_width) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node n = p->nodes.data[node];
    Value holder = {};
    u32 field = 0;
    if (n.kind == NodeKind::Name) {
        if (!is_record_value(s, e->this_value) || n.ref == 0) return fail(e, Why::Constant);
        holder = e->this_value;
        part_of_base(s, named_class(e, n, holder.type), &holder);
        field = n.ref;
        // ("using _Mybase::_Mysize;": the base's field it names.)
        u32 field_inst = canonical_type(s, holder.type).d;
        if (p->decls.data[field].kind == DeclKind::UsingDecl) through_using(s, &field, &field_inst);
    } else if (n.kind == NodeKind::Member && n.first != 0) {
        if (p->nodes.data[n.first].kind == NodeKind::This && is_record_value(s, e->this_value)) holder = e->this_value;
        else if (const int through = n.op == static_cast<u16>(Tok::Arrow) ? object_through_arrow(e, n.first, &holder, nullptr, depth) : -1;
                 through == 0 || (through < 0 && !eval(e, n.first, &holder, depth + 1))) return false;
        if (n.op == static_cast<u16>(Tok::Arrow) && holder.object != 0 && !is_record_value(s, holder)) {
            QualType element = 0;
            const u64 stride = class_stride(e, n.first, &element, nullptr, depth);
            if (stride != 0 && !object_at(e, holder, element, stride, &holder)) return fail(e, Why::Constant);
        }
        const PpToken& name = tok_at(s, n.tok);
        if (!is_record_value(s, holder) || name.kind != Tok::Identifier || name.reserved != 0) return fail(e, Why::Constant);
        if (canonical_type(s, holder.type).kind != TypeKind::Record) return fail(e, Why::Constant);  // ("v.x" of a vector)
        part_of_base(s, named_class(e, n, holder.type), &holder);
        const Type c = canonical_type(s, holder.type);
        u32 member_inst = 0;
        Why why = Why::None;
        if (lookup_in_class(s, c.a, c.d, name.ident, &field, &member_inst, &why, 0) != Found::Yes) return fail(e, Why::Constant);
        if (p->decls.data[field].kind == DeclKind::UsingDecl) through_using(s, &field, &member_inst);
    } else if (names_pointed_member(n)) {
        // (By the member's place in the class, which is what a pointer to it holds.)
        Value member = {};
        if (!pointed_member(e, n, &holder, &member, depth)) return false;
        if (!data_member_value(s, member)) return fail(e, Why::Constant);
        u64 slot = 0;
        *type = canonical_type(s, member.type).a;
        if (!slot_at_byte(s, holder.type, member.bits, canonical(s, *type) & ~kQualMask, &slot, 0)) return fail(e, Why::Constant);
        *object = holder.object;
        *at = static_cast<u32>(holder.bits + slot);
        if (bit_width != nullptr) *bit_width = 0;
        return true;
    } else {
        return fail(e, Why::Constant);
    }
    u32 offset = 0;
    UnionsAround unions = {};
    object_contents(s, &holder);
    if (opaque_variable_block(s, holder.object)) return fail(e, Why::Constant);  // (whose bits count bytes)
    if (p->decls.data[field].kind != DeclKind::Field || !field_slot(s, holder.type, field, &offset, type, 0, &unions)) return fail(e, Why::Constant);
    // (Only the member a union has is read; one that is assigned to becomes that, [class.union.general]/6.)
    // (An object or an array is named here and read later, by a member or an element of it.)
    if (unions.count != 0 && !union_members(e, holder, unions, e->member_use == kUseAssigned)) {
        const TypeKind kind = e->cells != nullptr ? canonical_type(s, *type).kind : TypeKind::None;
        if (e->cells == nullptr || (e->member_use != kUseNamed && kind != TypeKind::Record && kind != TypeKind::Array)) return fail(e, Why::Constant);
        e->cells->out_of_union = true;
    }
    *object = holder.object;
    *at = static_cast<u32>(holder.bits) + offset;
    if (bit_width != nullptr) {
        bool is_bit_field = false;
        u32 width = field_bit_width(s, field, canonical_type(s, holder.type).d, &is_bit_field);
        *bit_width = is_bit_field ? width : 0;
    }
    return follow_reference(e, object, at, type) || fail(e, Why::Constant);
}

// The value of a bit-field of `width` bits that was given `v`: its low bits, as the field's
// type reads them.
static Value bit_field_value(Sema* s, Value v, QualType type, u32 width) {
    if (v.object != 0 || width == 0 || width >= 64 || v.width == kWidthUnknown || type == 0) return v;
    Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Enum) {
        const QualType held = decl_type(s, c.a, c.d);  // (what it is made of)
        if (held != 0 && !is_unresolved(s, held)) c = canonical_type(s, held);
    }
    if (c.kind == TypeKind::Builtin && c.builtin == Builtin::Bool) return v;
    u64 low = v.bits & ((u64{1} << width) - 1);
    // (An unsigned char's value is held as an int's is.)
    const bool is_signed = c.kind == TypeKind::Builtin ? builtin_is_signed(c.builtin) : !v.is_unsigned;
    if (is_signed && ((low >> (width - 1)) & 1)) low |= ~u64{0} << width;
    if (v.width == 32) low &= 0xffffffffu;
    v.bits = low;
    return v;
}

// Number `v`, read from the member Eval::member_bits tells of, as an operator takes it: an int or an unsigned int where
// the member is a bit-field of so few bits, whatever its type is ([conv.prom]/5).
static void promote_bit_field(const Eval* e, u32 node, Value* v) {
    const Parser* p = e->s->p;
    while (p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    if (e->member_bits == 0 || e->member_bits > 32 || v->object != 0 || v->width < 32 || is_unresolved(e->s, e->member_type)) return;
    if (p->nodes.data[node].kind != NodeKind::Member && p->nodes.data[node].kind != NodeKind::Name) return;
    const Type c = canonical_type(e->s, e->member_type);
    if (c.kind != TypeKind::Builtin || c.builtin == Builtin::Bool) return;
    *v = make_value(v->bits, 32, e->member_bits == 32 && !builtin_is_signed(c.builtin));
}

// The value of member "o.f": see member_slot.
// Whether `decl`, a name in a member function or constructor of the class of `this_value`, is a
// field of it: one of its own, or a base's that a using-declaration names.
bool field_of_this(Sema* s, u32 decl, const Value& this_value) {
    const Parser* p = s->p;
    if (p->decls.data[decl].kind == DeclKind::UsingDecl && p->scopes.data[p->decls.data[decl].scope].kind == ScopeKind::Class) {
        u32 inst = canonical_type(s, this_value.type).d;
        through_using(s, &decl, &inst);
    }
    return p->decls.data[decl].kind == DeclKind::Field;
}

bool eval_member(Eval* e, u32 node, Value* out, u32 depth) {
    u32 object = 0;
    u32 at = 0;
    QualType type = 0;
    u64 length = 0;
    u32 width = 0;
    if (!member_slot(e, node, &object, &at, &type, depth, &width)) return false;
    Value* slots = block_slots(e, object, &length);
    if (slots == nullptr || at >= length) return fail(e, Why::Constant);
    const TypeKind kind = canonical_type(e->s, type).kind;
    if (kind != TypeKind::Record && kind != TypeKind::Array && !in_use(e, object, at, type, false)) return fail(e, Why::Constant);
    *out = bit_field_value(e->s, slot_value(e->s, slots, object, at, type), type, width);
    e->member_bits = width;
    e->member_type = type;
    return out->width != kWidthUnknown || fail(e, Why::Constant);
}

}  // namespace

static bool variable_of_a_block(const Sema* s, u32 decl) {
    const Decl& d = s->p->decls.data[decl];
    const ScopeKind home = s->p->scopes.data[d.scope].kind;
    return d.kind == DeclKind::Var && home != ScopeKind::Namespace && home != ScopeKind::Class;
}

bool has_specifier(Sema* s, u32 decl, Kw kw) {
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr) return false;
    for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
        Tok kind = tok_at(s, tok).kind;
        if (kind == Tok::Less) {
            // (A specifier may follow the type: "TDesc<N, Ts...> static const D(...)". What is
            // between the angle brackets is the type's.)
            u32 after = skip_template_args(s, tok);
            if (after == 0 || after > sx->spec_end) return false;
            tok = after - 1;
            continue;
        }
        if (kind == Tok::LBrace) {
            // (The body of a class defined with it, "struct A { static constexpr int K = 1; } a;":
            // its members' specifiers.)
            tok = skip_group(s, tok, sx->spec_end) - 1;
            continue;
        }
        if (kind == Tok::LParen) {
            // What is in parentheses is an attribute's or a decltype's, not a specifier:
            // "__attribute__((...)) static inline void f()". (But "__declspec(thread)" is
            // thread_local, and GNU's "__thread" too, below.)
            if (kw == Kw::thread_local_ && tok > sx->spec_first && kw_at(s, tok - 1) == Kw::declspec && tok + 2 < sx->spec_end &&
                tok_at(s, tok + 1).kind == Tok::Identifier && str_eq(ident_text(s, tok_at(s, tok + 1).ident), str_lit("thread")) &&
                tok_at(s, tok + 2).kind == Tok::RParen) {
                return true;
            }
            // (A variable of a block that is imported, "__declspec(dllimport) int n;", is the DLL's: extern, as clang-cl has it.)
            const bool may_import = kw == Kw::extern_ && tok > sx->spec_first && (kw_at(s, tok - 1) == Kw::declspec || kw_at(s, tok - 1) == Kw::attribute) && variable_of_a_block(s, decl) && sema_declspec_own(s, decl, str_lit("dllimport"));
            u32 depth = 0;
            for (; tok < sx->spec_end; ++tok) {
                Tok inner = tok_at(s, tok).kind;
                if (may_import && inner == Tok::Identifier && str_eq(ident_text(s, tok_at(s, tok).ident), str_lit("dllimport"))) return true;
                if (inner == Tok::LParen) ++depth;
                if (inner == Tok::RParen && --depth == 0) break;
            }
            continue;
        }
        if (kw_at(s, tok) == kw || (kw == Kw::thread_local_ && kw_at(s, tok) == Kw::thread)) return true;
    }
    return false;
}

// Whether an object of `type` has a member declared mutable, in itself, a member, a base or an
// element: it is written through a const one ("mutable uint64 PackedName" of a constexpr
// FLazyName, which Resolve() caches in it), so a const variable of it is not a constant.
bool has_mutable_member(Sema* s, QualType type, u32 depth) {
    if (depth > 16 || type == 0 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Array) return has_mutable_member(s, c.a, depth + 1);
    if (c.kind != TypeKind::Record) return false;
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    if (layout == nullptr) return false;
    for (u32 i = 0; i < layout->base_count; ++i) {
        const BasePlace b = s->bases.data[layout->first_base + i];
        if (has_mutable_member(s, type_record(s, b.decl, b.inst), depth + 1)) return true;
    }
    for (u32 i = 0; i < layout->field_count; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        if (has_specifier(s, field, Kw::mutable_)) return true;
        if (has_mutable_member(s, decl_type(s, field, layout->inst), depth + 1)) return true;
    }
    return false;
}

namespace {

// Whether the addresses `a` and `b` are of one function that is declared in functions, "void h();" in the bodies of two, or in
// one and in the namespace: each declaration's own number is its address's value.
static bool declared_in_functions(Sema* s, const Value& a, const Value& b) {
    const Parser* p = s->p;
    if (a.type == 0 || b.type == 0 || a.object != 0 || b.object != 0 || ((canonical(s, a.type) ^ canonical(s, b.type)) & ~kQualMask) != 0) return false;
    const Type pointer = canonical_type(s, a.type);
    if (pointer.kind != TypeKind::Pointer || is_unresolved(s, pointer.a) || canonical_type(s, pointer.a).kind != TypeKind::Function) return false;
    const u32 one = static_cast<u32>(a.bits);
    const u32 other = static_cast<u32>(b.bits);
    if (one == 0 || other == 0 || one >= p->decls.count || other >= p->decls.count) return false;
    const Decl& x = p->decls.data[one];
    const Decl& y = p->decls.data[other];
    if (x.kind != DeclKind::Function || y.kind != DeclKind::Function || x.name != y.name) return false;
    // (What is declared in a function is a member of the namespace around it.)
    auto space = [&](const Decl& d) {
        u32 scope = d.scope;
        if (p->scopes.data[scope].kind == ScopeKind::Class) return 0u;
        while (scope > 1 && p->scopes.data[scope].kind != ScopeKind::Namespace) scope = p->scopes.data[scope].parent;
        return scope;
    };
    return ((x.flags | y.flags) & kDeclLocal) != 0 && space(x) != 0 && space(x) == space(y);
}

// Pointer arithmetic and comparison: a pointer into an array and an integer, or two pointers.
bool pointer_binary(Eval* e, Tok op, Value a, Value b, Value* out) {
    Sema* s = e->s;
    if (is_record_value(s, a) || is_record_value(s, b)) return fail(e, Why::Constant);
    auto offset = [](const Value& v) { return v.is_unsigned || v.width == 64 ? v.bits : static_cast<u64>(value_signed(v)); };
    // (Not a pointer into a variable whose contents are not known: its offset is in bytes.)
    if ((opaque_variable_block(s, a.object) || opaque_variable_block(s, b.object)) && a.object != b.object && (op == Tok::Plus || op == Tok::Minus)) return fail(e, Why::Constant);
    if (a.object != 0 && b.object == 0 && (op == Tok::Plus || op == Tok::Minus)) {
        *out = a;
        out->bits = op == Tok::Plus ? a.bits + offset(b) : a.bits - offset(b);
        // (Never before the array's first element: "Name + InOutLen - 1" of Unreal's
        // ParseNumberFromName given "" is no constant, so clang makes FLazyName("") when the
        // program starts.)
        return static_cast<i64>(out->bits) >= 0 || fail(e, Why::Constant);
    }
    if (a.object == 0 && b.object != 0 && op == Tok::Plus) {
        *out = b;
        out->bits = b.bits + offset(a);
        return static_cast<i64>(out->bits) >= 0 || fail(e, Why::Constant);
    }
    if (a.object != 0 && b.object != 0 && a.object == b.object) {
        if (op == Tok::Minus) {
            // ("&ga[4] - &ga[1]" of a variable whose contents are not known: the offsets are in bytes, the difference in elements.)
            if (opaque_variable_block(s, a.object)) return fail(e, Why::Constant);
            *out = make_value(a.bits - b.bits, 64, false);
            return true;
        }
        Value x = make_value(a.bits, 64, false);
        Value y = make_value(b.bits, 64, false);
        return apply_binary(s, op, x, y, out) || fail(e, Why::Constant);
    }
    // Two arrays, or an array and the null pointer: never equal.
    if ((op == Tok::EqualEqual || op == Tok::ExclaimEqual) && (a.object != b.object) && (a.object != 0 || a.bits == 0) && (b.object != 0 || b.bits == 0)) {
        *out = bool_value(s, op == Tok::ExclaimEqual);
        return true;
    }
    return fail(e, Why::Constant);
}

bool eval(Eval* e, u32 node, Value* out, u32 depth);

// Whether element `index` of the array the expression at `node` names is outside that array, by its type; `end`: or the place after its last.
static bool outside_array(Eval* e, u32 node, u64 index, bool end, u32 depth) {
    Sema* s = e->s;
    QualType named = expression_type(e, node, depth + 1);
    if (named == 0) {
        bool invalid = false;
        named = unevaluated_expr(s, node, e->env, &invalid).type;
    }
    if (named == 0 || is_unresolved(s, named)) return false;
    Type row = canonical_type(s, named);
    if (row.kind == TypeKind::LValueRef || row.kind == TypeKind::RValueRef) row = is_unresolved(s, row.a) ? Type{} : canonical_type(s, row.a);
    return row.kind == TypeKind::Array && !(row.flags & (kTypeIncomplete | kTypeVariable)) && row.b != 0 && (index > row.b || (index == row.b && !end));
}

// Whether the block of `slots` holds an array of arrays or an object: past the end of one of its arrays is what follows it there.
static bool holds_rows(Sema* s, const Value* slots) {
    const QualType whole = slots[-1].type;
    if (whole == 0 || is_unresolved(s, whole)) return false;
    const Type c = canonical_type(s, whole);
    return c.kind == TypeKind::Record || (c.kind == TypeKind::Array && canonical_type(s, c.a).kind == TypeKind::Array);
}


// Where a local variable or an element of a local array is kept, for an expression that names
// one: "x", "a[i]", "p[i]". Null, having failed, for anything else.
// An element of a member array of numbers, "x.w[1]": its slot in the object. `handled` is
// false if the array is no such member. (Out of place_of, as exec_range_for is out of exec.)
static Value* member_element(Eval* e, u32 array_node, u32 index_node, u32 depth, bool* handled) {
    Sema* s = e->s;
    u32 object = 0;
    u32 at = 0;
    QualType type = 0;
    u64 length = 0;
    Eval probe = *e;
    Value* slots = member_slot(&probe, array_node, &object, &at, &type, depth + 1) ? block_slots(e, object, &length) : nullptr;
    const Type tc = slots != nullptr ? canonical_type(s, type) : Type{};
    if (tc.kind != TypeKind::Array || slot_count(s, tc.a, 0) != 1 || canonical_type(s, tc.a).kind == TypeKind::Record) return nullptr;
    *handled = true;
    Value index = {};
    if (!eval(e, index_node, &index, depth + 1) || index.object != 0) {
        fail(e, Why::Call);
        return nullptr;
    }
    u64 k = index.is_unsigned || index.width == 64 ? index.bits : static_cast<u64>(value_signed(index));
    slots = block_slots(e, object, &length);
    if (slots != nullptr && k < tc.b && at + k < length) return &slots[at + k];
    fail(e, Why::Call);
    return nullptr;
}

static bool subscript_operator(Sema* s, u32 found, u32 inst, bool reading, u32* chosen, QualType* fn_type);
bool run_function(Eval* e, u32 chosen, u32 body_inst, QualType fn_type, Value* args, u32 argc, Value this_value, Value* out, u32 depth);
static bool run_function_impl(Eval* e, u32 chosen, u32 body_inst, QualType fn_type, Value* args, u32 argc, Value this_value, Value* out, u32 depth);

static bool run_operator_at(Eval* e, u32 fn, u32 fn_inst, QualType fn_type, Value* args, const u32* nodes, u32 argc, Value this_value, Value* out, u32 depth, const Value* named = nullptr, const QualType* named_types = nullptr);

// The element "r[i]" names for an object of a class with an operator[] that returns a
// reference: where that function's return statement points, "return data[i];". Null, having
// failed, if it is not that. `handled` is false if the base is no such object. (Out of
// place_of, as member_element is.)
static Value* class_element(Eval* e, u32 base_node, u32 index_node, u32 depth, bool* handled) {
    Sema* s = e->s;
    Value object = {};
    Eval probe = *e;
    Attempt attempt = {};
    attempt_begin(e, &attempt);
    const bool known = eval(&probe, base_node, &object, depth + 1);
    attempt_end(e, &attempt);
    if (!known || !is_record_value(s, object) || canonical_type(s, object.type).kind != TypeKind::Record) {  // (or a vector's element)
        attempt_again(e, attempt);
        return nullptr;
    }
    *handled = true;
    const Type bc = canonical_type(s, object.type);
    u32 found = 0;
    u32 inst = 0;
    u32 chosen = 0;
    QualType fn_type = 0;
    Why why = Why::None;
    Value index = {};
    if (lookup_in_class(s, bc.a, bc.d, kNameOperatorSubscript, &found, &inst, &why, 0) != Found::Yes || !subscript_operator(s, found, inst, false, &chosen, &fn_type) ||
        canonical_type(s, canonical_type(s, fn_type).a).kind != TypeKind::LValueRef || !eval(e, index_node, &index, depth + 1) || index.object != 0) {
        fail(e, Why::Call);
        return nullptr;
    }
    QualType pt = s->type_lists.data[canonical_type(s, fn_type).b];
    if (!is_unresolved(s, pt)) {
        const Type ct = canonical_type(s, pt);
        bool ok = false;
        index = convert_to(s, index, ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef ? ct.a : pt, &ok);
        if (!ok) {
            fail(e, Why::Call);
            return nullptr;
        }
    }
    Value* place = nullptr;
    Value given = {};
    Value** saved = e->returned_place;
    e->returned_place = &place;
    const bool ran = run_operator_at(e, chosen, inst, fn_type, &index, &index_node, 1, object, &given, depth);
    e->returned_place = saved;
    if (!ran || place == nullptr) {
        fail(e, Why::Call);
        return nullptr;
    }
    return place;
}

static bool condition_value(Eval* e, const Value& v, u32 node, bool* out, u32 depth);
bool eval_call_in(Eval* e, const Node& n, Value* out, u32 depth);

// Whether the lvalue at `node` names a place with nothing written on the way: evaluated twice, it is the
// same one.
static bool plain_place(const Parser* p, u32 node, u32 depth) {
    if (node == 0) return true;
    if (depth > 16) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Name: case NodeKind::Number: case NodeKind::Char: case NodeKind::This: return true;
        case NodeKind::Paren: case NodeKind::Member: return plain_place(p, n.first, depth + 1);
        case NodeKind::NamedCast: case NodeKind::CStyleCast: return plain_place(p, n.last, depth + 1);
        case NodeKind::Unary: return static_cast<Tok>(n.op) != Tok::PlusPlus && static_cast<Tok>(n.op) != Tok::MinusMinus && plain_place(p, n.first, depth + 1);
        case NodeKind::Subscript: case NodeKind::Binary: return plain_place(p, n.first, depth + 1) && plain_place(p, n.last, depth + 1);
        default: return false;
    }
}

// Whether the expression at `node` is an object of a class.
static bool class_operand(Eval* e, u32 node) {
    Sema* s = e->s;
    if (s->p->nodes.data[node].kind == NodeKind::This) return false;
    bool invalid = false;
    const Expr x = unevaluated_expr(s, node, e->env, &invalid);
    return x.type != 0 && !is_unresolved(s, x.type) && canonical_type(s, x.type).kind == TypeKind::Record;
}

static bool class_unary(Eval* e, u32 node, const Value& object, Value* out, u32 depth);

static bool opaque_place(Eval* e, u32 node, Value* out, QualType* type, u32 depth);

// The stand-in for the number or the pointer of type `type` at `at`, in a variable of static storage: the slot of what it holds, *known,
// or, where that is null, a value that is not known. Null if it is of another type, or there is no room.
static Value* make_stand_in(Eval* e, Value at, QualType type, const Value* known) {
    Sema* s = e->s;
    Cells* cells = e->cells;
    const TypeKind kind = canonical_type(s, type).kind;
    if (kind != TypeKind::Builtin && kind != TypeKind::Enum && kind != TypeKind::Pointer) return nullptr;
    at.type = type_pointer(s, canonical(s, type));
    for (u32 head = cells->cap; head < cells->end; head += 1 + static_cast<u32>(cells->data[head].bits)) {
        const Value* made = cells->data + head;
        if (made->object == kStandIn && made[2].object == at.object && made[2].bits == at.bits && made[2].type == at.type) return cells->data + head + 1;
    }
    Value held = {};
    if (known != nullptr) {
        held = *known;
    } else {
        held = unknown_value();
        held.type = canonical(s, type) & ~kQualMask;
    }
    end_reclaim(e);
    if (cells->count + 3 > cells->cap) return nullptr;
    cells->cap -= 3;
    Value* block = cells->data + cells->cap;
    block[0] = make_value(2, 64, true);
    block[0].object = kStandIn;
    block[1] = held;
    block[2] = at;
    return block + 1;
}

// The stand-in for the number or the pointer that the lvalue at `node` is, in a variable of static storage: the slot of what it holds.
// Null if it is none, or there is no room. `known`, unless null: what it holds, a slot of a constant's.
static Value* stand_in(Eval* e, u32 node, const Value* known, u32 depth) {
    Sema* s = e->s;
    Cells* cells = e->cells;
    if (cells == nullptr || !cells->for_image) return nullptr;
    const NodeKind form = s->p->nodes.data[node].kind;
    if (form != NodeKind::Name && form != NodeKind::Member && form != NodeKind::Subscript && form != NodeKind::Unary) return nullptr;
    Eval probe = *e;
    Value at = {};
    QualType type = 0;
    if (!opaque_place(&probe, node, &at, &type, depth + 1)) {
        // (An element of a constant array, "Table[2]" or "*(Table + 2)", or a member of one.)
        const u32 first = s->p->nodes.data[node].first;
        Value by = {};
        probe = *e;
        if (known == nullptr) return nullptr;
        if (form == NodeKind::Subscript || form == NodeKind::Unary) {
            if (!eval(&probe, first, &at, depth + 1) || is_record_value(s, at)) return nullptr;
        } else {
            u32 object = 0;
            u32 slot = 0;
            if (!member_slot(&probe, node, &object, &slot, &type, depth + 1)) return nullptr;
            at = make_value(slot, 64, true);
            at.object = object;
        }
        if (!variable_block(s, at.object)) return nullptr;
        if (form == NodeKind::Subscript && (!eval(&probe, s->p->nodes.data[first].next, &by, depth + 1) || by.object != 0)) return nullptr;
        at.bits += by.is_unsigned || by.width == 64 ? by.bits : static_cast<u64>(value_signed(by));
        u64 length = 0;
        const Value* slots = block_slots(e, at.object, &length);
        type = scalar_lvalue_type(e, node);
        if (at.bits >= length || slots + at.bits != known || type == 0) return nullptr;
    }
    Value held = {};
    probe = *e;
    if (known == nullptr && (form == NodeKind::Name || form == NodeKind::Member) && eval(&probe, node, &held, depth + 1)) known = &held;
    return make_stand_in(e, at, type, known);
}

// eval of what a reference is to be bound to: also an object in a variable of static storage whose contents are not known.
static bool eval_referent(Eval* e, u32 node, Value* out, u32 depth) {
    const Why why = e->why;
    const u8 never = e->never;
    const bool for_image = e->cells != nullptr && e->cells->for_image && node != 0;
    const Node n = for_image ? e->s->p->nodes.data[node] : Node{};
    if (n.kind == NodeKind::Paren) return eval_referent(e, n.first, out, depth + 1);
    if (n.kind == NodeKind::Conditional && class_operand(e, node)) {
        const u32 yes = e->s->p->nodes.data[n.first].next;
        Value cond = {};
        bool taken = false;
        if (!eval(e, n.first, &cond, depth + 1) || !condition_value(e, cond, n.first, &taken, depth)) return false;
        return eval_referent(e, taken ? yes : n.last, out, depth + 1);
    }
    const bool known = eval(e, node, out, depth);
    // (A constant's object is the variable's: a copy of it is what eval gives.)
    if (!for_image || (known && (!is_record_value(e->s, *out) || !(out->object & kValuePersist) || variable_block(e->s, out->object)))) return known;
    if (n.kind == NodeKind::Call) return known;  // (nothing more is to be had by calling it again)
    Eval probe = *e;
    probe.why = Why::None;
    Value at = {};
    QualType type = 0;
    if (!opaque_place(&probe, node, &at, &type, depth + 1) || canonical_type(e->s, type).kind != TypeKind::Record) return known;
    *out = at;
    out->type = canonical(e->s, type) & ~kQualMask;
    e->why = why;
    e->never = never;
    return true;
}

Value* place_of(Eval* e, u32 node, u32 depth);
static Value* find_place(Eval* e, u32 node, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 64) {
        fail(e, Why::Call);
        return nullptr;
    }
    const Node n = p->nodes.data[node];
    if (n.kind == NodeKind::Paren) return place_of(e, n.first, depth + 1);
    e->member_bits = 0;
    if (n.kind == NodeKind::Member || names_pointed_member(n) || (n.kind == NodeKind::Name && n.ref != 0 && p->decls.data[n.ref].kind == DeclKind::Field)) {
        // A member of an object the evaluator holds, of a scalar type.
        u32 object = 0;
        u32 at = 0;
        QualType type = 0;
        u64 length = 0;
        u32 width = 0;
        Value* slots = member_slot(e, node, &object, &at, &type, depth + 1, &width) ? block_slots(e, object, &length) : nullptr;
        e->member_bits = width;
        e->member_type = type;
        if (slots != nullptr && at < length && slot_count(s, type, 0) == 1 && canonical_type(s, type).kind != TypeKind::Record) return &slots[at];
        fail(e, Why::Call);
        return nullptr;
    }
    if (n.kind == NodeKind::Name && n.ref != 0 && e->frame != nullptr) {
        for (u32 i = e->frame->count; i-- > 0;) {
            if (e->frame->decls[i] != n.ref) continue;
            Value* held = referred(e, &e->frame->values[i]);
            return held != nullptr && held->width != 0 ? held : nullptr;  // (a pointer into an array too: "p++" moves it along)
        }
    }
    if (n.kind == NodeKind::Subscript && n.first != 0) {
        u32 index_node = p->nodes.data[n.first].next;
        const Node& array_node = p->nodes.data[n.first];
        if (index_node != 0 && (array_node.kind == NodeKind::Member || (array_node.kind == NodeKind::Name && array_node.ref != 0 && p->decls.data[array_node.ref].kind == DeclKind::Field))) {
            bool handled = false;
            Value* element = member_element(e, n.first, index_node, depth, &handled);
            if (handled) return element;
        }
        if (index_node != 0 && p->nodes.data[index_node].next == 0) {
            bool handled = false;
            Value* element = class_element(e, n.first, index_node, depth, &handled);
            if (handled) return element;
        }
        Value base = {};
        Value index = {};
        if (index_node == 0 || p->nodes.data[index_node].next != 0 || !eval(e, n.first, &base, depth + 1) || !eval_operand(e, index_node, Tok::None, &index, depth + 1)) {
            fail(e, Why::Call);
            return nullptr;
        }
        // ("1[a]" is "a[1]".)
        if (base.object == 0 && index.object != 0 && !is_record_value(s, index)) {
            const Value number = base;
            base = index;
            index = number;
        }
        to_contents(s, &base);
        u64 length = 0;
        Value* slots = index.object == 0 && !is_record_value(s, base) ? block_slots(e, base.object, &length) : nullptr;
        if (slots != nullptr) {
            const u64 by = index.is_unsigned || index.width == 64 ? index.bits : static_cast<u64>(value_signed(index));
            const u64 at = base.bits + by;
            // (Not past the end of a row, where the next one's begin.)
            const bool within = at < length;
            if ((!within || holds_rows(s, slots)) && outside_array(e, n.first, by, node == e->addressed, depth)) {
                not_constant(e);
                return nullptr;
            }
            if (within) return &slots[at];
        }
    }
    if (n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Star && n.first != 0 && !class_operand(e, n.first)) {
        // "*p" of a pointer into an array the evaluator holds: that element, as "p[0]" is.
        // (std::copy_n's "*_UDest = *_UFirst".)
        Value base = {};
        if (!eval(e, n.first, &base, depth + 1)) return nullptr;
        to_contents(s, &base);
        u64 length = 0;
        Value* slots = !is_record_value(s, base) && base.object != 0 ? block_slots(e, base.object, &length) : nullptr;
        // (Of a number or a pointer: by the type "*p" has, or, where that is not known here
        // ("auto u = p;"), by what the element holds now.)
        QualType held = slots != nullptr ? expression_type(e, node, depth + 1) : 0;
        bool scalar = held != 0 && !is_unresolved(s, held) ? slot_count(s, held, 0) == 1 && canonical_type(s, held).kind != TypeKind::Record
                                                           : slots != nullptr && base.bits < length && slots[base.bits].width != 0 && !is_record_value(s, slots[base.bits]);
        if (scalar && base.bits < length) return &slots[base.bits];
    }
    Value object = {};
    const bool of_object = n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Star && n.first != 0 && e->cells != nullptr && p->nodes.data[n.first].kind != NodeKind::This &&
                           class_operand(e, n.first) && eval(e, n.first, &object, depth + 1) && is_record_value(s, object);
    if (n.kind == NodeKind::Call || of_object) {
        // "id(x)" of a function that returns a reference, "*it" by its class's operator*: what its return statement names.
        Value* place = nullptr;
        Value given = {};
        Value** saved = e->returned_place;
        e->returned_place = &place;
        e->call_node = node;
        const bool ran = of_object ? class_unary(e, node, object, &given, depth + 1) : e->cells != nullptr && eval_call_in(e, n, &given, depth + 1);
        e->returned_place = saved;
        Value entry = {};
        if (ran && place != nullptr && (place_entry(e, place, &entry) || is_persistent_slot(s, place))) return place;
    }
    if (n.kind == NodeKind::Conditional && n.first != 0) {
        // "c ? a : b" of two lvalues of one type.
        const u32 yes = p->nodes.data[n.first].next;
        Value cond = {};
        bool taken = false;
        if (yes != 0 && yes != n.last && p->nodes.data[yes].next == n.last && eval(e, n.first, &cond, depth + 1) && condition_value(e, cond, n.first, &taken, depth)) {
            return place_of(e, taken ? yes : n.last, depth + 1);
        }
    }
    if (((n.kind == NodeKind::Assign) || (n.kind == NodeKind::Unary && (static_cast<Tok>(n.op) == Tok::PlusPlus || static_cast<Tok>(n.op) == Tok::MinusMinus))) && plain_place(p, n.first, 0)) {
        // "x += 2", "++x": x, once that is done.
        Value written = {};
        if (eval(e, node, &written, depth + 1)) return place_of(e, n.first, depth + 1);
    }
    if ((n.kind == NodeKind::NamedCast || n.kind == NodeKind::CStyleCast) && n.last != 0) {
        // "static_cast<T&&>(x)": x, of the same type.
        bool invalid = false;
        const Expr cast = unevaluated_expr(s, node, e->env, &invalid);
        const Expr operand = cast.type != 0 && cast.category != kPrvalue ? unevaluated_expr(s, n.last, e->env, &invalid) : Expr{};
        if (operand.type != 0 && operand.category != kPrvalue && (canonical(s, cast.type) & ~kQualMask) == (canonical(s, operand.type) & ~kQualMask)) return place_of(e, n.last, depth + 1);
    }
    fail(e, Why::Call);
    return nullptr;
}

Value* place_of(Eval* e, u32 node, u32 depth) {
    const Why why = e->why;
    const u8 never = e->never;
    Value* place = find_place(e, node, depth);
    if (e->cells != nullptr && e->cells->for_image && (place == nullptr || is_persistent_slot(e->s, place))) {
        Value* stand = stand_in(e, node, place, depth);
        if (stand != nullptr) {
            e->why = why;
            e->never = never;
            return stand;
        }
    }
    if (place == nullptr || e->member_use == kUseNamed || place_in_use(e, node, place, depth)) return place;
    fail(e, Why::Constant);
    return nullptr;
}

// For reference `out` to the lvalue at `node`, of type `type`, a number or a pointer: its place as a
// frame's entry says it; or its value, where a constant holds it, or (`is_const`) where only that
// is known. False, having failed, if it is none of them.
static bool refer_to(Eval* e, u32 node, QualType type, bool is_const, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Why why = e->why;
    const auto never = e->never;
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    if (node == 0) return fail(e, Why::Call);
    const u8 use = e->member_use;
    e->member_use = kUseNamed;
    Value* place = place_of(e, node, depth + 1);
    e->member_use = use;
    if (place != nullptr) {
        if (place->width == 0 && place->object == 0 && place->type == 0 && place_in_use(e, node, place, depth)) {
            // (Of an object given no value yet, "B x{};": zero.)
            bool ok = false;
            const Value zero = convert_to(s, int_value(0), canonical(s, type) & ~kQualMask, &ok);
            if (!ok) return fail(e, Why::Call);
            if (is_persistent_slot(s, place)) {
                *out = zero;
                return true;
            }
            *place = zero;
        }
        if (place_entry(e, place, out)) return true;
        *out = *place;
        return is_const || is_persistent_slot(s, place) || fail(e, Why::Call);
    }
    if (!is_const || !plain_place(p, node, 0)) return fail(e, Why::Call);
    e->why = why;
    e->never = never;
    return eval(e, node, out, depth + 1);
}

// The type of the number or pointer the expression at `node` is an lvalue (or an xvalue) of; 0 if it
// is none, or that is not known.
static QualType scalar_lvalue_type(Eval* e, u32 node) {
    Sema* s = e->s;
    bool invalid = false;
    const Expr x = unevaluated_expr(s, node, e->env, &invalid);
    if (x.type == 0 || invalid || x.category == kPrvalue) return 0;
    const TypeKind kind = canonical_type(s, x.type).kind;
    return kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Pointer ? canonical(s, x.type) : 0;
}

// Whether reference type `declared` binds directly to an lvalue of type `given`: the same type, but
// for const.
static bool binds_directly(Sema* s, QualType declared, QualType given) {
    if (declared == 0 || given == 0 || is_unresolved(s, declared)) return false;
    const Type c = canonical_type(s, declared);
    return (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) && !is_unresolved(s, c.a) && (canonical(s, c.a) & ~kQualMask) == (canonical(s, given) & ~kQualMask);
}

// A slot of an object no one has written yet, "B x{};" read as "x.w[1]": zero, of the type the
// expression at `node` has (left as it is if that is not a number).
static void unset_as_zero(Eval* e, u32 node, Value* v, u32 depth) {
    Sema* s = e->s;
    QualType held = expression_type(e, node, depth + 1);
    const Type hc = held != 0 && !is_unresolved(s, held) ? canonical_type(s, held) : Type{};
    if (hc.kind == TypeKind::MemberPointer) *v = null_member_pointer(s, held);
    if (hc.kind != TypeKind::Builtin && hc.kind != TypeKind::Enum) return;
    bool ok = false;
    Value zero = convert_to(s, int_value(0), canonical(s, held) & ~kQualMask, &ok);
    if (ok) *v = zero;
}

// Number `v` as the place at `node`, which holds `was`, keeps it: converted to the place's type.
static Value assigned_as(Eval* e, u32 node, const Value& was, const Value& v, u32 depth) {
    Sema* s = e->s;
    QualType type = was.type;
    if (v.object == 0 && v.type != 0 && !is_unresolved(s, v.type)) {
        // A pointer to a member, or "nullptr" to one: its type says which of its numbers is null.
        const Type vc = canonical_type(s, v.type);
        const bool null = vc.kind == TypeKind::Builtin && vc.builtin == Builtin::NullPtr;
        if (vc.kind == TypeKind::MemberPointer || null) {
            const QualType to = type != 0 && !null ? type : expression_type(e, node, depth + 1);
            bool ok = false;
            const Value converted = to != 0 && !is_unresolved(s, to) && canonical_type(s, to).kind == TypeKind::MemberPointer ? convert_to(s, v, canonical(s, to) & ~kQualMask, &ok) : Value{};
            if (ok) return converted;
        }
    }
    if (type == 0) {
        // (A number of 64 bits or an unsigned int says so itself, and one from 0 to 127 is the same in every integer type: most writes
        // are done here. An int's place looks like a short's or an unsigned char's.)
        const bool sure = was.width == 64 || (was.width == 32 && (was.is_unsigned || (v.width == 32 ? v.bits & 0xffffffffu : v.bits) <= 127));
        if (sure && !is_floating(s, v)) return stored_as(was, v);
        type = expression_type(e, node, depth + 1);
        if (type == 0 || is_unresolved(s, type)) return stored_as(was, v);
        const Type c = canonical_type(s, type);
        if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) type = c.a;
    }
    if (is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Builtin) return stored_as(was, v);
    bool ok = false;
    Value converted = convert_to(s, v, canonical(s, type) & ~kQualMask, &ok);
    if (!ok) return stored_as(was, v);
    if (!is_floating(s, converted)) converted.type = was.type;  // (which only a place that already said it has)
    return converted;
}

// "x = v", "x += v", "++x", "x++": the place written, and the expression's own value in *out.
bool eval_write(Eval* e, const Node& n, Value* out, u32 depth) {
    Sema* s = e->s;
    Tok op = static_cast<Tok>(n.op);
    bool stepped = n.kind == NodeKind::Unary || n.kind == NodeKind::Postfix;
    // The value first, then the place, once: "out[n++] = a[i]" steps n once ([expr.ass]/1:
    // the right operand is sequenced before the left).
    Value value = {};
    u8 never = e->never;
    if (!stepped && !eval(e, s->p->nodes.data[n.first].next, &value, depth + 1)) {
        // "p = &f<A>" to a pointer to a function: what it points to is not held here.
        QualType target = op == Tok::Equal ? expression_type(e, n.first, depth + 1) : 0;
        const Type tc = target != 0 && !is_unresolved(s, target) ? canonical_type(s, target) : Type{};
        if (tc.kind != TypeKind::Pointer || canonical_type(s, tc.a).kind != TypeKind::Function) return false;
        e->why = Why::None;
        e->never = never;
        Value* written = place_of(e, n.first, depth + 1);
        if (written == nullptr || is_persistent_slot(s, written)) return fail(e, Why::Call);
        note_write(e, written);
        *written = unknown_value();
        *out = *written;
        return true;
    }
    const u8 use = e->member_use;
    e->member_use = op == Tok::Equal && n.kind == NodeKind::Assign ? kUseAssigned : kUseRead;
    Value* place = place_of(e, n.first, depth + 1);
    e->member_use = use;
    if (place == nullptr) return false;
    if (place->width == 0 && place->object == 0 && place->type == 0 && (op != Tok::Equal || n.kind != NodeKind::Assign)) {
        Value zero = *place;
        unset_as_zero(e, n.first, &zero, depth);  // (which only types the place: it stays where it is)
        if (!is_persistent_slot(s, place)) *place = zero;
    }
    if (is_persistent_slot(s, place)) return fail(e, Why::Call);  // a constant's object
    note_write(e, place);
    // (A bit-field, or an assignment to one, which names it: "(b.f += 7) /= 2".)
    u32 written = n.first;
    while (s->p->nodes.data[written].kind == NodeKind::Paren) written = s->p->nodes.data[written].first;
    const NodeKind form = s->p->nodes.data[written].kind;
    const bool names = form == NodeKind::Member || form == NodeKind::Name || form == NodeKind::Assign || form == NodeKind::Unary || form == NodeKind::Comma || form == NodeKind::Conditional;
    const u32 bits = names ? e->member_bits : 0;
    const QualType bits_type = e->member_type;
    if (stepped) {
        Value before = *place;
        Value after = {};
        if (before.width == kWidthUnknown) return fail(e, Why::Call);
        if (before.object != 0) {
            // A pointer into an array: the next element, or the one before. (Not into a variable whose contents are not known:
            // its offset is in bytes.)
            if (opaque_variable_block(s, before.object)) return fail(e, Why::Call);
            QualType element = 0;
            u64 stride = pointed_stride(e, n.first, &element, nullptr, true, depth);
            if (stride == 0) stride = 1;
            if (op != Tok::PlusPlus && before.bits < stride) return fail(e, Why::Call);
            // (Objects of a class: no further than the end of their array.)
            u64 length = 0;
            if (element != 0 && op == Tok::PlusPlus && (block_slots(e, before.object, &length) == nullptr || before.bits + stride > length)) return fail(e, Why::Call);
            *place = before;
            place->bits = op == Tok::PlusPlus ? before.bits + stride : before.bits - stride;
            *out = n.kind == NodeKind::Postfix ? before : *place;
            return true;
        }
        if (!apply_binary(s, op == Tok::PlusPlus ? Tok::Plus : Tok::Minus, before, int_value(1), &after)) return fail(e, Why::Call);
        *place = bit_field_value(s, assigned_as(e, n.first, before, after, depth), bits_type, bits);
        *out = n.kind == NodeKind::Postfix ? before : *place;
        return true;
    }
    if (op == Tok::Equal && n.kind == NodeKind::Assign && (value.object != 0 || place->object != 0) && !is_record_value(s, value) && !is_record_value(s, *place) &&
        !is_closure_value(s, value)) {
        // A pointer into an array given another, or the null pointer: "_It = _UIt" of MSVC's
        // _Seek_wrapped.
        *place = value.object != 0 ? value : make_value(0, 64, true);
        if (opaque_variable_block(s, value.object)) {
            bool invalid = false;
            const Expr to = unevaluated_expr(s, n.first, e->env, &invalid);
            if (invalid || to.type == 0) return fail(e, Why::Call);
            *place = opaque_as(s, to.type, value);
        } else if (value.type != 0 && canonical_type(s, value.type).kind == TypeKind::Pointer) {
            bool invalid = false;
            const Expr to = unevaluated_expr(s, n.first, e->env, &invalid);
            if (!move_for_void(e, n.last, to.type, place, depth)) return fail(e, Why::Call);
        }
        *out = *place;
        return true;
    }
    if (value.object != 0) return fail(e, Why::Call);
    if (place->object != 0 && !is_record_value(s, *place) && (op == Tok::PlusEqual || op == Tok::MinusEqual) && !opaque_variable_block(s, place->object)) {
        // "p += n": as far as "p = p + n" goes, to the end of its array and no further.
        QualType element = 0;
        u64 stride = pointed_stride(e, n.first, &element, nullptr, true, depth);
        const Value by = scaled(value, stride != 0 ? stride : 1);
        const u64 at = op == Tok::PlusEqual ? place->bits + by.bits : place->bits - by.bits;
        u64 length = 0;
        if (block_slots(e, place->object, &length) == nullptr || at > length) return fail(e, Why::Call);
        place->bits = at;
        *out = *place;
        return true;
    }
    if (place->object != 0) return fail(e, Why::Call);  // a pointer is only stepped
    if (op != Tok::Equal) {
        Tok plain = Tok::None;
        switch (op) {
            case Tok::PlusEqual: plain = Tok::Plus; break;
            case Tok::MinusEqual: plain = Tok::Minus; break;
            case Tok::StarEqual: plain = Tok::Star; break;
            case Tok::SlashEqual: plain = Tok::Slash; break;
            case Tok::PercentEqual: plain = Tok::Percent; break;
            case Tok::AmpEqual: plain = Tok::Amp; break;
            case Tok::PipeEqual: plain = Tok::Pipe; break;
            case Tok::CaretEqual: plain = Tok::Caret; break;
            case Tok::LessLessEqual: plain = Tok::LessLess; break;
            case Tok::GreaterGreaterEqual: plain = Tok::GreaterGreater; break;
            default: return fail(e, Why::Call);
        }
        Value combined = {};
        Value held = *place;
        if (bits != 0) {
            e->member_bits = bits;
            e->member_type = bits_type;
            if (form == NodeKind::Member || form == NodeKind::Name) promote_bit_field(e, written, &held);
        }
        if (place->width == kWidthUnknown || !apply_binary(s, plain, held, value, &combined)) return fail(e, Why::Call);
        value = combined;
    } else if (function_address_value(s, value)) {
        // A function's address, "Funcs[A][B] = &F<A, B>" of PCG's FBroadcastableTypes: as it is,
        // with the type that says it is one (stored_as would take the place's).
        *place = value;
        *out = *place;
        return true;
    }
    *place = bit_field_value(s, assigned_as(e, n.first, *place, value, depth), bits_type, bits);
    *out = *place;
    e->member_bits = bits;  // (which the assignment names)
    e->member_type = bits_type;
    return true;
}

// A local array of arrays, "int a[2][3] = {{1, 2}, {3}};", from its braces `in`: all its numbers in one block, a row after the other.
static bool listed_array(Eval* e, QualType array, u32 list, Value* out, u32 depth);
static bool array_of_arrays(Eval* e, const Node& in, QualType type, Value* pointer, u32 depth) {
    Sema* s = e->s;
    const Type array = canonical_type(s, type);
    if (array.flags & kTypeIncomplete) {
        // ("int a[][2] = {{1, 2}, {3, 4}};": as many as there are.)
        u32 rows = 0;
        for (u32 child = in.first; child != 0; child = s->p->nodes.data[child].next, ++rows) {
            if (s->p->nodes.data[child].kind != NodeKind::InitList) return false;
        }
        type = type_array(s, array.a, rows, false);
    }
    u32 item = in.first;
    if (!new_block(e, type, slot_count(s, type, 0), pointer) || !fill_slots_of(e, type, pointer->object, 0, 0, &item, depth) || item != 0) return false;
    pointer->type = 0;
    return true;
}

bool construct(Eval* e, QualType type, const Value* args, const Expr* typed, u32 argc, Value* out, u32 depth);
Expr value_expr(Sema* s, const Value& v);
bool local_object(Eval* e, QualType type, u32 init, Value* out, u32 depth);

Flow exec(Eval* e, u32 node, Value* result, u32 depth);

// Whether `target` is `root` or stands inside it.
static bool node_has(const Parser* p, u32 root, u32 target, u32 depth) {
    if (root == target) return true;
    if (depth > 96) return false;
    for (u32 c = p->nodes.data[root].first; c != 0; c = p->nodes.data[c].next) {
        if (node_has(p, c, target, depth + 1)) return true;
    }
    return false;
}

// The label of a switch's body that a value jumps to: the "case" whose value it is (`pass` 0) or
// the "default" (`pass` 1), wherever in the body they stand (Duff's device has them inside a loop),
// but not those of a switch inside it. 0 if none; `failed` is set where a label is not read.
static u32 switch_label(Eval* e, u32 node, u64 wanted, u32 pass, bool* failed, u32 depth) {
    const Parser* p = e->s->p;
    if (depth > 96) {
        *failed = true;
        return 0;
    }
    for (u32 c = p->nodes.data[node].first; c != 0; c = p->nodes.data[c].next) {
        const Node& n = p->nodes.data[c];
        if (n.kind == NodeKind::Switch) continue;
        if (n.kind == NodeKind::Default && pass == 1) return c;
        if (n.kind == NodeKind::Case) {
            if (n.op != 0 || n.first == 0) {
                *failed = true;
                return 0;
            }
            if (pass == 0) {
                Value at = {};
                if (!eval_operand(e, n.first, Tok::None, &at, depth + 1) || is_record_value(e->s, at)) {
                    *failed = true;
                    return 0;
                }
                u64 value = at.is_unsigned || at.width == 64 ? at.bits : static_cast<u64>(value_signed(at));
                if (value == wanted) return c;
            }
        }
        u32 inside = switch_label(e, c, wanted, pass, failed, depth + 1);
        if (inside != 0 || *failed) return inside;
    }
    return 0;
}

// An array of characters in e's cells from the string literal at `text`: its characters, the
// terminating zero among them, and zeros after them ([dcl.init.string]). *out points to the first.
static bool array_of_characters(Eval* e, const Type& array, u32 text, Value* out, u32 depth) {
    Sema* s = e->s;
    Cells* cells = e->cells;
    Value literal = {};
    if (!eval(e, text, &literal, depth)) return false;
    u64 have = 0;
    const Value* from = block_slots(e, literal.object, &have);
    if (from == nullptr || literal.bits > have) return fail(e, Why::Call);
    u64 length = have - literal.bits;
    u64 count = (array.flags & kTypeIncomplete) ? length : array.b;
    // (A zero that does not fit is left out, "char t[3] = "abc"" of C.)
    if (count + 1 < length || cells->count + count + 1 > cells->cap) return fail(e, Why::Call);
    u32 base = cells->count++;
    for (u64 i = 0; i < count; ++i) {
        bool ok = true;
        Value given = i < length ? from[literal.bits + i] : make_value(0, 64, false);
        cells->data[cells->count++] = convert_to(s, given, array.a, &ok);
        if (!ok) return fail(e, Why::Call);
    }
    cells->data[base] = make_value(count, 64, true);
    *out = make_value(0, 64, true);
    out->object = base + 1;
    return true;
}

// "unsigned w[4] = {1}": the elements of `array` past the `*length` listed, zero, appended to
// the cells. (Out of exec, as exec_range_for is.)
static bool zero_rest(Eval* e, const Type& array, u64* length) {
    Cells* cells = e->cells;
    bool ok = false;
    Value zero = convert_to(e->s, make_value(0, 64, true), array.a, &ok);
    if (!ok || array.b - *length > cells->cap - cells->count) return false;
    for (; *length < array.b; ++*length) cells->data[cells->count++] = zero;
    return true;
}

// "unsigned w[4];": a local array of numbers given no initializer, each element unset until it
// is written. (Out of exec, as exec_range_for is.)
static bool unset_array(Eval* e, u32 decl, QualType type) {
    Sema* s = e->s;
    const Type array = canonical_type(s, type);
    const Type element = is_unresolved(s, array.a) ? Type{} : canonical_type(s, array.a);
    Cells* cells = e->cells;
    if (cells == nullptr || (array.flags & kTypeIncomplete) || (element.kind != TypeKind::Builtin && element.kind != TypeKind::Enum) ||
        array.b > cells->cap - cells->count - 1) {
        return false;
    }
    u32 base = cells->count;
    cells->data[base] = make_value(array.b, 64, true);
    for (u32 i = 0; i < array.b; ++i) cells->data[base + 1 + i] = Value{};
    cells->count += 1 + array.b;
    Value pointer = make_value(0, 64, true);
    pointer.object = base + 1;
    e->frame->decls[e->frame->count] = decl;
    e->frame->values[e->frame->count] = pointer;
    ++e->frame->count;
    return true;
}

// Whether `node` names a variable or a parameter of the function being run that is no reference to another
// object: returned, it is moved from. (*is_const: and declared const.)
static bool names_own_local(const Eval* e, u32 node, bool* is_const) {
    const Parser* p = e->s->p;
    for (u32 steps = 0; node != 0 && steps < 8 && p->nodes.data[node].kind == NodeKind::Paren; ++steps) node = p->nodes.data[node].first;
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Name || e->frame == nullptr) return false;
    const u32 decl = p->nodes.data[node].ref;
    for (u32 i = e->frame->captures; decl != 0 && i < e->frame->count; ++i) {
        if (e->frame->decls[i] != decl) continue;
        const QualType type = decl_type(e->s, decl, e->env.inst);
        if (type == 0 || is_unresolved(e->s, type)) return false;
        const Type c = canonical_type(e->s, type);
        *is_const = (qt_quals(canonical(e->s, c.kind == TypeKind::RValueRef ? c.a : type)) & kQualConst) != 0;
        return c.kind != TypeKind::LValueRef;
    }
    return false;
}

// The object `*result` that "return node;" gives where an object of its class is returned by value.
static bool returned_object(Eval* e, u32 node, Value* result, u32 depth) {
    bool is_const = false;
    u8 category = kPrvalue;
    if (names_own_local(e, node, &is_const)) {
        category = static_cast<u8>(kXvalue | (is_const ? u32{kNamedConst} : 0u));
    } else {
        category = object_category(e, node, *result);
    }
    return category == kPrvalue || copy_constructed(e, result->type, *result, category, result, depth + 1);
}

// Whether the function being evaluated returns an lvalue reference.
static bool returns_reference(Eval* e) {
    Sema* s = e->s;
    if (e->env.of == 0 || s->p->decls.data[e->env.of].kind != DeclKind::Function) return false;
    const QualType type = decl_type(s, e->env.of, e->env.inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    return ft.kind == TypeKind::Function && !is_unresolved(s, ft.a) && canonical_type(s, ft.a).kind == TypeKind::LValueRef;
}

// What a function returns, as its declared type holds it: a number for a class, "return 0;"
// from a function that returns _Base128, or an object of another class, "return never_t();"
// from one that returns blocking_t, made by the class's converting constructor. (Out of exec,
// as exec_range_for is.)
static bool returned_as_declared(Eval* e, u32 node, Value* result, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    bool record = is_record_value(s, *result);
    if (e->closure != 0) {
        if (!record || !has_own_life(s, result->type)) return true;
        QualType function = e->closure_function;
        if (function == 0) {
            Typer t = {};
            t.s = s;
            function = body_closure_function(&t, e->closure, nullptr, e->frame->args);
        }
        const Type ft = function != 0 && !is_unresolved(s, function) ? canonical_type(s, function) : Type{};
        if (ft.kind != TypeKind::Function || is_unresolved(s, ft.a) || canonical_type(s, ft.a).kind != TypeKind::Record) return true;
        return returned_object(e, node, result, depth);
    }
    if (e->env.of == 0 || p->decls.data[e->env.of].kind != DeclKind::Function) return true;
    const TypeKind held = result->type != 0 ? canonical_type(s, result->type).kind : TypeKind::Builtin;
    bool number = !record && result->width != 0 && result->object == 0 && e->cells != nullptr && (held == TypeKind::Builtin || held == TypeKind::Enum);
    const bool pointer = !record && result->object != 0 && held == TypeKind::Pointer;
    if (!record && !number && !pointer) return true;
    QualType fn_type = decl_type(s, e->env.of, e->env.inst);
    const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
    if (pointer) return ft.kind != TypeKind::Function || move_for_void(e, node, ft.a, result, depth);
    QualType returned = ft.kind == TypeKind::Function && !is_unresolved(s, ft.a) ? canonical(s, ft.a) & ~kQualMask : 0;
    if (returned == 0 || type_of(s, returned).kind != TypeKind::Record) return true;
    if (record && returned == (canonical(s, result->type) & ~kQualMask)) {
        return !has_own_life(s, returned) || returned_object(e, node, result, depth);
    }
    Value given = *result;
    Expr typed = value_expr(s, given);
    return construct(e, returned, &given, &typed, 1, result, depth + 1);
}

// "r.begin()" or "r.end()" of an object the evaluator holds, by the member of that name that
// takes nothing (the const one, if there are two): the pointer it gives. *found_one says whether there is one that gives a pointer.
static bool range_end_pointer(Eval* e, const Value& range, Str word, Value* out, QualType* returns, bool* found_one, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Type c = canonical_type(s, range.type);
    StrId id = {};
    u32 found = 0;
    u32 inst = 0;
    Why why = Why::None;
    *found_one = false;
    if (c.kind != TypeKind::Record || !strtab_find(&p->pp->session->idents, word, &id) || lookup_in_class(s, c.a, c.d, id.value, &found, &inst, &why, 0) != Found::Yes) return false;
    u32 chosen = 0;
    QualType fn_type = 0;
    for (u32 x = found, steps = 0; x != 0 && steps < 16; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& d = p->decls.data[x];
        if (d.scope != p->decls.data[found].scope || d.name != id.value || d.kind != DeclKind::Function) continue;
        QualType type = decl_type(s, x, inst);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || ft.c != 0) continue;
        if (chosen != 0 && !(ft.flags & kTypeConst)) continue;
        chosen = x;
        fn_type = type;
    }
    if (chosen == 0) return false;
    *returns = canonical_type(s, fn_type).a;
    if (is_unresolved(s, *returns) || canonical_type(s, *returns).kind != TypeKind::Pointer) return false;
    *found_one = true;
    if (!is_constexpr_function(s, chosen)) return false;
    Value none[1] = {};
    // (Null where an empty list begins and ends.)
    return run_function(e, chosen, inst, fn_type, none, 0, range, out, depth + 1) && !is_record_value(s, *out) && (out->object != 0 || (out->width != 0 && out->bits == 0));
}

static bool bind_names(Eval* e, u32 whole, u32 node, Value object, QualType element, u32 count, u32 depth);
static bool call_evaluated(Eval* e, u32 fn, u32 inst, const Value* operands, const u8* categories, u32 count, Value* out, u32 depth);
static bool compare_by(Eval* e, u32 by, u32 by_inst, Tok op, Value a, Value b, int* answer, u32 depth);
static Tok declared_reference(Sema* s, u32 decl, QualType type);

// The variable of range-based for `rf` given `v`, what "*it" gives.
static bool bind_element(Eval* e, const RangeFor& rf, Value v, u32 depth) {
    Sema* s = e->s;
    const u32 var = rf.variable;
    const Expr& x = rf.element;
    QualType type = decl_type(s, var, e->env.inst);
    if (type != 0 && is_unresolved(s, type)) type = 0;
    const Tok reference = declared_reference(s, var, type);
    if (e->frame->count + 2 > e->frame->cap || x.type == 0 || is_unresolved(s, x.type)) return false;
    const QualType given = canonical(s, x.type) & ~kQualMask;
    const Type vc = type != 0 ? canonical_type(s, type) : Type{};
    const QualType held = type == 0 ? given : canonical(s, vc.kind == TypeKind::LValueRef || vc.kind == TypeKind::RValueRef ? vc.a : type) & ~kQualMask;
    if (is_record_value(s, v)) {
        if (held != given && (reference == Tok::None || canonical_type(s, held).kind != TypeKind::Record || parts_of_class(s, v.type, tag_key(s, canonical_type(s, held).a), 0) == 0)) return false;
        const u8 category = category_of(x);
        if (reference == Tok::None && category != kPrvalue && !copy_constructed(e, held, v, category, &v, depth + 1)) return false;
        if ((reference == Tok::None || category == kPrvalue) && !living_named(e, v, v.type)) return false;
        if (s->p->decls.data[var].kind == DeclKind::Decomposition) return bind_names(e, var, rf.range, v, 0, 0, depth);
        if (reference != Tok::None) v = as_named(s, held, v);
    } else {
        const TypeKind kind = canonical_type(s, held).kind;
        if (s->p->decls.data[var].kind == DeclKind::Decomposition || (kind != TypeKind::Builtin && kind != TypeKind::Enum && kind != TypeKind::Pointer)) return false;
        const bool same = held == given;
        // (Of another type: one to const, bound to a number made from it.)
        if (reference == Tok::None || !same) {
            if (v.width == kWidthPlace) {
                const Value* at = referred(e, &v);
                if (at == nullptr) return false;
                v = *at;
            }
            if (kind != TypeKind::Pointer || !same) {
                Value converted = {};
                if (!scalar_value(e, v, kNodeUnknown, held, false, &converted, depth + 1)) return false;
                v = converted;
            }
            if (reference == Tok::None) e->frame->own[e->frame->count] = var;
        }
    }
    e->frame->decls[e->frame->count] = var;
    e->frame->values[e->frame->count++] = v;
    return true;
}

// "for (x : r) body" over what iterators of a class go through: "it != end", "*it" and "++it" called each time round, on `it` and `end`, which begin and end gave.
static Flow exec_iterators(Eval* e, const RangeFor& rf, Value it, Value end, Value* result, u32 depth) {
    Sema* s = e->s;
    const u8 lvalues[2] = {kLvalue, kLvalue};
    const DeclSyntax* differs = rf.differ_fn != 0 ? syntax_or_null(s, rf.differ_fn) : nullptr;
    const bool defaulted = rf.differ_given || (differs != nullptr && (differs->extra & kSyntaxDefaulted));
    for (;;) {
        const u32 living = e->cells->living_count;
        const u32 declared = e->frame->count;
        Value operands[2] = {rf.differ_reversed ? end : it, rf.differ_reversed ? it : end};
        Value answer = {};
        bool more = false;
        int order = 0;
        bool ran = ++e->cells->steps <= kMostSteps && rf.differ_fn != 0;
        if (ran && defaulted) {
            ran = compare_by(e, rf.differ_fn, rf.differ_inst, Tok::ExclaimEqual, operands[0], operands[1], &order, depth + 1);
            more = order != 0;
        } else if (ran) {
            ran = call_evaluated(e, rf.differ_fn, rf.differ_inst, operands, lvalues, 2, &answer, depth) && condition_value(e, answer, kNodeUnknown, &more, depth);
            more = more != rf.differ_negated;
        }
        if (!ran || !end_objects(e, living, true, depth)) break;
        if (!more) return Flow::Next;
        Value element = {};
        if (!call_evaluated(e, rf.star_fn, rf.star_inst, &it, lvalues, 1, &element, depth) || !bind_element(e, rf, element, depth)) break;
        const Flow flow = exec(e, rf.body, result, depth + 1);
        e->frame->count = declared;
        if (flow == Flow::Return || flow == Flow::Fail) return flow;
        if (!end_objects(e, living, false, depth)) return Flow::Fail;
        if (flow == Flow::Break) return Flow::Next;
        Value next = {};
        if (!call_evaluated(e, rf.next_fn, rf.next_inst, &it, lvalues, 1, &next, depth) || !end_objects(e, living, true, depth)) break;
    }
    fail(e, Why::Call);
    return Flow::Fail;
}

// What `fn` of `inst`, the begin or the end chosen for the range-based for `rf`, gives for object `range`: a pointer, or an iterator that stays until the loop ends.
static bool range_end(Eval* e, const RangeFor& rf, u32 fn, u32 inst, const Value& range, Value* out, u32 depth) {
    Sema* s = e->s;
    const u8 category = static_cast<u8>(kLvalue | ((qt_quals(canonical(s, rf.over.type)) & kQualConst) ? u32{kNamedConst} : 0u));
    if (fn == 0 || !call_evaluated(e, fn, inst, &range, &category, 1, out, depth)) return false;
    if (!is_record_value(s, *out)) {
        const Value* at = out->width == kWidthPlace ? referred(e, out) : out;
        if (at == nullptr) return false;
        *out = *at;
        return true;
    }
    const Type ft = canonical_type(s, decl_type(s, fn, inst));
    const TypeKind returned = canonical_type(s, ft.a).kind;
    // (A reference to an iterator: a copy of it.)
    if ((returned == TypeKind::LValueRef || returned == TypeKind::RValueRef) && !copy_constructed(e, out->type, *out, returned == TypeKind::LValueRef ? kLvalue : kXvalue, out, depth + 1)) return false;
    return living_named(e, *out, out->type);
}

// "for (auto& x : w)" over an array of numbers: x each element in turn. A reference is given
// the element's value, and the element what it holds after the body. (Out of exec, whose
// frame every call made in a constant's evaluation has on the stack.)
static Flow exec_range_for(Eval* e, u32 node, u32 first_kid, Value* result, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 kids[3] = {};
    u32 count = 0;
    for (u32 child = first_kid; child != 0 && count < 3; child = p->nodes.data[child].next) kids[count++] = child;
    if (count != 3 || p->nodes.data[kids[0]].kind != NodeKind::DeclStmt || e->frame == nullptr ||
        e->cells == nullptr) {
        fail(e, Why::Call);
        return Flow::Fail;
    }
    const Node dn = p->nodes.data[kids[0]];
    u32 var = 0;
    for (u32 d = dn.ref; d < dn.extra; ++d) {
        if (p->decls.data[d].parent != dn.last || p->decls.data[d].kind == DeclKind::Binding) continue;
        if (var != 0 || (p->decls.data[d].kind != DeclKind::Var && p->decls.data[d].kind != DeclKind::Decomposition)) {
            fail(e, Why::Call);
            return Flow::Fail;
        }
        var = d;
    }
    Value range = {};
    RangeFor rf = {};
    const bool listed = p->nodes.data[kids[1]].kind == NodeKind::InitList;
    QualType over = 0;
    if (listed) {
        // ("for (int x : {1, 2})": over an array of them.)
        if (!unevaluated_range_for(s, node, e->env, &rf) || !rf.is_array || rf.bound > 4096) {
            fail(e, Why::Call);
            return Flow::Fail;
        }
        over = type_array(s, rf.element.type, static_cast<u32>(rf.bound), false);
        if (!listed_array(e, over, kids[1], &range, depth + 1) || !living_named(e, range, over)) {
            fail(e, Why::Call);
            return Flow::Fail;
        }
    } else {
        over = expression_type(e, kids[1], depth + 1);
    }
    Type oc = over != 0 && !is_unresolved(s, over) ? canonical_type(s, over) : Type{};
    if (oc.kind == TypeKind::LValueRef || oc.kind == TypeKind::RValueRef) oc = canonical_type(s, oc.a);
    const Type element = oc.kind == TypeKind::Array && !is_unresolved(s, oc.a) ? canonical_type(s, oc.a) : Type{};
    QualType var_type = decl_type(s, var, e->env.inst);
    const Type vc = var_type != 0 && !is_unresolved(s, var_type) ? canonical_type(s, var_type) : Type{};
    bool by_reference = vc.kind == TypeKind::LValueRef || vc.kind == TypeKind::RValueRef;
    if (vc.kind == TypeKind::None) {
        // ("auto& x": a "&" or "&&" before the name.)
        const DeclSyntax* sx = syntax_or_null(s, var);
        for (u32 t = sx != nullptr ? sx->decl_first : 0; t < p->decls.data[var].tok && !by_reference; ++t) {
            by_reference = tok_is(s, t, Tok::Amp) || tok_is(s, t, Tok::AmpAmp);
        }
    }
    const u32 living = e->cells->living_count;
    // (A range whose type is not known here, "Forward<RangeType>(Range)": the object it is.)
    bool evaluated = listed;
    if (oc.kind == TypeKind::None && var != 0 && !listed) {
        if (!eval(e, kids[1], &range, depth + 1)) return Flow::Fail;
        evaluated = true;
        if (is_record_value(s, range)) oc = canonical_type(s, range.type);
    }
    bool of_class = oc.kind == TypeKind::Record;
    // (An array of objects of a class, each as many slots as its class takes.)
    bool of_objects = oc.kind == TypeKind::Array && element.kind == TypeKind::Record;
    QualType object_type = of_objects ? canonical(s, oc.a) & ~kQualMask : 0;
    // (And one of arrays: each a pointer to its first, as "a[i]" is.)
    const bool of_rows = element.kind == TypeKind::Array;
    u64 stride = of_objects ? slot_count(s, object_type, 0) : of_rows ? slot_count(s, oc.a, 0) : 1;
    const bool of_scalars = element.kind == TypeKind::Builtin || element.kind == TypeKind::Enum || element.kind == TypeKind::Pointer || element.kind == TypeKind::MemberPointer;
    if (var == 0 || stride == 0 || (!of_class && !of_objects && !of_rows && !of_scalars) || e->frame->count >= e->frame->cap ||
        (!evaluated && !eval(e, kids[1], &range, depth + 1))) {
        fail(e, Why::Call);
        return Flow::Fail;
    }
    if (!listed && !living_bound(e, kids[1], range, living)) return Flow::Fail;
    u64 elements = oc.b;
    QualType element_type = oc.a;
    if (of_class) {
        // An object of a class: from what its begin() points to up to what its end() does, both
        // into one array of numbers ("TStaticArray::begin() const { return Elements; }").
        Value first_at = {};
        Value end_at = {};
        QualType begin_type = 0;
        QualType end_type = 0;
        bool by_members = false;
        bool ran = is_record_value(s, range) && range_end_pointer(e, range, str_lit("begin"), &first_at, &begin_type, &by_members, depth);
        if (by_members) {
            ran = ran && range_end_pointer(e, range, str_lit("end"), &end_at, &end_type, &by_members, depth) && by_members;
        } else if (is_record_value(s, range)) {
            // (Or by iterators of a class, or by a begin and an end that are no members.)
            ran = unevaluated_range_for(s, node, e->env, &rf) && range_end(e, rf, rf.begin_fn, rf.begin_inst, range, &first_at, depth) && range_end(e, rf, rf.end_fn, rf.end_inst, range, &end_at, depth);
            begin_type = rf.iterator;
            if (ran && rf.star_fn != 0 && rf.next_fn != 0) return exec_iterators(e, rf, first_at, end_at, result, depth);
        }
        if (!ran || first_at.object != end_at.object || first_at.bits > end_at.bits || is_unresolved(s, begin_type)) {
            fail(e, Why::Call);
            return Flow::Fail;
        }
        const Type pointer = canonical_type(s, begin_type);
        const TypeKind held = pointer.kind == TypeKind::Pointer ? canonical_type(s, pointer.a).kind : TypeKind::None;
        if (held == TypeKind::Record) {
            of_objects = true;
            object_type = canonical(s, pointer.a) & ~kQualMask;
            stride = slot_count(s, object_type, 0);
        }
        if ((held != TypeKind::Builtin && held != TypeKind::Enum && held != TypeKind::Record) || stride == 0) {
            fail(e, Why::Call);
            return Flow::Fail;
        }
        if (first_at.object == 0) return Flow::Next;
        range = first_at;
        elements = (end_at.bits - first_at.bits) / stride;
        element_type = pointer.a;
    }
    u64 length = 0;
    Value* slots = !is_record_value(s, range) ? block_slots(e, range.object, &length) : nullptr;
    if (slots == nullptr || range.bits > length || (length - range.bits) / stride < elements) {
        fail(e, Why::Call);
        return Flow::Fail;
    }
    u32 base = range.object;
    u64 first = range.bits;
    for (u64 i = 0; i < elements; ++i) {
        if (++e->cells->steps > kMostSteps) {
            fail(e, Why::Call);
            return Flow::Fail;
        }
        const u32 each = e->cells->living_count;
        slots = block_slots(e, base, &length);
        Value v = slots[first + (of_objects || of_rows ? 0 : i)];
        bool zero_ok = false;
        if (v.width == 0 && v.object == 0 && v.type == 0 && !of_objects && !of_rows) v = convert_to(s, make_value(0, 64, true), element_type, &zero_ok);
        if (of_objects) {
            // (The element itself where it is bound by reference, else a copy of it.)
            v = make_value(first + i * stride, 64, true);
            v.object = base;
            v.type = object_type;
            if (!by_reference && (!copy_constructed(e, v.type, v, kLvalue, &v, depth + 1) || !living_named(e, v, v.type))) {
                fail(e, Why::Call);
                return Flow::Fail;
            }
        }
        if (of_rows) {
            v = make_value(first + i * stride, 64, true);
            v.object = base;
        }
        if (by_reference && !of_objects && !of_rows && !(base & kValuePersist)) {
            // (The element's place.)
            Value* place = &slots[first + i];
            *place = v;
            place_entry(e, place, &v);
        }
        u32 declared = e->frame->count;
        if (p->decls.data[var].kind == DeclKind::Decomposition) {
            // "for (auto& [a, b] : r)"
            // (A copy of a row would be an array of its own.)
            const bool named = of_objects ? bind_names(e, var, kids[1], v, 0, 0, depth) : of_rows && by_reference && bind_names(e, var, kids[1], v, element.a, element.b, depth);
            if (!named) {
                fail(e, Why::Call);
                return Flow::Fail;
            }
            Flow flow = exec(e, kids[2], result, depth + 1);
            e->frame->count = declared;
            if (flow == Flow::Return || flow == Flow::Fail) return flow;
            if (!end_objects(e, each, false, depth)) return Flow::Fail;
            if (flow == Flow::Break) break;
            continue;
        }
        e->frame->decls[declared] = var;
        e->frame->values[declared] = v;
        ++e->frame->count;
        if (by_reference && e->frame->count < e->frame->cap) {
            // (And where it refers to, under ~var: "&Elem", Algo::FindBy's result.)
            Value at = make_value(first + i * stride, 64, true);
            at.object = base;
            e->frame->decls[e->frame->count] = ~var;
            e->frame->values[e->frame->count++] = at;
        }
        Flow flow = exec(e, kids[2], result, depth + 1);
        e->frame->count = declared;
        if (flow == Flow::Return || flow == Flow::Fail) return flow;
        if (!end_objects(e, each, false, depth)) return Flow::Fail;
        if (flow == Flow::Break) break;
    }
    return Flow::Next;
}

// "&x" of a number or a pointer that this evaluation holds, where no pointer to it is had another way: of a local
// variable, which moves into a box (boxed), or of an element or a member a reference or a call names. False, with nothing
// failed, for anything else.
static bool scalar_address(Eval* e, u32 node, Value* out, u32 depth) {
    Sema* s = e->s;
    const QualType type = e->cells != nullptr && (e->frame != nullptr || e->cells->for_image || is_record_value(s, e->this_value)) ? scalar_lvalue_type(e, node) : 0;
    if (type == 0) return false;
    const Why why = e->why;
    const auto never = e->never;
    const Value* place = place_of(e, node, depth + 1);
    e->why = why;
    e->never = never;
    if (place == nullptr) return false;
    const Cells* cells = e->cells;
    const bool in_cells = place >= cells->data && place < cells->data + cells->end && cell_in_use(cells, static_cast<u32>(place - cells->data));
    const u32 at = in_cells ? static_cast<u32>(place - cells->data) : is_persistent_slot(s, place) ? 0 : boxed(e, place);
    const u32 block = at != 0 ? block_of(cells, at) : 0;
    if (block != 0 && is_stand_in(cells, block)) {
        *out = cells->data[block + 1];
        return true;
    }
    if (block == 0 || !note_pointer(e)) return false;
    *out = make_value(at - block, 64, true);
    out->object = block;
    out->type = type_pointer(s, type);
    return true;
}

// "&x" of an object of a class that this evaluation made: a pointer to its first slot. False, with nothing failed, for
// anything else.
static bool object_address(Eval* e, u32 node, Value* out, u32 depth) {
    Sema* s = e->s;
    if (e->cells == nullptr) return false;
    bool invalid = false;
    const Expr x = unevaluated_expr(s, node, e->env, &invalid);
    if (x.type == 0 || invalid || x.category == kPrvalue || is_unresolved(s, x.type) || canonical_type(s, x.type).kind != TypeKind::Record) return false;
    Eval probe = *e;
    Value v = {};
    if (!eval_referent(&probe, node, &v, depth + 1) || !is_record_value(s, v)) return false;
    const bool opaque = variable_block(s, v.object);
    if ((v.object & kValuePersist) != 0 && !(opaque && e->cells->for_image)) return false;
    part_of_base(s, canonical(s, x.type) & ~kQualMask, &v);
    if ((canonical(s, v.type) & ~kQualMask) != (canonical(s, x.type) & ~kQualMask) || (!opaque && !note_pointer(e))) return false;
    v.type = type_pointer(s, canonical(s, x.type));
    *out = v;
    return true;
}

// What a member that is a reference, of type `type`, holds when it is bound to the expression at `node`: a pointer to that object or number.
// False for a temporary, and for what this evaluation did not make.
static bool bind_member(Eval* e, u32 node, QualType type, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    while (node != 0 && (p->nodes.data[node].kind == NodeKind::Paren || p->nodes.data[node].kind == NodeKind::InitList || p->nodes.data[node].kind == NodeKind::ParenInit ||
                         p->nodes.data[node].kind == NodeKind::MemInit)) {
        if (p->nodes.data[node].first == 0 || p->nodes.data[p->nodes.data[node].first].next != 0) return false;
        node = p->nodes.data[node].first;
    }
    if (node == 0 || e->cells == nullptr || p->nodes.data[node].kind == NodeKind::Designator || p->nodes.data[node].kind == NodeKind::Pack) return false;
    const QualType to = canonical(s, canonical_type(s, type).a) & ~kQualMask;
    bool invalid = false;
    const Expr x = unevaluated_expr(s, node, e->env, &invalid);
    if (x.type == 0 || invalid || x.category == kPrvalue || is_unresolved(s, x.type) || is_unresolved(s, to)) return false;
    if (e->cells->for_image && (type_of(s, to).kind == TypeKind::Record ? type_of(s, x.type).kind == TypeKind::Record : binds_directly(s, type, x.type))) {
        // (What a variable's address is given for, "D(*d)" with "&Global" for d, or a reference parameter given the variable.)
        const Node& n = p->nodes.data[node];
        const bool star = n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Star && !class_operand(e, n.first);
        Eval quiet = *e;
        Value at = {};
        if (star ? eval(&quiet, n.first, &at, depth + 1) && !is_record_value(s, at) : variable_address(&quiet, node, &at) || (n.kind == NodeKind::Name && eval(&quiet, node, &at, depth + 1))) {
            if (at.object != 0 && opaque_variable_block(s, at.object) && at.type != 0) {
                if (is_record_value(s, at)) at.type = type_pointer(s, at.type);
                if (canonical_type(s, at.type).kind != TypeKind::Pointer) return false;
                *out = at;
                return true;
            }
        }
    }
    if (type_of(s, to).kind != TypeKind::Record) return binds_directly(s, type, x.type) && scalar_address(e, node, out, depth);
    Value v = {};
    if (canonical_type(s, x.type).kind != TypeKind::Record || !eval_referent(e, node, &v, depth + 1) || !is_record_value(s, v)) return false;
    part_of_base(s, to, &v);
    if ((canonical(s, v.type) & ~kQualMask) != to || !note_pointer(e)) return false;
    v.type = type_pointer(s, canonical_type(s, type).a);
    *out = v;
    return true;
}

static bool listed_array(Eval* e, QualType array, u32 list, Value* out, u32 depth);

// The same for an aggregate's member that is bound to what is made for it, which lives as long as the aggregate does: the object, the
// array or the number of the initializer at `node`, "R r{5};", "R r{{1, 2}};". Or to an array, which is held here.
static bool bind_temporary(Eval* e, u32 node, QualType type, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const QualType to = canonical(s, canonical_type(s, type).a);
    if (e->why != Why::None || e->cells == nullptr || e->cells->for_image || is_unresolved(s, to)) return false;
    const u32 list = p->nodes.data[node].kind == NodeKind::InitList ? node : 0;
    const Type c = canonical_type(s, to);
    const bool scalar = c.kind == TypeKind::Builtin || c.kind == TypeKind::Enum || c.kind == TypeKind::Pointer;
    if (!scalar && c.kind != TypeKind::Record && c.kind != TypeKind::Array) return false;
    u32 one = node;
    while (p->nodes.data[one].kind == NodeKind::InitList && p->nodes.data[one].first != 0 && p->nodes.data[one].first == p->nodes.data[one].last) one = p->nodes.data[one].first;
    const NodeKind kind = p->nodes.data[one].kind;
    bool invalid = false;
    const Expr x = kind == NodeKind::InitList || kind == NodeKind::Designator || kind == NodeKind::Pack ? Expr{} : unevaluated_expr(s, one, e->env, &invalid);
    const Type given = x.type != 0 && !invalid && !is_unresolved(s, x.type) ? canonical_type(s, x.type) : Type{};
    const bool same = given.kind != TypeKind::None && ((canonical(s, x.type) ^ to) & ~kQualMask) == 0;
    if (!note_pointer(e)) return false;
    if (c.kind == TypeKind::Array) {
        const bool held = given.kind == TypeKind::Array && kind != NodeKind::String;
        if (!(held ? eval(e, one, out, depth + 1) : list != 0 && listed_array(e, to, list, out, depth + 1)) || out->object == 0 || is_record_value(s, *out)) return false;
        out->type = type_pointer(s, to);
        return true;
    }
    if (canonical_type(s, type).kind == TypeKind::LValueRef && !(to & kQualConst)) return false;
    if (c.kind == TypeKind::Record) {
        const bool object = given.kind == TypeKind::Record && (same || expr_converts(s, x, to & ~kQualMask) != 0);
        if (object ? x.category != kPrvalue || !eval(e, one, out, depth + 1) : list == 0 || !local_object(e, to & ~kQualMask, list, out, depth + 1)) return false;
        if (is_record_value(s, *out)) part_of_base(s, to & ~kQualMask, out);
        if (!is_record_value(s, *out) || (canonical(s, out->type) & ~kQualMask) != (to & ~kQualMask)) return false;
        out->type = type_pointer(s, to);
        return true;
    }
    // (Not the number a variable holds: it is not made for the reference.)
    if (same && x.category != kPrvalue) return false;
    Value v = int_value(0);
    if (kind == NodeKind::InitList ? p->nodes.data[one].first != 0 : given.kind == TypeKind::None || !eval(e, one, &v, depth + 1)) return false;
    Value converted = {};
    bool ok = scalar_value(e, v, kind == NodeKind::InitList ? kNodeUnknown : one, to & ~kQualMask, false, &converted, depth + 1);
    if (!ok && c.kind == TypeKind::Pointer && v.object != 0 && !is_record_value(s, v) && !loses_class(s, to, v)) {
        converted = v;  // (an address the evaluator holds)
        ok = true;
    }
    if (!ok || !new_block(e, to & ~kQualMask, 1, out)) return false;
    u64 length = 0;
    Value* slots = block_slots(e, out->object, &length);
    if (slots == nullptr || length == 0) return false;
    slots[0] = converted;
    out->type = type_pointer(s, to);
    return true;
}

// "&x" of a range-for's reference variable: the element it refers to, kept beside it in the frame
// (exec_range_for). False, with nothing failed, for anything else.
static bool referred_place(Eval* e, u32 node, Value* out) {
    const Parser* p = e->s->p;
    const Node& n = p->nodes.data[node];
    if (n.kind != NodeKind::Name || n.ref == 0 || e->frame == nullptr) return false;
    for (u32 i = e->frame->count; i-- > 0;) {
        if (e->frame->decls[i] == n.ref) return false;  // (a variable of its own, after it)
        if (e->frame->decls[i] != ~n.ref) continue;
        *out = e->frame->values[i];
        return true;
    }
    return false;
}

// "&" or "&&" where local variable `decl`, of type `type` (0 or unresolved for "auto& r = x;"), is a
// reference.
static Tok declared_reference(Sema* s, u32 decl, QualType type) {
    if (type != 0 && !is_unresolved(s, type)) {
        const TypeKind kind = canonical_type(s, type).kind;
        return kind == TypeKind::LValueRef ? Tok::Amp : kind == TypeKind::RValueRef ? Tok::AmpAmp : Tok::None;
    }
    const DeclSyntax* sx = syntax_or_null(s, decl);
    for (u32 tok = sx != nullptr ? sx->decl_first : 0; tok < s->p->decls.data[decl].tok; ++tok) {
        if (tok_is(s, tok, Tok::Amp) || tok_is(s, tok, Tok::AmpAmp)) return tok_at(s, tok).kind;
    }
    return Tok::None;
}

// Whether "const" is among the specifiers of `decl`, "const auto& r".
static bool declares_const(Sema* s, u32 decl) {
    const DeclSyntax* sx = syntax_or_null(s, decl);
    for (u32 tok = sx != nullptr ? sx->spec_first : 0; sx != nullptr && tok < sx->spec_end; ++tok) {
        if (kw_at(s, tok) == Kw::const_) return true;
    }
    return false;
}

// A copy of closure `v` with what it captured by copy its own: of a mutable lambda, whose calls
// change that. `category` is how the closure copied is named (object_category).
static bool copy_closure(Eval* e, Value* v, u8 category) {
    Sema* s = e->s;
    if (!is_closure_value(s, *v) || v->object == 0 || (v->object & kValuePersist) || !lambda_is_mutable(s, canonical_type(s, v->type).a)) return true;
    u64 length = 0;
    if (block_slots(e, v->object, &length) == nullptr || u64{e->cells->count} + length + 1 > e->cells->cap) return false;
    const u32 base = e->cells->count;
    e->cells->count += static_cast<u32>(length) + 1;
    const u32 from = v->object;
    for (u32 i = 0; i <= length; ++i) e->cells->data[base + i] = e->cells->data[from - 1 + i];
    for (u32 i = 1; i < length; i += 2) {
        // (An object captured by copy: another.)
        Value& held = e->cells->data[base + 1 + i];
        const Value marker = e->cells->data[base + i];
        const bool by_copy = marker.width == 0 && (marker.bits >> 32) == kCapturedByCopy;
        Value own = held;
        if (by_copy && is_record_value(s, held) && slot_count(s, held.type, 0) != 0) {
            if (!copy_constructed(e, held.type, held, category, &own, 0)) return false;
            living_lost(e, own);
            e->cells->data[base + 1 + i] = own;
        } else if (by_copy && is_closure_value(s, held)) {
            if (!copy_closure(e, &own, category)) return false;
            e->cells->data[base + 1 + i] = own;
        }
    }
    v->object = base + 1;
    return true;
}

static bool may_write(const Parser* p, u32 node, u32 depth);

// Whether "return x;" of the function being run, which returns a reference, makes that refer to a number
// converted from `node`, not to what `node` names: "const double& f() { return i; }".
static bool returns_temporary(Eval* e, u32 node) {
    Sema* s = e->s;
    if (e->closure != 0 || e->env.of == 0 || s->p->decls.data[e->env.of].kind != DeclKind::Function) return false;
    const QualType type = decl_type(s, e->env.of, e->env.inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function || is_unresolved(s, ft.a)) return false;
    const Type rt = canonical_type(s, ft.a);
    if (rt.kind != TypeKind::LValueRef && rt.kind != TypeKind::RValueRef) return false;
    const TypeKind kind = is_unresolved(s, rt.a) ? TypeKind::None : canonical_type(s, rt.a).kind;
    if (kind != TypeKind::Builtin && kind != TypeKind::Enum) return false;
    const QualType given = scalar_lvalue_type(e, node);
    return given != 0 && !binds_directly(s, ft.a, given);
}

// Whether class `cls` has a std::tuple_size, whose value says how many names it is bound to.
static bool has_tuple_size(Sema* s, QualType cls) {
    const u32 size_template = std_class_template(s, str_lit("tuple_size"));
    if (size_template == 0) return false;
    TArg arg = {};
    arg.kind = ArgKind::Type;
    arg.type = cls;
    const QualType sized = apply_template(s, template_key(s, size_template), 0, &arg, 1, 0);
    u32 value = 0;
    u32 inst = 0;
    return sized == 0 || is_unresolved(s, sized) || class_member(s, sized, str_lit("value"), &value, &inst);
}

// Function `fn` of `inst` called for operands that are evaluated: a member's object the first of them. categories[i] says how operand i is named, if it is an
// object (Eval::arg_places). *out is what it gives: of a reference to a number or a pointer, its place.
static bool call_evaluated(Eval* e, u32 fn, u32 inst, const Value* operands, const u8* categories, u32 count, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const u32 defined = definition_of(s, fn, inst);
    if (defined != 0 && p->decls.data[defined].init != 0) fn = defined;
    const QualType fn_type = decl_type(s, fn, inst);
    const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
    if (count > 2 || ft.kind != TypeKind::Function || is_unresolved(s, ft.a) || p->decls.data[fn].init == 0 || !is_constexpr_function(s, fn)) return false;
    const u32 member = p->scopes.data[p->decls.data[fn].scope].kind == ScopeKind::Class && !(p->decls.data[fn].flags & kDeclFriend) ? 1u : 0u;
    // (Default arguments would be the call's to evaluate.)
    if (count < member || ft.c != count - member || (member != 0 && !is_record_value(s, operands[0]))) return false;
    const Type returned = canonical_type(s, ft.a);
    const TypeKind kind = returned.kind == TypeKind::LValueRef || returned.kind == TypeKind::RValueRef ? canonical_type(s, returned.a).kind : TypeKind::None;
    const bool named = kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Pointer;
    Value args[2] = {};
    Value given[2] = {};
    bool any = false;
    for (u32 i = member; i < count; ++i) {
        args[i - member] = operands[i];
        if (!is_record_value(s, operands[i]) || categories[i] == kPrvalue) continue;
        given[i - member].width = kWidthNamedObject;
        given[i - member].bits = categories[i];
        any = true;
    }
    Value* place = nullptr;
    Value** wanted = e->returned_place;
    e->returned_place = named ? &place : nullptr;
    e->arg_places = any ? given : nullptr;
    const bool ran = run_function(e, fn, inst, fn_type, args, count - member, member != 0 && !is_static_member(s, fn) ? operands[0] : Value{}, out, depth + 1);
    e->arg_places = nullptr;
    e->returned_place = wanted;
    if (!ran || !named) return ran;
    if (place == nullptr) return false;
    if (!place_entry(e, place, out)) {
        if (!is_persistent_slot(s, place)) return false;
        *out = *place;
    }
    return true;
}

// The names of structured binding `whole` of `object`, whose class is like a tuple: each what "get<i>" gives when it is called for it, in their
// order ([dcl.struct.bind]/4). `node` is an expression where the declaration is.
static bool bind_tuple(Eval* e, u32 whole, u32 node, const Value& object, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    for (u32 name = whole + 1; name < p->decls.count && p->decls.data[name].kind == DeclKind::Binding; ++name) {
        BindingOf b = {};
        if (e->frame->count >= e->frame->cap || !unevaluated_binding(s, name, node, e->env, &b) || b.kind != kBindTuple) return false;
        const QualType fn_type = decl_type(s, b.get_fn, b.get_inst);
        const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
        if (ft.kind != TypeKind::Function || is_unresolved(s, ft.a)) return false;
        const Type rc = canonical_type(s, ft.a);
        const bool by_reference = rc.kind == TypeKind::LValueRef || rc.kind == TypeKind::RValueRef;
        const Type ec = canonical_type(s, b.element);
        const QualType element = canonical(s, ec.kind == TypeKind::LValueRef || ec.kind == TypeKind::RValueRef ? ec.a : b.element) & ~kQualMask;
        const TypeKind kind = canonical_type(s, element).kind;
        if ((canonical(s, by_reference ? rc.a : ft.a) & ~kQualMask) != element) return false;  // (bound to an object made from it)
        const Type held = canonical_type(s, b.whole_type);
        const bool refers = held.kind == TypeKind::LValueRef || held.kind == TypeKind::RValueRef;
        const bool is_const = (qt_quals(refers ? canonical(s, held.a) : canonical(s, b.whole_type)) & kQualConst) != 0;
        const u8 category = static_cast<u8>((held.kind == TypeKind::LValueRef ? u32{kLvalue} : u32{kXvalue}) | (is_const ? u32{kNamedConst} : 0u));
        Value entry = {};
        if (!call_evaluated(e, b.get_fn, b.get_inst, &object, &category, 1, &entry, depth)) return false;
        if (kind == TypeKind::Record) {
            if (!is_record_value(s, entry) || (!by_reference && !living_named(e, entry, element))) return false;
        } else if (kind != TypeKind::Builtin && kind != TypeKind::Enum && kind != TypeKind::Pointer) {
            return false;
        }
        e->frame->decls[e->frame->count] = name;
        e->frame->values[e->frame->count++] = entry;
    }
    return true;
}

// The names of structured binding `whole` as names of the parts of `object`: an object of a class, whose members they are, or the
// pointer to the first element of an array of `count` of type `element`. `node` is an expression where the declaration is.
static bool bind_names(Eval* e, u32 whole, u32 node, Value object, QualType element, u32 count, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 names = 0;
    while (whole + 1 + names < p->decls.count && p->decls.data[whole + 1 + names].kind == DeclKind::Binding) ++names;
    const RecordLayout* layout = nullptr;
    if (element == 0) {
        if (has_tuple_size(s, canonical(s, object.type) & ~kQualMask)) return bind_tuple(e, whole, node, object, depth);
        // (The members are all of one class: its own, or one of a base.)
        for (u32 steps = 0; steps < 16; ++steps) {
            const Type c = canonical_type(s, object.type);
            Why why = Why::None;
            layout = c.kind == TypeKind::Record ? layout_of(s, c.a, c.d, &why) : nullptr;
            if (layout == nullptr || layout->vbase_count != 0 || (layout->flags & kLayoutUnion)) return false;
            // (Bases of a class with members of its own have none, or it could not be decomposed.)
            if (layout->base_count == 0 || layout->field_count != 0) break;
            if (layout->base_count != 1) return false;
            const BasePlace b = s->bases.data[layout->first_base];
            part_of_base(s, type_record(s, b.decl, b.inst), &object);
        }
        if (layout == nullptr || (layout->base_count != 0 && layout->field_count == 0)) return false;
        for (u32 i = 0; i < layout->field_count; ++i) count += p->decls.data[s->field_decls.data[layout->first_field + i]].name != 0 ? 1u : 0u;
    }
    const u32 stride = element != 0 ? slot_count(s, element, 0) : 0;
    if (count != names || (element != 0 && stride == 0) || e->frame->count + names > e->frame->cap) return false;
    u32 next = 0;
    for (u32 i = 0; i < names; ++i) {
        u32 at = i * stride;
        QualType type = element;
        if (layout != nullptr) {
            // (An unnamed bit-field is no member; an unnamed union is one that cannot be named.)
            u32 field = s->field_decls.data[layout->first_field + next++];
            bool is_bit_field = false;
            while (p->decls.data[field].name == 0) {
                (void)field_bit_width(s, field, layout->inst, &is_bit_field);
                if (p->decls.data[field].kind != DeclKind::Field || !is_bit_field) return false;
                field = s->field_decls.data[layout->first_field + next++];
            }
            is_bit_field = false;
            if (p->decls.data[field].kind != DeclKind::Field || !field_slot(s, object.type, field, &at, &type, 0)) return false;
            (void)field_bit_width(s, field, layout->inst, &is_bit_field);
            if (is_bit_field) return false;
        }
        if (type == 0 || is_unresolved(s, type)) return false;
        at += static_cast<u32>(object.bits);
        u64 length = 0;
        Value* slots = block_slots(e, object.object, &length);
        if (slots == nullptr || at + slot_count(s, type, 0) > length) return false;
        u32 block = object.object;
        if (!follow_reference(e, &block, &at, &type)) return false;
        slots = block_slots(e, block, &length);
        if (slots == nullptr || at + slot_count(s, type, 0) > length) return false;
        const TypeKind kind = canonical_type(s, type).kind;
        Value entry = slot_value(s, slots, block, at, type);
        if (kind != TypeKind::Record && kind != TypeKind::Array && kind != TypeKind::Vector && !is_persistent_slot(s, &slots[at])) {
            if (entry.width == kWidthUnknown) return false;
            slots[at] = entry;
            if (!place_entry(e, &slots[at], &entry)) return false;
        }
        e->frame->decls[e->frame->count] = whole + 1 + i;
        e->frame->values[e->frame->count++] = entry;
    }
    return true;
}

// "auto [a, b] = x;", "auto& [a, b] = x;" in a function's body.
static bool declare_bindings(Eval* e, u32 whole, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 init = p->decls.data[whole].init;
    if (init == 0 || e->frame == nullptr || e->cells == nullptr) return false;
    if (const Node in = p->nodes.data[init]; in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) {
        if (in.first == 0 || in.first != in.last) return false;
        init = in.first;
    }
    const bool copies = declared_reference(s, whole, 0) == Tok::None;
    const u32 living = e->cells->living_count;
    Value v = {};
    if (!eval(e, init, &v, depth + 1) || (!copies && !living_bound(e, init, v, living))) return false;
    if (is_record_value(s, v)) {
        v = named_part(e, init, v);
        return (!copies || (object_from(e, init, v, &v, depth) && living_named(e, v, v.type))) && bind_names(e, whole, init, v, 0, 0, depth);
    }
    bool invalid = false;
    const Expr x = unevaluated_expr(s, init, e->env, &invalid);
    const Type array = x.type != 0 && !invalid ? canonical_type(s, x.type) : Type{};
    if (array.kind != TypeKind::Array || (array.flags & kTypeIncomplete) || is_unresolved(s, array.a) || v.object == 0) return false;
    if (copies) {
        // (Its elements copied, which have no constructor to do that.)
        const u32 length = slot_count(s, x.type, 0);
        const QualType innermost = innermost_element(s, array.a);
        Value copy = {};
        if (has_own_life(s, innermost) || !new_block(e, 0, length, &copy) || !copy_slots(e, length, v, copy)) return false;
        v = copy;
    }
    return bind_names(e, whole, init, v, array.a, array.b, depth);
}

// Object `v` stays until its scope ends. False if it is one whose destructor does something, and it is not known where it ends.
static bool living_named(Eval* e, const Value& v, QualType type) {
    Cells* cells = e->cells;
    if (cells->missed && !cells->pointers) return true;
    Living* entry = living_at(cells, v, e->frame->living);
    if (entry == nullptr) return ends_trivially(e->s, type) || note_missed(cells);
    entry->state = kLivingNamed;
    return true;
}

// A variable declared as a reference was given `v`, what `init` gives: a temporary that it is, or is a part of, stays as long as
// the reference does.
static bool living_bound(Eval* e, u32 init, const Value& v, u32 from) {
    Cells* cells = e->cells;
    bool made = false;
    for (u32 i = from; i < cells->living_count; ++i) made = made || cells->living[i].state == kLivingTemporary;
    if (!made || (cells->missed && !cells->pointers)) return true;
    const Parser* p = e->s->p;
    while (p->nodes.data[init].kind == NodeKind::Paren || ((p->nodes.data[init].kind == NodeKind::InitList || p->nodes.data[init].kind == NodeKind::ParenInit) && p->nodes.data[init].first != 0)) init = p->nodes.data[init].first;
    bool invalid = false;
    const Expr x = unevaluated_expr(e->s, init, e->env, &invalid);
    if (x.type == 0 || invalid) return note_missed(cells);
    if (x.category != kPrvalue) {
        if (p->nodes.data[init].kind == NodeKind::Call) return true;  // (a call that gives a reference keeps nothing)
        // ("M(1).a" and "M(1).a.b": the whole object that is made stays.)
        u32 root = init;
        while (p->nodes.data[root].kind == NodeKind::Paren || (p->nodes.data[root].kind == NodeKind::Member && static_cast<Tok>(p->nodes.data[root].op) == Tok::Period && p->nodes.data[root].first != 0)) {
            root = p->nodes.data[root].first;
        }
        const Expr whole = root != init ? unevaluated_expr(e->s, root, e->env, &invalid) : Expr{};
        if (whole.type == 0 || invalid || is_unresolved(e->s, whole.type) || whole.category != kPrvalue) return note_missed(cells);
        Living* holder = nullptr;
        for (u32 i = from; i < cells->living_count; ++i) {
            Living& entry = cells->living[i];
            if (entry.state != kLivingTemporary || (canonical(e->s, entry.type) & ~kQualMask) != (canonical(e->s, whole.type) & ~kQualMask)) continue;
            if (holder != nullptr) return note_missed(cells);
            holder = &entry;
        }
        if (holder == nullptr || (is_record_value(e->s, v) && (holder->object != v.object || holder->bits > v.bits))) return note_missed(cells);
        holder->state = kLivingNamed;
        return true;
    }
    if (!is_record_value(e->s, v)) return true;
    Living* entry = living_at(cells, v, from);
    if (entry == nullptr) return note_missed(cells);
    entry->state = kLivingNamed;
    return true;
}

// The value a return statement gives is known, and what its call has made ends next: an object given is one of its own by then.
static bool living_returned(Eval* e, Value* result) {
    Sema* s = e->s;
    Cells* cells = e->cells;
    if (cells == nullptr || cells->living_count == 0 || !is_record_value(s, *result) || result->object == 0 || (result->object & kValuePersist)) return true;
    bool any = false;
    for (u32 i = 0; i < cells->living_count; ++i) any = any || cells->living[i].state != kLivingGone;
    if (!any || (cells->missed && !cells->pointers)) return true;
    QualType function = 0;
    if (e->closure != 0) {
        function = e->closure_function;
        if (function == 0 && e->frame != nullptr) {
            Typer t = {};
            t.s = s;
            function = body_closure_function(&t, e->closure, nullptr, e->frame->args);
        }
    } else if (e->env.of != 0 && s->p->decls.data[e->env.of].kind == DeclKind::Function) {
        function = decl_type(s, e->env.of, e->env.inst);
    }
    const Type ft = function != 0 && !is_unresolved(s, function) ? canonical_type(s, function) : Type{};
    if (ft.kind != TypeKind::Function || is_unresolved(s, ft.a)) return note_missed(cells);
    if (canonical_type(s, ft.a).kind != TypeKind::Record) return true;
    Living* entry = living_at(cells, *result, e->frame != nullptr ? e->frame->living : 0);
    if (entry == nullptr || entry->state != kLivingTemporary) {
        // (Of a class that is copied slot by slot: as it is before anything ends.)
        if (slot_count(s, result->type, 0) == 0) return true;
        if (!copy_object(e, *result, result, true)) return false;
        entry = living_at(cells, *result, 0);
    }
    if (entry != nullptr) entry->state = kLivingResult;
    return true;
}

static Flow exec_statement(Eval* e, u32 node, Value* result, u32 depth);

// A statement run, and the destructors of the objects that end with it: of the temporaries it made, and, where it is a scope
// of its own, of the variables declared in it.
Flow exec(Eval* e, u32 node, Value* result, u32 depth) {
    const u32 living = e->cells != nullptr ? e->cells->living_count : 0;
    const Flow flow = exec_statement(e, node, result, depth);
    if (flow == Flow::Fail || e->cells == nullptr) return flow;
    const NodeKind kind = e->s->p->nodes.data[node].kind;
    if (kind == NodeKind::Return && !living_returned(e, result)) {
        fail(e, Why::Call);
        return Flow::Fail;
    }
    if (e->cells->living_count <= living) return flow;
    const bool scope = kind == NodeKind::Body || kind == NodeKind::Compound || kind == NodeKind::If || kind == NodeKind::For || kind == NodeKind::While || kind == NodeKind::Do ||
                       kind == NodeKind::Switch || kind == NodeKind::RangeFor;
    if (end_objects(e, living, !scope, depth)) return flow;
    fail(e, Why::Call);
    return Flow::Fail;
}

static Flow exec_statement(Eval* e, u32 node, Value* result, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 128) {
        fail(e, Why::Call);
        return Flow::Fail;
    }
    const Node n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Null: return Flow::Next;
        case NodeKind::Try: return exec(e, n.first, result, depth + 1);
        case NodeKind::Handler: return Flow::Next;  // (no constant expression throws: after a block that ran to its end)
        case NodeKind::Body:
        case NodeKind::Compound:
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (p->nodes.data[child].kind == NodeKind::MemInit) {
                    // (A constructor's member initializers: run by construct before its body.)
                    if (is_record_value(s, e->this_value)) continue;
                    fail(e, Why::Call);
                    return Flow::Fail;
                }
                // (Jumping to a label in a later statement: the ones before it are not run.)
                if (e->seek != 0 && !node_has(p, child, e->seek, 0)) continue;
                Flow flow = exec(e, child, result, depth + 1);
                if (flow != Flow::Next) return flow;
            }
            return Flow::Next;
        case NodeKind::Case:
        case NodeKind::Default: {
            // A label met in order, or the one a switch jumped to: its statement runs.
            if (e->seek == node) e->seek = 0;
            u32 inner = n.kind == NodeKind::Case ? (n.first != 0 ? p->nodes.data[n.first].next : 0) : n.first;
            if (inner == 0) return Flow::Next;
            return exec(e, inner, result, depth + 1);
        }
        case NodeKind::Return:
            if (n.first == 0) {
                // ("return;" of a function that returns nothing, MSVC's basic_string::_Construct.)
                *result = Value{};
                return Flow::Return;
            }
            if (e->frame != nullptr && e->frame->returned_place != nullptr) {
                // (A reference returned to be assigned through: the place it names.)
                // (Not of the calls made on the way to it, "data[at(i)]".)
                Value** wanted = e->frame->returned_place;
                const bool needed = *wanted != kPlaceIfKnown;
                const Why why = e->why;
                const u8 never = e->never;
                Value* place = !returns_temporary(e, n.first) ? place_of(e, n.first, depth + 1) : nullptr;
                if (place == nullptr && (needed || may_write(p, n.first, 0))) {
                    fail(e, Why::Call);
                    return Flow::Fail;
                }
                *wanted = place;
                if (place != nullptr) {
                    *result = *place;
                    return Flow::Return;
                }
                e->why = why;
                e->never = never;
            }
            if (n.first != 0 && p->nodes.data[n.first].kind == NodeKind::InitList && e->env.of != 0 && p->decls.data[e->env.of].kind == DeclKind::Function) {
                // "return {a, b};": an object of the function's class result, from those.
                QualType fn_type = decl_type(s, e->env.of, e->env.inst);
                const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
                if (ft.kind != TypeKind::Function || is_unresolved(s, ft.a) || canonical_type(s, ft.a).kind != TypeKind::Record ||
                    !local_object(e, canonical(s, ft.a) & ~kQualMask, n.first, result, depth + 1)) {
                    fail(e, Why::Call);
                    return Flow::Fail;
                }
                return Flow::Return;
            }
            if (n.first == 0 || !(returns_reference(e) ? eval_referent(e, n.first, result, depth + 1) : eval(e, n.first, result, depth + 1))) {
                if (n.first != 0 && e->cells != nullptr && e->never != kNeverConstant && !returns_reference(e)) {
                    note_read(e, n.first);
                    if (e->never == kNeverConstant) e->why = Why::Constant;  // (an answer: see call_failed)
                }
                fail(e, Why::Call);
                return Flow::Fail;
            }
            if (!returned_as_declared(e, n.first, result, depth)) {
                fail(e, Why::Call);
                return Flow::Fail;
            }
            return Flow::Return;
        case NodeKind::If: {
            if (e->seek != 0) {
                fail(e, Why::Call);
                return Flow::Fail;
            }
            bool has_init = (n.reserved & 1) != 0;
            bool has_else = (n.reserved & 2) != 0;
            u32 child = n.first;
            bool taken = true;
            // (What the init statement and the condition declare is gone when the if is done.)
            u32 declared = e->frame != nullptr ? e->frame->count : 0;
            if (n.op == 2 || n.op == 3) {
                // "if consteval": this is a constant evaluation.
                taken = n.op == 2;
            } else {
                if (has_init && child != 0) {
                    // "if (auto it = m.find(k); it != m.end())"
                    Flow flow = exec(e, child, result, depth + 1);
                    if (flow != Flow::Next) return flow == Flow::Return ? flow : Flow::Fail;
                    child = p->nodes.data[child].next;
                }
                if (child == 0) {
                    fail(e, Why::Call);
                    return Flow::Fail;
                }
                Value cond = {};
                u32 cond_node = 0;
                const u32 living = e->cells != nullptr ? e->cells->living_count : 0;
                if (p->nodes.data[child].kind == NodeKind::DeclStmt) {
                    // "if constexpr (const SIZE_T Len = Fmt.Size)": the variable, and whether it
                    // is not zero.
                    u32 before = e->frame != nullptr ? e->frame->count : 0;
                    if (e->frame == nullptr || exec(e, child, result, depth + 1) != Flow::Next || e->frame->count != before + 1) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    const Value* held = referred(e, &e->frame->values[before]);
                    cond = held != nullptr ? *held : Value{};
                } else {
                    cond_node = child;
                    if (!eval(e, child, &cond, depth + 1)) return Flow::Fail;
                }
                if (!condition_value(e, cond, cond_node, &taken, depth) || (e->cells != nullptr && !end_objects(e, living, true, depth))) return Flow::Fail;
                child = p->nodes.data[child].next;
            }
            u32 then_node = child;
            u32 else_node = has_else && then_node != 0 ? p->nodes.data[then_node].next : 0;
            Flow flow = taken ? exec(e, then_node, result, depth + 1) : else_node != 0 ? exec(e, else_node, result, depth + 1) : Flow::Next;
            if (flow == Flow::Next && e->frame != nullptr) e->frame->count = declared;
            return flow;
        }
        case NodeKind::DeclStmt: {
            // Local constants: each gets its value now. Types, and declarations inside them,
            // need nothing.
            for (u32 decl = n.ref; decl < n.extra; ++decl) {
                const Decl& d = p->decls.data[decl];
                if (d.parent != n.last) continue;
                if (d.kind == DeclKind::Decomposition) {
                    if (!declare_bindings(e, decl, depth + 1)) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    continue;
                }
                if (d.kind == DeclKind::Binding) continue;  // (one of its names)
                if (d.kind == DeclKind::Typedef || d.kind == DeclKind::UsingDecl || d.kind == DeclKind::Class || d.kind == DeclKind::Enum ||
                    d.kind == DeclKind::Enumerator || d.kind == DeclKind::UsingDirective || d.kind == DeclKind::NamespaceAlias || d.kind == DeclKind::Function) {
                    continue;
                }
                if (d.kind != DeclKind::Var || e->frame == nullptr || e->frame->count >= e->frame->cap) {
                    fail(e, Why::Call);
                    return Flow::Fail;
                }
                u32 init = d.init;
                QualType type = e->env.inst != 0 || !decl_is_dependent(s, decl) ? decl_type(s, decl, e->env.inst) : 0;
                if (type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Record) {
                    // An object of a class: made by its constructor, or copied.
                    Value object = {};
                    e->named_at = d.tok;
                    if (!local_object(e, type, init, &object, depth + 1) || !living_named(e, object, type)) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    e->frame->decls[e->frame->count] = decl;
                    e->frame->values[e->frame->count] = object;
                    ++e->frame->count;
                    continue;
                }
                if (type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Array && canonical_type(s, innermost_element(s, type)).kind == TypeKind::Record) {
                    // An array of objects: each made as an aggregate's member would be.
                    Value objects = {};
                    u32 item = init != 0 ? p->nodes.data[init].first : 0;
                    if ((init != 0 && p->nodes.data[init].kind != NodeKind::InitList) || !new_block(e, type, slot_count(s, type, 0), &objects) ||
                        !fill_slots_of(e, type, objects.object, 0, init, &item, depth + 1) || item != 0 || !living_named(e, objects, type)) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    objects.type = 0;
                    e->frame->decls[e->frame->count] = decl;
                    e->frame->values[e->frame->count++] = objects;
                    continue;
                }
                if (init == 0 && type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Array) {
                    if (!unset_array(e, decl, type)) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    continue;
                }
                if (init == 0 && type != 0 && !is_unresolved(s, type) &&
                    (canonical_type(s, type).kind == TypeKind::Builtin || canonical_type(s, type).kind == TypeKind::Enum)) {
                    // A number given no initializer, "int64_t t;" (C++20): its type's width, for
                    // what is written to it. (A constant expression reads it only once it is.)
                    bool ok = false;
                    Value unset = convert_to(s, int_value(0), canonical(s, type) & ~kQualMask, &ok);
                    if (!ok) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    e->frame->decls[e->frame->count] = decl;
                    e->frame->own[e->frame->count] = decl;
                    e->frame->values[e->frame->count++] = unset;
                    continue;
                }
                if (init == 0) {
                    fail(e, Why::Call);
                    return Flow::Fail;
                }
                const Node in = p->nodes.data[init];
                if (type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Array) {
                    // An array of integers, from its braces: "{a, b}", or "{sizeof(Ts)...}" with
                    // one element for each of the pack's.
                    const Type array = canonical_type(s, type);
                    Cells* cells = e->cells;
                    // (Characters from a string literal, "char c[] = "pq"" or in braces.)
                    u32 text = init;
                    if (in.kind == NodeKind::InitList && in.first != 0 && in.first == in.last) text = in.first;
                    while (text != 0 && p->nodes.data[text].kind == NodeKind::Paren) text = p->nodes.data[text].first;
                    if (cells != nullptr && text != 0 && p->nodes.data[text].kind == NodeKind::String && !is_unresolved(s, array.a) &&
                        canonical_type(s, array.a).kind == TypeKind::Builtin) {
                        Value pointer = {};
                        if (!array_of_characters(e, array, text, &pointer, depth + 1)) return Flow::Fail;
                        e->frame->decls[e->frame->count] = decl;
                        e->frame->values[e->frame->count] = pointer;
                        ++e->frame->count;
                        continue;
                    }
                    // (Or C++20's "int a[4](k, k + 1);".)
                    bool from_items = in.kind == NodeKind::InitList || (in.kind == NodeKind::ParenInit && in.first != 0);
                    if (!from_items || cells == nullptr || cells->count >= cells->cap) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    if (!is_unresolved(s, array.a) && canonical_type(s, array.a).kind == TypeKind::Array) {
                        Value rows = {};
                        if (!array_of_arrays(e, in, type, &rows, depth + 1)) {
                            fail(e, Why::Call);
                            return Flow::Fail;
                        }
                        e->frame->decls[e->frame->count] = decl;
                        e->frame->values[e->frame->count] = rows;
                        ++e->frame->count;
                        continue;
                    }
                    u32 base = cells->count++;
                    cells->data[base].width = kHeadUnfinished;
                    u64 length = 0;
                    if (!array_elements(e, in, array.a, &length, depth + 1)) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    if (!(array.flags & kTypeIncomplete) && length < array.b && !zero_rest(e, array, &length)) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    cells->data[base] = make_value(length, 64, true);
                    Value pointer = make_value(0, 64, true);
                    pointer.object = base + 1;
                    e->frame->decls[e->frame->count] = decl;
                    e->frame->values[e->frame->count] = pointer;
                    ++e->frame->count;
                    continue;
                }
                if ((in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) && in.first != 0 && in.first == in.last) init = in.first;
                const Tok reference = declared_reference(s, decl, type);
                const u32 living = e->cells != nullptr ? e->cells->living_count : 0;
                const QualType of = reference != Tok::None ? scalar_lvalue_type(e, init) : 0;
                if (of != 0 && (type == 0 || is_unresolved(s, type) || binds_directly(s, type, of))) {
                    // A reference to a number or a pointer, "int& r = a[i];": the place it is.
                    const bool is_const = (of & kQualConst) != 0 || declares_const(s, decl);
                    Value entry = {};
                    if (!refer_to(e, init, of, is_const, &entry, depth + 1) || (e->cells != nullptr && !living_bound(e, init, entry, living))) return Flow::Fail;
                    e->frame->decls[e->frame->count] = decl;
                    e->frame->values[e->frame->count++] = entry;
                    continue;
                }
                Value v = {};
                const TypeKind held = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type).kind : TypeKind::Unresolved;
                const QualType referred_type = held == TypeKind::LValueRef || held == TypeKind::RValueRef ? canonical(s, canonical_type(s, type).a) : 0;
                if (referred_type != 0 && !is_unresolved(s, referred_type) && canonical_type(s, referred_type).kind == TypeKind::Array) {
                    // A reference to an array, "int (&row)[3] = a[1];": to its first element. Or to the one that braces make.
                    const bool listed = p->nodes.data[d.init].kind == NodeKind::InitList && (init == d.init || expression_type(e, init, depth + 1) == 0 || canonical_type(s, expression_type(e, init, depth + 1)).kind != TypeKind::Array);
                    if (!(listed ? listed_array(e, referred_type, d.init, &v, depth + 1) : eval(e, init, &v, depth + 1))) return Flow::Fail;
                    if (v.object == 0 || is_record_value(s, v)) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    e->frame->decls[e->frame->count] = decl;
                    e->frame->values[e->frame->count++] = v;
                    continue;
                }
                if (in.kind == NodeKind::InitList && in.first == 0 && (held == TypeKind::Builtin || held == TypeKind::Enum || held == TypeKind::Pointer || held == TypeKind::MemberPointer)) {
                    // A number, an enum or a pointer from empty braces, "long long t{};": zero.
                    v = make_value(0, 64, false);
                    if (held == TypeKind::Pointer) v.type = type;
                } else if (!(reference != Tok::None ? eval_referent(e, init, &v, depth + 1) : eval(e, init, &v, depth + 1))) {
                    return Flow::Fail;
                }
                if (reference == Tok::Amp && v.object == 0 && !is_closure_value(s, v) && !declares_const(s, decl)) {
                    // (What it refers to is not known: not a copy.)
                    fail(e, Why::Call);
                    return Flow::Fail;
                }
                if (reference == Tok::None && !copy_closure(e, &v, object_category(e, init, v))) {
                    fail(e, Why::Call);
                    return Flow::Fail;
                }
                if (reference != Tok::None && e->cells != nullptr && !living_bound(e, init, v, living)) {
                    fail(e, Why::Call);
                    return Flow::Fail;
                }
                // (A reference to an object of a class, "auto& _My_data = _Mypair._Myval2;" of MSVC's
                // basic_string: that object, which writes through it change. Never a copy.)
                if (type != 0 && is_record_value(s, v) && (type_of(s, type).kind == TypeKind::LValueRef || type_of(s, type).kind == TypeKind::RValueRef)) {
                    e->frame->decls[e->frame->count] = decl;
                    e->frame->values[e->frame->count++] = as_named(s, type, v);
                    continue;
                }
                // (A reference to const, "const T& Value = InArray[i];": what it refers to, which it
                // cannot change. An object of a class is the same object.)
                if (type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::LValueRef && (canonical_type(s, type).a & kQualConst) &&
                    !is_unresolved(s, canonical_type(s, type).a)) {
                    if (is_record_value(s, v)) {
                        e->frame->decls[e->frame->count] = decl;
                        e->frame->values[e->frame->count++] = as_named(s, type, v);
                        continue;
                    }
                    type = canonical_type(s, type).a;
                }
                // As its declared type holds it, if that is an integer type this stage can read. A
                // pointer and a closure are kept as they are; an object of a class is copied.
                if (type != 0 && !is_unresolved(s, type)) {
                    const Type ct = canonical_type(s, type);
                    bool kept = (ct.kind == TypeKind::Pointer && !is_record_value(s, v)) || ct.kind == TypeKind::Closure;
                    if (!kept && ct.kind != TypeKind::Builtin && ct.kind != TypeKind::Enum && ct.kind != TypeKind::MemberPointer) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    bool ok = false;
                    Value converted = v;
                    if (!kept) ok = scalar_value(e, v, kNodeUnknown, type, false, &converted, depth + 1);
                    if (!ok && ct.kind == TypeKind::MemberPointer) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    if (ok) v = converted;
                    if (kept && !pointer_as(e, init, type, &v, depth)) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                } else if (is_record_value(s, v) && (!object_from(e, init, v, &v, depth) || !living_named(e, v, v.type))) {
                    fail(e, Why::Call);
                    return Flow::Fail;
                }
                e->frame->decls[e->frame->count] = decl;
                if (reference == Tok::None) e->frame->own[e->frame->count] = decl;
                e->frame->values[e->frame->count] = v;
                ++e->frame->count;
            }
            return Flow::Next;
        }
        case NodeKind::Break: return Flow::Break;
        case NodeKind::Continue: return Flow::Continue;
        case NodeKind::Switch: {
            // The statements of the body from the label that matches, or from "default", to a
            // break. Only labels that are statements of the body itself are looked at.
            u32 cond = n.first;
            u32 body = cond != 0 ? p->nodes.data[cond].next : 0;
            if ((n.reserved & 1) != 0 || body == 0 || p->nodes.data[body].kind != NodeKind::Compound) {
                fail(e, Why::Call);
                return Flow::Fail;
            }
            Value on = {};
            const u32 living = e->cells != nullptr ? e->cells->living_count : 0;
            if (!eval(e, cond, &on, depth + 1)) return Flow::Fail;
            // (An object of a class: the number its conversion function gives.)
            if (is_record_value(s, on) && !number_of_object(e, on, cond, Tok::None, &on, depth + 1)) return Flow::Fail;
            if (e->cells != nullptr && !end_objects(e, living, true, depth)) return Flow::Fail;
            u64 wanted = on.is_unsigned || on.width == 64 ? on.bits : static_cast<u64>(value_signed(on));
            bool failed = false;
            u32 label = switch_label(e, body, wanted, 0, &failed, 0);
            if (label == 0 && !failed) label = switch_label(e, body, wanted, 1, &failed, 0);
            if (failed || e->seek != 0) {
                fail(e, Why::Call);
                return Flow::Fail;
            }
            if (label == 0) return Flow::Next;
            // The body from that label, to a break.
            e->seek = label;
            Flow flow = exec(e, body, result, depth + 1);
            e->seek = 0;
            if (flow == Flow::Break) return Flow::Next;
            return flow;
        }
        case NodeKind::For:
        case NodeKind::While:
        case NodeKind::Do: {
            // For: init, condition, increment, body, an absent one a None. While: condition,
            // body. Do: body, condition.
            u32 init = 0;
            u32 cond = 0;
            u32 step = 0;
            u32 body = 0;
            if (n.kind == NodeKind::For) {
                init = n.first;
                cond = init != 0 ? p->nodes.data[init].next : 0;
                step = cond != 0 ? p->nodes.data[cond].next : 0;
                body = step != 0 ? p->nodes.data[step].next : 0;
                if (body == 0 || p->nodes.data[body].next != 0) {
                    fail(e, Why::Call);
                    return Flow::Fail;
                }
            } else if (n.kind == NodeKind::While) {
                cond = n.first;
                body = cond != 0 ? p->nodes.data[cond].next : 0;
            } else {
                body = n.first;
                cond = body != 0 ? p->nodes.data[body].next : 0;
            }
            if (body == 0 || cond == 0 || e->cells == nullptr) {
                fail(e, Why::Call);
                return Flow::Fail;
            }
            // (A switch jumped to a label in the body: the first time round, no init and no condition.)
            bool jumped_in = e->seek != 0;
            if (init != 0 && !jumped_in && p->nodes.data[init].kind != NodeKind::None) {
                Flow flow = exec(e, init, result, depth + 1);
                if (flow != Flow::Next) return flow == Flow::Return ? flow : Flow::Fail;
            }
            for (bool first = true;; first = false) {
                const u32 living = e->cells->living_count;
                if (++e->cells->steps > kMostSteps) {
                    fail(e, Why::Call);
                    return Flow::Fail;
                }
                // (What the condition and the body declare is gone when the body is done.)
                u32 declared = e->frame != nullptr ? e->frame->count : 0;
                if (!(first && (n.kind == NodeKind::Do || jumped_in)) && p->nodes.data[cond].kind != NodeKind::None) {
                    Value holds = {};
                    bool truth = false;
                    const bool declares = p->nodes.data[cond].kind == NodeKind::DeclStmt;
                    if (declares) {
                        // "while (char c = *p++)": the variable, and whether it is not zero.
                        if (e->frame == nullptr || exec(e, cond, result, depth + 1) != Flow::Next || e->frame->count != declared + 1) {
                            fail(e, Why::Call);
                            return Flow::Fail;
                        }
                        const Value* held = referred(e, &e->frame->values[declared]);
                        holds = held != nullptr ? *held : Value{};
                    } else if (!eval(e, cond, &holds, depth + 1)) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                    if (!condition_value(e, holds, declares ? 0 : cond, &truth, depth) || !end_objects(e, living, true, depth)) return Flow::Fail;
                    if (!truth) {
                        if (e->frame != nullptr) e->frame->count = declared;
                        break;
                    }
                }
                Flow flow = exec(e, body, result, depth + 1);
                if (flow == Flow::Return || flow == Flow::Fail) return flow;
                if (e->frame != nullptr && n.kind != NodeKind::Do) e->frame->count = declared;
                if (!end_objects(e, living, false, depth)) return Flow::Fail;
                if (flow == Flow::Break) break;
                if (step != 0 && p->nodes.data[step].kind != NodeKind::None) {
                    Value ignored = {};
                    if (!eval(e, step, &ignored, depth + 1) || !end_objects(e, living, false, depth)) {
                        fail(e, Why::Call);
                        return Flow::Fail;
                    }
                }
            }
            return Flow::Next;
        }
        case NodeKind::RangeFor: {
            const u32 declared = e->frame != nullptr ? e->frame->count : 0;
            u32 child = n.first;
            if ((n.reserved & 1) != 0) {
                // (C++20's "for (init; x : r)".)
                const Flow flow = exec(e, child, result, depth + 1);
                if (flow != Flow::Next) return flow;
                child = p->nodes.data[child].next;
            }
            const Flow flow = exec_range_for(e, node, child, result, depth);
            if (e->frame != nullptr) e->frame->count = declared;
            return flow;
        }
        case NodeKind::Assign: case NodeKind::Unary: case NodeKind::Postfix: case NodeKind::Comma: case NodeKind::Paren: case NodeKind::CStyleCast:
        case NodeKind::Binary: case NodeKind::Conditional: case NodeKind::NamedCast: case NodeKind::Construct: case NodeKind::Fold: case NodeKind::Call:
        case NodeKind::Member: case NodeKind::Name: case NodeKind::Subscript: case NodeKind::Number: case NodeKind::New: case NodeKind::Delete: {
            // An expression as a statement: for what it writes.
            Value ignored = {};
            if (!eval(e, node, &ignored, depth + 1)) {
                fail(e, Why::Call);
                return Flow::Fail;
            }
            return Flow::Next;
        }
        default:
            fail(e, Why::Call);
            return Flow::Fail;
    }
}

bool is_constexpr_function(const Sema* s, u32 fn) {
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return false;
    for (u32 t = sx->spec_first; t < sx->spec_end; ++t) {
        Kw k = kw_at(s, t);
        if (k == Kw::constexpr_ || k == Kw::consteval_) return true;
    }
    return false;
}

// A lambda's parameter given a number: converted to the type it has in this call, "operator()<double>(3)" of "(T t)",
// where its declaration alone does not tell it.
static Value as_number_of(Sema* s, QualType type, const Value& v) {
    if (type == 0 || is_unresolved(s, type) || is_record_value(s, v) || v.width == 0 || v.object != 0) return v;
    const Type ct = canonical_type(s, type);
    QualType target = ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef ? ct.a : type;
    if (is_unresolved(s, target)) return v;
    const Type tt = canonical_type(s, target);
    if (tt.kind != TypeKind::Builtin && tt.kind != TypeKind::Enum) return v;
    bool ok = false;
    Value converted = convert_to(s, v, target, &ok);
    return ok ? converted : v;
}

// A parameter's argument as the parameter's type holds it, where that is an integer type.
Value as_param(Sema* s, u32 param, u32 inst, const Value& v) {
    if (is_record_value(s, v)) return as_named(s, decl_type(s, param, inst), v);
    if (v.width == 0) return v;
    QualType type = decl_type(s, param, inst);
    if (v.object != 0) return type != 0 ? opaque_as(s, type, v) : v;
    if (type == 0 || is_unresolved(s, type)) return v;
    const Type ct = canonical_type(s, type);
    QualType target = ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef ? ct.a : type;
    if (is_unresolved(s, target)) return v;
    const Type tt = canonical_type(s, target);
    if (tt.kind != TypeKind::Builtin && tt.kind != TypeKind::Enum) return v;
    bool ok = false;
    Value converted = convert_to(s, v, target, &ok);
    return ok ? converted : v;
}

// Whether a variable of type `type` is no reference: Frame::own says so of its entry.
static bool holds_own_value(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return false;
    const TypeKind kind = canonical_type(s, type).kind;
    return kind != TypeKind::LValueRef && kind != TypeKind::RValueRef;
}

// The function's parameters, given the arguments' values, in a frame on the scratch arena.
bool fill_frame(Sema* s, u32 fn, u32 inst, const Value* args, u32 argc, Frame* frame) {
    const Parser* p = s->p;
    frame->cap = 64;
    frame->decls = push_array<u32>(&s->scratch, frame->cap);
    frame->values = push_array<Value>(&s->scratch, frame->cap);
    frame->own = push_array_zero<u32>(&s->scratch, frame->cap);
    u32 params = 0;
    for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind != DeclKind::Param) continue;
        if (foreign_param(p, c)) continue;
        if (p->decls.data[c].flags & kDeclPack) {
            // A parameter pack, the last: the rest of the arguments, an entry for each.
            for (; params < argc && frame->count < frame->cap; ++params) {
                frame->decls[frame->count] = c;
                frame->values[frame->count++] = args[params];
            }
            continue;
        }
        if (params >= argc) return false;
        frame->decls[frame->count] = c;
        frame->values[frame->count] = as_param(s, c, inst, args[params]);
        if (holds_own_value(s, decl_type(s, c, inst))) frame->own[frame->count] = c;
        ++frame->count;
        ++params;
    }
    return params == argc;
}

// What overload resolution is told of an argument whose value is all the evaluator has: an
// integer's type, or a class object's.
Expr value_expr(Sema* s, const Value& v) {
    Expr x = {};
    x.category = kPrvalue;
    if (is_record_value(s, v)) {
        x.type = v.type;
        x.category = kLvalue;
    } else if (is_closure_value(s, v)) {
        x.type = v.type;  // (a lambda, its captures held in the cells)
    } else if (v.object == 0 && v.width != 0) {
        x.type = v.type != 0 ? v.type : type_builtin(s, v.width == 64 ? (v.is_unsigned ? Builtin::ULongLong : Builtin::LongLong) : (v.is_unsigned ? Builtin::UInt : Builtin::Int));
    }
    return x;
}

// The fields of the object a constructor makes (`e->this_value`, of class `record`), before its
// body runs: each from its member initializer in `body` (0 for none), else from its default
// member initializer, else left zero. Bases that hold something, and members of class type or
// references given a value, are not followed yet.
// "{f()...}" among an array's elements: one element for each of the packs' elements, set from
// *index on.
static bool fill_array_pack(Eval* e, const Node& it, QualType element, u64 length, u32 object, u32 at, u64* index, u32 depth) {
    Opened o = {};
    if (!open_packs(e, it.first, it.tok, &o)) return fail(e, Why::Call);
    for (u32 i = 0; i < o.count; ++i, ++*index) {
        if (*index >= length || !pack_step_begin(e, o, i)) return fail(e, Why::Call);
        Value v = {};
        bool ok = eval(e, it.first, &v, depth + 1);
        pack_step_end(e, o);
        if (!ok) return false;
        Value converted = {};
        ok = scalar_value(e, v, it.first, element, false, &converted, depth + 1);
        u64 have = 0;
        Value* slots = block_slots(e, object, &have);
        if (!ok || slots == nullptr || at + *index >= have) return fail(e, Why::Call);
        slots[at + *index] = converted;
    }
    return true;
}

// The elements of an array of numbers or pointers, of type `array`, from braces `in`, into the
// slots of block `object` from `at`: "{a, b}", or "{{a}, {b}}" a row each. Those not given
// stay zero.
static bool fill_array(Eval* e, QualType array, const Node& in, u32 object, u32 at, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Type c = canonical_type(s, array);
    if (c.kind != TypeKind::Array || depth > 128) return fail(e, Why::Call);
    u32 stride = slot_count(s, c.a, 0);
    bool rows = canonical_type(s, c.a).kind == TypeKind::Array;
    u64 have = 0;
    u64 index = 0;
    for (u32 item = in.first; item != 0; item = p->nodes.data[item].next, ++index) {
        const Node& it = p->nodes.data[item];
        if (index >= c.b || stride == 0) return fail(e, Why::Call);
        if (rows) {
            if (it.kind != NodeKind::InitList || !fill_array(e, c.a, it, object, at + static_cast<u32>(index) * stride, depth + 1)) return fail(e, Why::Call);
            continue;
        }
        if (it.kind == NodeKind::Pack && !rows) {
            if (!fill_array_pack(e, it, c.a, c.b, object, at, &index, depth)) return false;
            --index;  // (the loop steps past the last)
            continue;
        }
        // (A number in braces of its own, "Values{ {false} }": that number; "{}" zero.)
        u32 value_node = item;
        if (it.kind == NodeKind::InitList) {
            if (it.first == 0) continue;
            if (it.first != it.last || p->nodes.data[it.first].kind == NodeKind::InitList) return fail(e, Why::Call);
            value_node = it.first;
        }
        bool pointer = canonical_type(s, c.a).kind == TypeKind::Pointer;
        if (pointer && p->nodes.data[value_node].kind == NodeKind::Nullptr) continue;  // (a null pointer: zero)
        Value v = {};
        if (!eval(e, value_node, &v, depth + 1)) return false;
        bool ok = pointer && !is_record_value(s, v) && (v.object != 0 || v.bits == 0 || function_address_value(s, v));
        Value converted = v;
        if (pointer && !pointer_as(e, value_node, c.a, &converted, depth)) return fail(e, Why::Call);
        if (!pointer || is_record_value(s, v)) ok = scalar_value(e, v, value_node, c.a, false, &converted, depth + 1);
        Value* slots = block_slots(e, object, &have);
        if (!ok || slots == nullptr || at + index >= have) return fail(e, Why::Call);
        slots[at + index] = converted;
    }
    return true;
}

// The member initializer in constructor body `body` that names base class `base`, or 0.
// A member initializer that is one for each of several bases, "B()...", "El<T, I>(Args)...":
// its packs, and the element that makes the base asked for.
struct BaseExpansion {
    u32 packs[8];
    u32 found;
    u32 element;
};
UC_ASSERT_PLAIN_DATA(BaseExpansion);

// The member initializer of `body` that makes base `base` (of instance `base_inst`), or 0. One
// that is one for each of several bases is given with *expansion's found not 0.
static u32 base_mem_init(Sema* s, u32 body, u32 base, u32 base_inst, Env env, BaseExpansion* expansion) {
    u32 inst = env.inst;
    const Parser* p = s->p;
    u32 key = tag_key(s, base);
    u32 name = p->decls.data[base].name;
    *expansion = {};
    for (u32 child = p->nodes.data[body].first; child != 0; child = p->nodes.data[child].next) {
        const Node& written = p->nodes.data[child];
        if (written.kind != NodeKind::MemInit) continue;
        u32 close = written.extra > written.tok ? skip_group(s, written.extra, p->toks.count) : 0;
        if (close != 0 && tok_is(s, close, Tok::Ellipsis)) {
            // (Its type for each element, in turn.)
            BaseExpansion each = {};
            u32 count = 0;
            if (!find_packs(s, written.tok, close, env, each.packs, 8, &each.found, &count) || each.found == 0) continue;
            for (u32 k = 0; k < count; ++k) {
                pack_begin(s, each.packs, each.found, env, k);
                QualType meant = read_type_id(s, written.tok, written.extra, env);
                pack_end(s, each.found);
                const Type c = meant != 0 && !is_unresolved(s, meant) ? canonical_type(s, meant) : Type{};
                if (c.kind == TypeKind::Record && (base_inst != 0 ? c.d == base_inst : tag_key(s, c.a) == key)) {
                    each.element = k;
                    *expansion = each;
                    return child;
                }
            }
            continue;
        }
        if (base_inst != 0 && written.extra > written.tok && tok_is(s, written.extra - 1, Tok::Greater)) {
            // (With its arguments written, "H<int>(5), H<double>(2.5)": the instance they name, as the class may have bases that
            // are others of the template.)
            const QualType named = read_type_id(s, written.tok, written.extra, env);
            const Type c = named != 0 && !is_unresolved(s, named) ? canonical_type(s, named) : Type{};
            if (c.kind == TypeKind::Record && tag_key(s, c.a) == key && c.d != 0) {
                if (c.d == base_inst) return child;
                continue;
            }
        }
        if (written.ref != 0) {
            DeclKind kind = p->decls.data[written.ref].kind;
            if (kind == DeclKind::Field) continue;
            if ((kind == DeclKind::Class || kind == DeclKind::ClassTemplate) && tag_key(s, kind == DeclKind::ClassTemplate ? p->decls.data[written.ref].target : written.ref) == key) return child;
            if (kind == DeclKind::Typedef) {
                // (By an alias of it, "using _Base = _Choose_atomic_base_t<_Ty>;" ... "_Base(_Value)",
                // in the constructor's instance.)
                QualType named = decl_type(s, written.ref, inst);
                if (named != 0 && !is_unresolved(s, named)) {
                    const Type c = canonical_type(s, named);
                    if (c.kind == TypeKind::Record && (base_inst != 0 ? c.d == base_inst : tag_key(s, c.a) == key)) return child;
                }
            }
        }
        // (By its name, "Base<T>(x)" of a class template's instance.)
        const PpToken& word = tok_at(s, written.tok);
        if (word.kind == Tok::Identifier && word.ident == name) return child;
        // (By any other name that means it here: an alias template with its arguments,
        // "UE::Core::Private::Atomic::TAtomicBaseType_T<T>(Arg)".)
        QualType meant = written.extra > written.tok ? read_type_id(s, written.tok, written.extra, env) : 0;
        if (meant != 0 && !is_unresolved(s, meant)) {
            const Type c = canonical_type(s, meant);
            if (c.kind == TypeKind::Record && (base_inst != 0 ? c.d == base_inst : tag_key(s, c.a) == key)) return child;
        }
    }
    return 0;
}

bool construct(Eval* e, QualType type, const Value* args, const Expr* typed, u32 argc, Value* out, u32 depth);

static bool construct_base_from(Eval* e, QualType base_type, const Value* args, const Expr* typed, u32 argc, u32 base_slot, u32 depth);
static bool expanded_args(Eval* e, u32 node, Value* args, Expr* typed, u32* argc, u32 cap, u32 depth, Value* places = nullptr, QualType* place_types = nullptr);
static Expr constructor_arg(Eval* e, u32 arg, const Value& v, u32 depth);
static bool eval_argument(Eval* e, u32 node, Value* out, Value* place, QualType* type, u32 depth);
static bool place_for(Sema* s, QualType param, QualType type, Value* place);
static void as_evaluated(const Sema* s, const Value& place, Value* v);

// Base `base_type` of the object a constructor makes (`e->this_value`), whose slots begin at
// `base_slot` of it: made from member initializer `mi` ("Base(args)", "Base{args}"; 0 for
// none, by its default constructor), and copied into place.
static bool filled_aggregate(Sema* s, QualType record);

static Value argument_place(Eval* e, u32 node, const Value& v, u32 depth);

// Whether a parameter of type `param` is a reference to a number or a pointer that is not const.
static bool writes_a_number(Sema* s, QualType param) {
    if (param == 0 || is_unresolved(s, param)) return false;
    const Type c = canonical_type(s, param);
    if (c.kind != TypeKind::LValueRef || is_unresolved(s, c.a) || (canonical(s, c.a) & kQualConst)) return false;
    const TypeKind kind = canonical_type(s, c.a).kind;
    return kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Pointer;
}

// Where a constructor's argument `node` of value `v` is, a number or a pointer that eval_argument gave no place for: what a parameter that is a
// reference is bound to.
static void place_number(Eval* e, u32 node, const Value& v, Value* place, u32 depth) {
    if (e->cells != nullptr && place->width == 0 && !is_record_value(e->s, v) && scalar_lvalue_type(e, node) != 0) *place = argument_place(e, node, v, depth);
}

static bool construct_base(Eval* e, QualType base_type, u32 mi, u32 base_slot, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Value args[8] = {};
    Value places[8] = {};
    Expr typed[8] = {};
    u32 argc = 0;
    const u32 living = e->cells != nullptr ? e->cells->living_count : 0;
    u32 first = mi != 0 ? p->nodes.data[mi].first : 0;
    if (first != 0 && p->nodes.data[first].kind == NodeKind::InitList && p->nodes.data[first].next == 0) {
        if (p->nodes.data[first].first != 0 && filled_aggregate(s, base_type)) {
            // (An aggregate, "V{k, 3}": its members from those.)
            Value made = {};
            Value part = e->this_value;
            part.bits += base_slot;
            return (local_object(e, base_type, first, &made, depth + 1) && is_record_value(s, made) && move_slots(e, base_type, made, part)) || fail(e, Why::Call);
        }
        first = p->nodes.data[first].first;
    }
    for (u32 arg = first; arg != 0; arg = p->nodes.data[arg].next) {
        if (argc >= 8 || p->nodes.data[arg].kind == NodeKind::InitList) return fail(e, Why::Call);
        if (p->nodes.data[arg].kind == NodeKind::Pack) {
            // ("Tup<T...>(Rest...)": each element of the pack.)
            if (!expanded_args(e, arg, args, typed, &argc, 8, depth)) return fail(e, e->why == Why::None ? Why::Call : e->why);
            continue;
        }
        QualType named = 0;
        if (!eval_argument(e, arg, &args[argc], &places[argc], &named, depth)) return false;
        place_number(e, arg, args[argc], &places[argc], depth);
        typed[argc] = constructor_arg(e, arg, args[argc], depth);
        ++argc;
    }
    e->made_from_places = places;
    return construct_base_from(e, base_type, args, typed, argc, base_slot, depth) && (e->cells == nullptr || end_objects(e, living, true, depth));
}

// Whether a base of class `type`, or an object handed on to another constructor, is given a temporary of its own class,
// "B(B(4))", that a constructor written copies or moves: it is not made in place as other objects are (CWG 2403).
static bool copied_from_temporary(Sema* s, QualType type, const Expr* typed, u32 argc) {
    return argc == 1 && typed[0].type != 0 && typed[0].category == kPrvalue && ((canonical(s, typed[0].type) ^ canonical(s, type)) & ~kQualMask) == 0 &&
           copies_by_constructor(s, type);
}

// Base `base_type` of the object a constructor makes, at `base_slot` of it: made by the
// constructor that takes `args`, and copied into place.
static bool construct_base_from(Eval* e, QualType base_type, const Value* args, const Expr* typed, u32 argc, u32 base_slot, u32 depth) {
    Value made = {};
    Expr temporary = {};
    if (copied_from_temporary(e->s, base_type, typed, argc)) {
        temporary = typed[0];
        temporary.category = kXvalue;
        typed = &temporary;
    }
    if (!construct(e, base_type, args, typed, argc, &made, depth + 1)) return false;
    Value part = e->this_value;
    part.bits += base_slot;
    return move_slots(e, base_type, made, part) || fail(e, Why::Call);
}

// Whether an object of class type `record` made by its default constructor is made as a
// constant: a constructor that is constexpr, or the class's own (or "= default"), whose bases and
// members of class type with no default initializer are so made too.
static bool default_made_constant(Sema* s, QualType record, u32 depth) {
    const Parser* p = s->p;
    if (depth > 64) return false;
    OverloadResult r = resolve_constructor(s, record, nullptr, 0, false, false);
    if (r.kind == Overload::Chosen && r.implicit == kImplicitNone && p->decls.data[r.decl].init != 0) return is_constexpr_function(s, r.decl);
    if (r.kind != Overload::None && (r.kind != Overload::Chosen)) return false;
    const Type c = canonical_type(s, record);
    Why why = Why::None;
    const RecordLayout* layout = c.kind == TypeKind::Record ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || layout->vbase_count != 0) return false;
    for (u32 i = 0; i < layout->base_count; ++i) {
        const BasePlace b = s->bases.data[layout->first_base + i];
        if (!default_made_constant(s, type_record(s, b.decl, b.inst), depth + 1)) return false;
    }
    for (u32 i = 0; i < layout->field_count; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        if (p->decls.data[field].kind != DeclKind::Field || p->decls.data[field].init != 0) continue;
        QualType type = decl_type(s, field, layout->inst);
        if (type == 0 || is_unresolved(s, type)) return false;
        while (canonical_type(s, type).kind == TypeKind::Array) type = canonical_type(s, type).a;
        if (canonical_type(s, type).kind == TypeKind::Record && !default_made_constant(s, canonical(s, type) & ~kQualMask, depth + 1)) return false;
    }
    return true;
}

// The members of a class laid out as `layout` that hold values, in order: its fields, and in
// the place of an unnamed struct or union in it, its members (a union's first only), each with
// the instance it is declared in. False where there are more than `cap`.
// Whether member `field` of `layout`, or a member of the unnamed struct or union it is, has a
// default member initializer.
static bool holds_default_init(Sema* s, const RecordLayout* layout, u32 field, u32 depth) {
    const Decl& fd = s->p->decls.data[field];
    if (fd.kind != DeclKind::Class || fd.name != 0) return fd.kind == DeclKind::Field && fd.init != 0;
    Why why = Why::None;
    const Type ac = canonical_type(s, member_type(s, layout, field));
    const RecordLayout* inner = ac.kind == TypeKind::Record ? layout_of(s, ac.a, ac.d, &why) : nullptr;
    if (inner == nullptr || depth > 8) return true;
    for (u32 i = 0; i < inner->field_count; ++i) {
        if (holds_default_init(s, inner, s->field_decls.data[inner->first_field + i], depth + 1)) return true;
    }
    return false;
}

// (A union's member other than its first that is the one made, by the constructor,
// "SooRep() : short_rep() {}", or by its default initializer, "union { char data[8];
// std::true_type dummy = {}; }": the leaf in the union's place, its bit set in *stand_ins.
// Without stand_ins, or where two would be made, none is.)
static bool member_leaves(Sema* s, const RecordLayout* layout, u32* out, u32* insts, u32 cap, u32* count, u32 depth, u32 body = 0, u64* stand_ins = nullptr) {
    const Parser* p = s->p;
    if (depth > 8) return false;
    bool is_union = (layout->flags & kLayoutUnion) != 0;
    // (A union whose initialized member is not its first, "union { int* l; uint64 bits = 7; }",
    // "union { struct { int A, B, C; }; int ABC[3] = {...}; }": its slots hold only the first.
    // Unless the constructor gives the first a value, "FIndex2i(int ValA, int ValB) : A(ValA),
    // B(ValB)", which leaves the other's default initializer unused.)
    bool first_given = false;
    if (is_union && body != 0 && layout->field_count != 0 && *count < cap) {
        u32 before = *count;
        RecordLayout first_only = *layout;
        first_only.field_count = 1;
        first_only.flags &= ~kLayoutUnion;
        if (member_leaves(s, &first_only, out, insts, cap, count, depth + 1)) {
            for (u32 child = p->nodes.data[body].first; child != 0 && !first_given; child = p->nodes.data[child].next) {
                const Node& written = p->nodes.data[child];
                if (written.kind != NodeKind::MemInit || written.ref == 0) continue;
                for (u32 k = before; k < *count; ++k) first_given = first_given || out[k] == written.ref;
            }
        }
        *count = before;
    }
    u32 chosen = 0;
    for (u32 i = 1; is_union && !first_given && body != 0 && chosen == 0 && i < layout->field_count; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        for (u32 child = p->nodes.data[body].first; child != 0 && chosen == 0; child = p->nodes.data[child].next) {
            const Node& written = p->nodes.data[child];
            if (written.kind == NodeKind::MemInit && written.ref == field && p->decls.data[field].kind == DeclKind::Field) chosen = i;
        }
    }
    for (u32 i = 1; is_union && !first_given && chosen == 0 && i < layout->field_count; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        if (!holds_default_init(s, layout, field, depth)) continue;
        if (stand_ins == nullptr || p->decls.data[field].kind != DeclKind::Field) return false;
        for (u32 k = i + 1; k < layout->field_count; ++k) {
            if (holds_default_init(s, layout, s->field_decls.data[layout->first_field + k], depth)) return false;
        }
        chosen = i;
    }
    if (chosen != 0) {
        if (stand_ins == nullptr || *count == cap || *count >= 64) return false;
        out[*count] = s->field_decls.data[layout->first_field + chosen];
        insts[*count] = layout->inst;
        *stand_ins |= u64{1} << *count;
        ++*count;
        return true;
    }
    for (u32 i = 0; i < layout->field_count; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        const Decl& fd = p->decls.data[field];
        if (fd.kind == DeclKind::Class && fd.name == 0 && depth < 8) {
            Why why = Why::None;
            const Type ac = canonical_type(s, member_type(s, layout, field));
            const RecordLayout* inner = ac.kind == TypeKind::Record ? layout_of(s, ac.a, ac.d, &why) : nullptr;
            if (inner == nullptr || inner->base_count != 0 || inner->vbase_count != 0 || !member_leaves(s, inner, out, insts, cap, count, depth + 1, body, stand_ins)) return false;
        } else {
            if (*count == cap) return false;
            out[*count] = field;
            insts[*count] = layout->inst;
            ++*count;
        }
        if (is_union) break;
    }
    return true;
}

// construct_base, of member initializer `mi` that is one for each of several bases
// ("El<T, I>(Args)..."): with its packs' element for this base, the function's parameter packs
// among them.
static bool construct_base_element(Eval* e, QualType base_type, u32 mi, const BaseExpansion& expansion, u32 base_slot, u32 depth) {
    if (expansion.found == 0) return construct_base(e, base_type, mi, base_slot, depth);
    const Parser* p = e->s->p;
    const Node& written = p->nodes.data[mi];
    u32 close = skip_group(e->s, written.extra, p->toks.count);
    Opened o = {};
    if (close == 0 || !open_packs(e, mi, close, &o) || expansion.element >= o.count || !pack_step_begin(e, o, expansion.element)) return fail(e, Why::Call);
    bool made = construct_base(e, base_type, mi, base_slot, depth);
    pack_step_end(e, o);
    return made;
}

static bool init_fields_inner(Eval* e, QualType record, u32 body, u32 depth, bool bases_made);

bool init_fields(Eval* e, QualType record, u32 body, u32 depth, bool bases_made = false) {
    // (A default member initializer that makes its own class, "int k = X<A().k>::n;" in A, would
    // never end: the third time one record is open at once, it does not.)
    Sema* s = e->s;
    u32 same = 0;
    for (u32 i = 0; i < s->open_record_count; ++i) same += s->open_records[i] == record;
    if (same >= 3 || s->open_record_count >= 64) return fail(e, Why::Call);
    s->open_records[s->open_record_count++] = record;
    const u32 living = e->cells != nullptr ? e->cells->living_count : 0;
    const bool done = init_fields_inner(e, record, body, depth, bases_made) && (e->cells == nullptr || end_objects(e, living, true, depth));
    --s->open_record_count;
    return done;
}

static bool init_fields_inner(Eval* e, QualType record, u32 body, u32 depth, bool bases_made) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Type c = canonical_type(s, record);
    Why why = Why::None;
    const RecordLayout* layout = c.kind == TypeKind::Record ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || layout->vbase_count != 0) return fail(e, Why::Call);
    u32 base_slot = 0;
    u32 used_bases = 0;
    for (u32 i = 0; i < layout->base_count && !bases_made; ++i) {
        const BasePlace b = s->bases.data[layout->first_base + i];
        const RecordLayout* inner = layout_of(s, b.decl, b.inst, &why);
        if (inner == nullptr || depth > 64) return fail(e, Why::Call);
        QualType base_type = type_record(s, b.decl, b.inst);
        if (inner->field_count != 0 || inner->base_count != 0) {
            // A base that holds something: in an object no constructor makes, its members'
            // default initializers; under a constructor, made as its member initializer says
            // ("_Base128{_That}"), or by its default constructor.
            if (body != 0) {
                BaseExpansion expansion = {};
                u32 mi = base_mem_init(s, body, b.decl, b.inst, e->env, &expansion);
                if (mi != 0 && expansion.element == 0) ++used_bases;
                bool made = construct_base_element(e, base_type, mi, expansion, base_slot, depth + 1);
                if (!made) return false;
                base_slot += slot_count(s, base_type, 0);
                continue;
            }
            // (By its default constructor, which must be constexpr: "Reg() { ++Count; }" is run
            // when the program starts.)
            if (!construct_base(e, base_type, 0, base_slot, depth + 1)) return false;
        } else {
            // (An empty base, made by its default constructor: one that does something when the
            // program starts is not a constant's. Named so in the constructor, ": Super()".)
            BaseExpansion expansion = {};
            u32 mi = body != 0 ? base_mem_init(s, body, b.decl, b.inst, e->env, &expansion) : 0;
            if (mi != 0) {
                const Node& written = p->nodes.data[mi];
                u32 only = written.first;
                bool empty_list = only == 0 || (only == written.last && (p->nodes.data[only].kind == NodeKind::InitList || p->nodes.data[only].kind == NodeKind::ParenInit) &&
                                                p->nodes.data[only].first == 0);
                if (expansion.element == 0) ++used_bases;
                // (Given arguments, "Tup<T...>(Rest...)": by the constructor they choose.)
                if (!empty_list) {
                    bool made = construct_base_element(e, base_type, mi, expansion, base_slot, depth + 1);
                    if (!made) return false;
                    base_slot += slot_count(s, base_type, 0);
                    continue;
                }
            }
            if (!default_made_constant(s, base_type, depth + 1)) return fail(e, Why::Call);
        }
        base_slot += slot_count(s, base_type, 0);
    }
    // (Where a default member initializer is taken, as clang has it: at the constructor.)
    const u32 maker = e->env.of;
    const u32 site = body != 0 && maker != 0 && p->decls.data[maker].name == kNameConstructor ? p->decls.data[maker].tok : body == 0 ? implicit_constructor_token(s, *layout) : 0;
    const u32 living = e->cells != nullptr ? e->cells->living_count : 0;
    u32 used = 0;
    // Its members, and those of the unnamed structs and unions in it in their place (of a union,
    // the first's: the one whose slots it has), each with the instance it is declared in.
    u32 leaves[64] = {};
    u32 leaf_insts[64] = {};
    u32 leaf_count = 0;
    u64 stand_ins = 0;
    if (!member_leaves(s, layout, leaves, leaf_insts, 64, &leaf_count, 0, body, &stand_ins)) return fail(e, Why::Call);
    for (u32 i = 0; i < leaf_count; ++i) {
        u32 field = leaves[i];
        const Decl& fd = p->decls.data[field];
        // (What the member before it made is gone when that is made.)
        if (fd.kind != DeclKind::Field || (e->cells != nullptr && !end_objects(e, living, true, depth))) return fail(e, Why::Call);
        // The initializer written for it: by the declaration the parser found, or by its name
        // (the parser may have found a parameter named as the member is, "Data(Data)").
        u32 mi = 0;
        for (u32 child = body != 0 ? p->nodes.data[body].first : 0; child != 0 && mi == 0; child = p->nodes.data[child].next) {
            const Node& written = p->nodes.data[child];
            if (written.kind != NodeKind::MemInit) continue;
            const PpToken& name = tok_at(s, written.tok);
            bool unfound = written.ref == 0 || p->decls.data[written.ref].kind != DeclKind::Field;
            bool by_name = unfound && name.kind == Tok::Identifier && name.ident == fd.name && written.extra == written.tok + 1;
            if (written.ref == field || by_name) mi = child;
        }
        if (mi != 0) ++used;
        u32 init = mi != 0 ? mi : fd.init;
        // ("m{...}": the braced list itself.)
        if (mi != 0 && p->nodes.data[mi].first != 0 && p->nodes.data[mi].first == p->nodes.data[mi].last && p->nodes.data[p->nodes.data[mi].first].kind == NodeKind::InitList) {
            init = p->nodes.data[mi].first;
        }
        QualType type = decl_type(s, field, leaf_insts[i]);
        if (type == 0 || is_unresolved(s, type)) return fail(e, Why::Call);
        TypeKind kind = canonical_type(s, type).kind;
        if (stand_ins & (u64{1} << i)) {
            // (A union's member other than its first: the one it has.)
            u32 at = 0;
            QualType slot_type = 0;
            UnionsAround unions = {};
            if (!field_slot(s, record, field, &at, &slot_type, 0, &unions) || !union_members(e, e->this_value, unions, true)) return fail(e, Why::Call);
        }
        if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) {
            Eval in_class = *e;
            if (mi == 0) enter_default_member(&in_class, leaf_insts[i], field, site);
            Value bound = {};
            u32 at = 0;
            QualType slot_type = 0;
            u64 have = 0;
            if (!bind_member(&in_class, init, type, &bound, depth + 1)) return fail(e, in_class.why == Why::None ? Why::Call : in_class.why);
            Value* slots = block_slots(e, e->this_value.object, &have);
            if (!field_slot(s, record, field, &at, &slot_type, 0) || slots == nullptr || e->this_value.bits + at >= have) return fail(e, Why::Call);
            slots[e->this_value.bits + at] = bound;
            continue;
        }
        if (init != 0 ? kind == TypeKind::Vector || kind == TypeKind::Record : kind == TypeKind::Record && !(layout->flags & kLayoutUnion)) {
            // A vector or an object given one of its type: "XY(InXY)". Its slots, copied.
            // (An object given nothing is made by its default constructor: "_Atomic_padded<T>
            // _Storage;" of a std::atomic<T> made by "_Base()".)
            const Node in = init != 0 ? p->nodes.data[init] : Node{};
            bool listed = in.kind == NodeKind::MemInit || in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit;
            // ("m()" and "m{}" value-initialize it: by its constructor, or as an aggregate.)
            u32 value_node = listed && in.first != 0 && in.first == in.last ? in.first : init;
            Eval in_class = *e;
            if (mi == 0) enter_default_member(&in_class, leaf_insts[i], field, site);
            Value v = {};
            // (Arguments that are not one object of its type initialize it as an aggregate, or
            // by its constructor: "_Storage{_Value}" of an _Atomic_padded<bool>, "Element(Value)"
            // of a std::atomic<T>.)
            bool whole = !listed && init != 0;
            // ("std::atomic<bool> b = false;": copy-initialized by its converting constructor.)
            if (value_node != init || whole) {
                QualType one = expression_type(&in_class, value_node, depth + 1);
                whole = one != 0 && !is_unresolved(s, one) && (canonical(s, one) & ~kQualMask) == (canonical(s, type) & ~kQualMask);
            }
            if (whole ? !eval(&in_class, value_node, &v, depth + 1) || (is_record_value(s, v) && has_own_life(s, v.type) && !object_from(&in_class, value_node, v, &v, depth + 1)) : !local_object(&in_class, type, init, &v, depth + 1)) {
                return fail(e, in_class.why == Why::None ? Why::Call : in_class.why);
            }
            u32 length = slot_count(s, type, 0);
            u32 at = 0;
            QualType slot_type = 0;
            if (!is_record_value(s, v) || (canonical(s, v.type) & ~kQualMask) != (canonical(s, type) & ~kQualMask) || length == 0 ||
                !field_slot(s, record, field, &at, &slot_type, 0)) {
                return fail(e, Why::Call);
            }
            Value part = e->this_value;
            part.bits += at;
            if (!move_slots(e, type, v, part)) return fail(e, Why::Call);
            continue;
        }
        if (kind != TypeKind::Builtin && kind != TypeKind::Enum && kind != TypeKind::Pointer && kind != TypeKind::MemberPointer) {
            // (An array of numbers given nothing is zeros; a member of class type has a
            // constructor of its own to run, not followed yet.)
            QualType element = type;
            while (canonical_type(s, element).kind == TypeKind::Array) element = canonical_type(s, element).a;
            TypeKind inner = canonical_type(s, element).kind;
            // ("Hash{}" and "Hash()" are zeros too.)
            const Node in = init != 0 ? p->nodes.data[init] : Node{};
            bool zeros = init == 0 || ((in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit || in.kind == NodeKind::MemInit) && in.first == 0);
            if (zeros && (inner == TypeKind::Builtin || inner == TypeKind::Enum || inner == TypeKind::Pointer || inner == TypeKind::MemberPointer)) continue;
            const Type at_type = canonical_type(s, type);
            if (zeros && at_type.kind == TypeKind::Array && inner == TypeKind::Record) {
                // An array of objects given nothing or "()": each made as one is by "{}" (its
                // default constructor, or zeros), the same for each, "Bytes InlineData[64];" of
                // a TInlineAllocator.
                Eval in_class = *e;
                enter_default_member(&in_class, leaf_insts[i], field, site);
                if (!ends_trivially(s, element)) {
                    // (Each by itself, for what it does.)
                    const u32 one_slots = slot_count(s, element, 0);
                    u32 at = 0;
                    QualType slot_type = 0;
                    if (one_slots == 0 || !field_slot(s, record, field, &at, &slot_type, 0)) return fail(e, Why::Call);
                    for (u32 k = 0, whole_count = slot_count(s, type, 0); k < whole_count; k += one_slots) {
                        Value one = {};
                        Value part = e->this_value;
                        part.bits += at + k;
                        if (!local_object(&in_class, canonical(s, element) & ~kQualMask, 0, &one, depth + 1) || !is_record_value(s, one) || !move_slots(e, element, one, part)) {
                            return fail(e, in_class.why == Why::None ? Why::Call : in_class.why);
                        }
                    }
                    continue;
                }
                Value one = {};
                if (!local_object(&in_class, canonical(s, element) & ~kQualMask, 0, &one, depth + 1) || !is_record_value(s, one)) {
                    return fail(e, in_class.why == Why::None ? Why::Call : in_class.why);
                }
                u32 each = slot_count(s, element, 0);
                u32 whole_count = slot_count(s, type, 0);
                u32 at = 0;
                QualType slot_type = 0;
                u64 have = 0;
                u64 have_from = 0;
                const Value* from = block_slots(e, one.object, &have_from);
                Value* to = block_slots(e, e->this_value.object, &have);
                if (each == 0 || whole_count % each != 0 || !field_slot(s, record, field, &at, &slot_type, 0) || from == nullptr || to == nullptr ||
                    one.bits + each > have_from || e->this_value.bits + at + whole_count > have) {
                    return fail(e, Why::Call);
                }
                for (u32 k = 0; k < whole_count; ++k) to[e->this_value.bits + at + k] = from[one.bits + k % each];
                continue;
            }
            if (at_type.kind == TypeKind::Array && in.kind == NodeKind::InitList && inner == TypeKind::Record) {
                // "b{Part(1), Part(2)}" of an array of objects: each made as an aggregate's member is.
                u32 at = 0;
                QualType slot_type = 0;
                Eval in_class = *e;
                if (mi == 0) enter_default_member(&in_class, leaf_insts[i], field, site);
                u32 item = in.first;
                if (!field_slot(s, record, field, &at, &slot_type, 0) || !fill_slots_of(&in_class, type, e->this_value.object, static_cast<u32>(e->this_value.bits) + at, init, &item, depth + 1) || item != 0) {
                    return fail(e, in_class.why == Why::None ? Why::Call : in_class.why);
                }
                continue;
            }
            if (at_type.kind == TypeKind::Array && (in.kind == NodeKind::InitList || (in.kind == NodeKind::ParenInit && in.first != 0)) && (inner == TypeKind::Builtin || inner == TypeKind::Enum || inner == TypeKind::Pointer || inner == TypeKind::MemberPointer)) {
                // "V{a, b}" or "V{{a}, {b}}" of an array of numbers or pointers: an element from
                // each, the rest zeros.
                u32 at = 0;
                QualType slot_type = 0;
                Eval in_class = *e;
                if (mi == 0) enter_default_member(&in_class, leaf_insts[i], field, site);
                if (!field_slot(s, record, field, &at, &slot_type, 0) || !fill_array(&in_class, type, in, e->this_value.object, static_cast<u32>(e->this_value.bits) + at, depth + 1)) {
                    return fail(e, in_class.why == Why::None ? Why::Call : in_class.why);
                }
                continue;
            }
            return fail(e, Why::Call);
        }
        if (init == 0) continue;
        const Node in = p->nodes.data[init];
        u32 value_node = init;
        Value v = int_value(0);
        if (in.kind == NodeKind::MemInit || in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) {
            if (in.first != in.last) return fail(e, Why::Call);
            value_node = in.first;  // (0 for "m()" and "m{}": zero)
        }
        if (kind == TypeKind::Pointer && value_node != 0 && p->nodes.data[value_node].kind == NodeKind::Nullptr) continue;  // (null: zero)
        if (value_node != 0) {
            // (A default member initializer is read in the class, not in the constructor.)
            Eval in_class = *e;
            if (mi == 0) enter_default_member(&in_class, leaf_insts[i], field, site);
            if (!eval(&in_class, value_node, &v, depth + 1)) return fail(e, in_class.why == Why::None ? Why::Call : in_class.why);
        }
        Value converted = {};
        bool ok = scalar_value(e, v, value_node, type, direct_initialized(s, init), &converted, depth + 1);
        if (!ok && kind == TypeKind::Pointer && v.object != 0 && !is_record_value(s, v) && !loses_class(s, type, v)) {
            converted = v;  // (an address the evaluator holds)
            ok = true;
        }
        u32 at = 0;
        QualType slot_type = 0;
        u64 have = 0;
        Value* slots = block_slots(e, e->this_value.object, &have);
        if (!ok || !field_slot(s, record, field, &at, &slot_type, 0) || slots == nullptr || e->this_value.bits + at >= have) return fail(e, Why::Call);
        bool is_bit_field = false;
        const u32 width = field_bit_width(s, field, leaf_insts[i], &is_bit_field);
        slots[e->this_value.bits + at] = is_bit_field ? bit_field_value(s, converted, type, width) : converted;
    }
    // (Any other member initializer, of a base or of the class itself, is not followed yet.)
    u32 written = 0;
    for (u32 child = body != 0 ? p->nodes.data[body].first : 0; child != 0; child = p->nodes.data[child].next) {
        if (p->nodes.data[child].kind == NodeKind::MemInit) ++written;
    }
    return written == used + used_bases || fail(e, Why::Call);
}

static bool expanded_args(Eval* e, u32 node, Value* args, Expr* typed, u32* argc, u32 cap, u32 depth, Value* places, QualType* place_types);

// The member initializer in constructor body `body` that names the constructor's own class
// `record`, "TStaticArray(...) : TStaticArray{PerElement, ...}": the constructor it delegates to.
// 0 if none does.
static u32 delegating_init(Sema* s, u32 body, QualType record, Env env) {
    const Parser* p = s->p;
    const Type rc = canonical_type(s, record);
    u32 name = p->decls.data[rc.a].name;
    for (u32 child = body != 0 ? p->nodes.data[body].first : 0; child != 0; child = p->nodes.data[child].next) {
        const Node& written = p->nodes.data[child];
        if (written.kind != NodeKind::MemInit) continue;
        if (written.ref != 0 && p->decls.data[written.ref].kind == DeclKind::Field) continue;
        const PpToken& word = tok_at(s, written.tok);
        if (word.kind != Tok::Identifier || word.ident != name) continue;
        // (Not a base that is another instance of the same template, "Tup<T...>(Rest...)" in
        // a constructor of Tup<H, T...>.)
        QualType meant = written.extra > written.tok + 1 ? read_type_id(s, written.tok, written.extra, env) : 0;
        if (meant != 0 && !is_unresolved(s, meant) && (canonical(s, meant) & ~kQualMask) != (canonical(s, record) & ~kQualMask)) continue;
        return child;
    }
    return 0;
}

// The object `e->this_value` made by the constructor member initializer `mi` delegates to.
static bool construct_delegated(Eval* e, QualType record, u32 mi, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node in = p->nodes.data[mi];
    u32 first = in.first;
    if (first != 0 && first == in.last && p->nodes.data[first].kind == NodeKind::InitList) first = p->nodes.data[first].first;
    Temp temp = temp_begin(&s->scratch);
    Value* args = push_array<Value>(&s->scratch, kMaxCallArgs);
    Value* places = push_array_zero<Value>(&s->scratch, kMaxCallArgs);
    Expr* typed = push_array<Expr>(&s->scratch, kMaxCallArgs);
    u32 argc = 0;
    bool ok = true;
    for (u32 arg = first; arg != 0 && ok; arg = p->nodes.data[arg].next) {
        if (p->nodes.data[arg].kind == NodeKind::Pack) {
            ok = expanded_args(e, arg, args, typed, &argc, kMaxCallArgs, depth) || fail(e, Why::Call);
            continue;
        }
        QualType named = 0;
        ok = argc < kMaxCallArgs && p->nodes.data[arg].kind != NodeKind::InitList && eval_argument(e, arg, &args[argc], &places[argc], &named, depth);
        if (ok) typed[argc] = constructor_arg(e, arg, args[argc], depth);
        ok = (ok && typed[argc].type != 0) || fail(e, Why::Call);
        ++argc;
    }
    Value made = {};
    e->made_from_places = places;
    if (ok && copied_from_temporary(s, record, typed, argc)) typed[0].category = kXvalue;
    ok = ok && construct(e, record, args, typed, argc, &made, depth + 1);
    e->made_from_places = nullptr;
    temp_end(temp);
    if (!ok) return false;
    return move_slots(e, record, made, e->this_value) || fail(e, Why::Call);
}

static bool list_array(Eval* e, u32 node, Value* out, u32 depth);

static bool construct_inner(Eval* e, QualType type, const Value* args, const Expr* typed, const Value* places, u32 argc, u32 site, Value* out, u32 depth);

bool construct(Eval* e, QualType type, const Value* args, const Expr* typed, u32 argc, Value* out, u32 depth) {
    // (A default argument that makes its own class, "B(int k = X<B().k>::n)", would never end: the
    // third time one class is being made at once, it does not.)
    Sema* s = e->s;
    u32 same = 0;
    for (u32 i = 0; i < s->open_made_count; ++i) same += s->open_made[i] == type;
    if (same >= 3 || s->open_made_count >= 64) return fail(e, Why::Call);
    s->open_made[s->open_made_count++] = type;
    const Value* places = e->made_from_places;
    const u32 site = e->made_at;
    e->made_from_places = nullptr;
    e->made_at = 0;
    bool done = construct_inner(e, type, args, typed, places, argc, site, out, depth);
    --s->open_made_count;
    return done;
}

static bool construct_inner(Eval* e, QualType type, const Value* args, const Expr* typed, const Value* places, u32 argc, u32 site, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    QualType record = canonical(s, type) & ~kQualMask;
    u32 length = slot_count(s, record, 0);
    if (length == 0 || e->calls >= 32 || depth > 128) return fail(e, Why::Call);
    if (argc == 1 && is_record_value(s, args[0]) && (canonical(s, args[0].type) & ~kQualMask) == record &&
        (typed[0].category == kPrvalue || !copies_by_constructor(s, record))) {
        return copy_object(e, args[0], out, typed[0].category != kPrvalue) || fail(e, Why::Call);
    }
    bool lists = false;
    for (u32 i = 0; i < argc; ++i) {
        lists = lists || typed[i].is_list;
        if (typed[i].type == 0) return fail(e, Why::Call);
    }
    OverloadResult r = resolve_constructor(s, record, typed, argc, false, false);
    if (lists && r.kind != Overload::Chosen) {
        // (Lists the overload rules here do not judge: the class's one constructor that takes
        // so many arguments.)
        const Type rc = canonical_type(s, record);
        u32 def = tag_definition(s, rc.a);
        u32 scope = def != 0 ? p->decls.data[def].own_scope : 0;
        const u32* latest = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
        u32 only = 0;
        u32 found = 0;
        for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& xd = p->decls.data[x];
            if (xd.scope != scope || xd.kind != DeclKind::Function || (xd.flags & (kDeclTemplated | kDeclSpecialization))) continue;
            QualType xt = decl_type(s, x, rc.d);
            if (xt == 0 || is_unresolved(s, xt) || canonical_type(s, xt).kind != TypeKind::Function || canonical_type(s, xt).c != argc) continue;
            if (only == 0 || (definition_of(s, x, rc.d) == definition_of(s, only, rc.d))) {
                if (only == 0) ++found;
                only = x;
            } else {
                ++found;
            }
        }
        if (found == 1) {
            r = {};
            r.kind = Overload::Chosen;
            r.decl = only;
            r.inst = rc.d;
            r.implicit = kImplicitNone;
        }
    }
    if (lists) {
        // (A list given: the chosen constructor's parameter of that place, made of it.)
        QualType chosen_type = r.kind == Overload::Chosen && r.implicit == kImplicitNone ? decl_type(s, r.decl, r.inst) : 0;
        if (chosen_type == 0 || is_unresolved(s, chosen_type) || canonical_type(s, chosen_type).kind != TypeKind::Function) return fail(e, Why::Call);
        const Type ft = canonical_type(s, chosen_type);
        Value* made = push_array<Value>(&s->scratch, argc);
        for (u32 i = 0; i < argc; ++i) {
            made[i] = args[i];
            if (!typed[i].is_list) continue;
            u32 list = static_cast<u32>(args[i].bits);
            QualType param = i < ft.c ? s->type_lists.data[ft.b + i] : 0;
            if (param == 0 || is_unresolved(s, param) || list == 0 || p->nodes.data[list].kind != NodeKind::InitList) return fail(e, Why::Call);
            const Type pc = canonical_type(s, param);
            u32 first = p->nodes.data[list].first;
            if (pc.kind == TypeKind::Record) {
                if (!local_object(e, canonical(s, param) & ~kQualMask, list, &made[i], depth + 1)) return false;
            } else if (pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef) {
                // (A reference to a class, or to an array: of what the list makes.)
                const TypeKind of = is_unresolved(s, pc.a) ? TypeKind::None : canonical_type(s, pc.a).kind;
                if (of == TypeKind::Record ? !local_object(e, canonical(s, pc.a) & ~kQualMask, list, &made[i], depth + 1) : of != TypeKind::Array || !list_array(e, list, &made[i], depth)) return fail(e, Why::Call);
            } else if ((pc.kind == TypeKind::Builtin || pc.kind == TypeKind::Enum || pc.kind == TypeKind::Pointer) && first == 0) {
                bool ok = false;
                made[i] = convert_to(s, int_value(0), param, &ok);
                if (pc.kind == TypeKind::Pointer) {
                    made[i] = make_value(0, 64, true);
                    made[i].type = canonical(s, param) & ~kQualMask;
                    ok = true;
                }
                if (!ok) return fail(e, Why::Call);
            } else if ((pc.kind == TypeKind::Builtin || pc.kind == TypeKind::Enum) && p->nodes.data[first].next == 0) {
                Value one = {};
                bool ok = false;
                if (!eval(e, first, &one, depth + 1)) return false;
                made[i] = convert_to(s, one, param, &ok);
                if (!ok) return fail(e, Why::Call);
            } else {
                return fail(e, Why::Call);
            }
        }
        args = made;
    }
    // No arguments, and a constructor that is the class's own or "= default": nothing is set.
    // (Not one only declared here, "FTlsValuesHolder();", defined in another place or file: a
    // user's constructor, which runs when the program starts.)
    bool defaulted = false;
    if (r.kind == Overload::Chosen && r.implicit == kImplicitNone && p->decls.data[r.decl].init == 0) {
        const DeclSyntax* sx = syntax_or_null(s, r.decl);
        defaulted = sx != nullptr && (sx->extra & kSyntaxDefaulted);
    }
    if (argc == 1 && r.kind == Overload::Chosen && is_record_value(s, args[0]) && (r.implicit == kImplicitCopy || r.implicit == kImplicitMove || defaulted)) {
        // (The class's own copy or move constructor, of an object of the class or of one derived from it.)
        Value from = args[0];
        if ((canonical(s, from.type) & ~kQualMask) != record) part_of_base(s, record, &from);
        // (What it takes the object by: "X&&", or "const X&" unless a member is copied from "T&" only.)
        bool moves = r.implicit == kImplicitMove;
        if (defaulted) {
            const QualType own_type = decl_type(s, r.decl, r.inst);
            const Type own = own_type != 0 && !is_unresolved(s, own_type) ? canonical_type(s, own_type) : Type{};
            moves = own.kind == TypeKind::Function && own.c != 0 && !is_unresolved(s, s->type_lists.data[own.b]) && canonical_type(s, s->type_lists.data[own.b]).kind == TypeKind::RValueRef;
        }
        u8 category = kXvalue;
        if (!moves) category = static_cast<u8>(kLvalue | (copies_from_const(s, record) ? u32{kNamedConst} : 0u));
        return ((canonical(s, from.type) & ~kQualMask) == record && copy_members(e, record, from, category, out, depth)) || fail(e, Why::Call);
    }
    bool nothing = argc == 0 && (r.kind == Overload::None || (r.kind == Overload::Chosen && (r.implicit != kImplicitNone || defaulted)));
    if (!nothing && (r.kind != Overload::Chosen || r.implicit != kImplicitNone)) return fail(e, Why::Call);
    if (!new_block(e, record, length, out)) return fail(e, Why::Call);
    if (nothing) {
        // (Its members' default initializers still give them their values.)
        Eval inner = {s, e->env, Why::None, nullptr, e->calls + 1, e->cells};
        inner.this_value = *out;
        return init_fields(&inner, record, 0, depth + 1) || fail(e, inner.why == Why::None ? Why::Call : inner.why);
    }
    u32 ctor = r.decl;
    u32 own_def = 0;
    u32 own_env = 0;
    Why own_why = Why::None;
    bool own_known = class_pattern(s, canonical_type(s, record).a, canonical_type(s, record).d, &own_def, &own_env, &own_why);
    if (r.kind == Overload::Chosen && ctor != 0 && own_known && p->scopes.data[p->decls.data[ctor].scope].owner != own_def) {
        // A constructor its class inherits ("using _Base::_Base;"): the base that has it made
        // by it, the other bases by their default constructors, and then its own members
        // by their default initializers.
        Why why = Why::None;
        const RecordLayout* layout = layout_of(s, canonical_type(s, record).a, canonical_type(s, record).d, &why);
        if (layout == nullptr || layout->vbase_count != 0) return fail(e, Why::Call);
        Eval inner = *e;
        inner.this_value = *out;
        u32 base_slot = 0;
        bool given = false;
        for (u32 i = 0; i < layout->base_count; ++i) {
            const BasePlace b = s->bases.data[layout->first_base + i];
            QualType base_type = type_record(s, b.decl, b.inst);
            bool takes = !given && resolve_constructor(s, base_type, typed, argc, false, false).decl == ctor;
            inner.made_from_places = takes ? places : nullptr;
            if (!construct_base_from(&inner, base_type, takes ? args : nullptr, takes ? typed : nullptr, takes ? argc : 0, base_slot, depth + 1)) {
                return fail(e, inner.why == Why::None ? Why::Call : inner.why);
            }
            given = given || takes;
            base_slot += slot_count(s, base_type, 0);
        }
        if (!given) return fail(e, Why::Call);
        if (layout->field_count == 0) return true;
        Eval members = {s, e->env, Why::None, nullptr, e->calls + 1, e->cells};
        members.this_value = *out;
        return init_fields(&members, record, 0, depth + 1, true) || fail(e, members.why == Why::None ? Why::Call : members.why);
    }
    {
        // A constructor declared in its class and defined after it ("template<typename T>
        // constexpr TVector<T>::TVector(T InF, TVectorConstInit) : X(InF) ..."): that definition.
        u32 defined = definition_of(s, ctor, r.inst);
        if (defined != 0 && p->decls.data[defined].init != 0) ctor = defined;
    }
    const Decl fd = p->decls.data[ctor];
    if (fd.init == 0 || !is_constexpr_function(s, ctor)) return fail(e, Why::Call);
    {
        // A base's constructor the class inherits ("using _Base128::_Base128;"): the base made by
        // it, the class's own members by their default initializers.
        u32 owner = fd.parent;
        if (owner != 0 && p->decls.data[owner].kind == DeclKind::FunctionTemplate) owner = p->decls.data[owner].parent;
        const Type rc = canonical_type(s, record);
        const RecordLayout* layout = nullptr;
        bool inherited = false;
        if (owner != 0 && p->decls.data[owner].kind == DeclKind::Class && tag_key(s, owner) != tag_key(s, rc.a)) {
            // (Only where the constructor's class is a base: one of a class template's
            // declarations is no other class.)
            Why why = Why::None;
            layout = layout_of(s, rc.a, rc.d, &why);
            for (u32 i = 0; layout != nullptr && i < layout->base_count && !inherited; ++i) {
                inherited = tag_key(s, s->bases.data[layout->first_base + i].decl) == tag_key(s, owner);
            }
        }
        if (inherited) {
            if (layout->vbase_count != 0) return fail(e, Why::Call);
            Eval inner = {s, e->env, Why::None, nullptr, e->calls + 1, e->cells};
            inner.this_value = *out;
            if (!init_fields(&inner, record, 0, depth + 1)) return fail(e, inner.why == Why::None ? Why::Call : inner.why);
            u32 base_slot = 0;
            for (u32 i = 0; i < layout->base_count; ++i) {
                const BasePlace b = s->bases.data[layout->first_base + i];
                QualType base_type = type_record(s, b.decl, b.inst);
                if (tag_key(s, b.decl) == tag_key(s, owner)) {
                    Value made = {};
                    e->made_from_places = places;
                    e->made_at = site;
                    if (!construct(e, base_type, args, typed, argc, &made, depth + 1)) return false;
                    Value part = *out;
                    part.bits += base_slot;
                    return move_slots(e, base_type, made, part) || fail(e, Why::Call);
                }
                base_slot += slot_count(s, base_type, 0);
            }
            return fail(e, Why::Call);
        }
    }
    Temp temp = temp_begin(&s->scratch);
    // The arguments, and the default arguments of the parameters past those given, each in the
    // constructor's own instance: "explicit constexpr FCsvWaitStatName(const char* InStatName,
    // const char* InFormattedStatName = nullptr)" given one.
    Value* full = push_array<Value>(&s->scratch, kMaxCallArgs);
    u32 full_count = 0;
    bool filled = argc <= kMaxCallArgs;
    for (; filled && full_count < argc; ++full_count) full[full_count] = args[full_count];
    for (u32 c = p->decls.data[ctor].first_child, i = 0; filled && c != 0; c = p->decls.data[c].next) {
        const Decl& pd = p->decls.data[c];
        if (pd.kind != DeclKind::Param || foreign_param(p, c) || (pd.flags & kDeclPack)) continue;
        if (i++ < argc) continue;
        Eval given = {s, Env{r.inst, ctor}, Why::None, nullptr, e->calls, e->cells, Value{}};
        given.in_default_argument = true;
        given.call_site = site_of(e) != 0 ? site_of(e) : site != 0 ? site : kNoSite;
        filled = full_count < kMaxCallArgs && pd.init != 0 && eval(&given, pd.init, &full[full_count], depth + 1);
        ++full_count;
    }
    Frame frame = {};
    filled = filled && fill_frame(s, ctor, r.inst, full, full_count, &frame);
    frame_enter(&frame, e->frame);
    const u32 living = e->cells->living_count;
    frame.living = e->frame != nullptr ? e->frame->living : 0;
    Eval inner = {s, Env{r.inst, ctor}, Why::None, &frame, e->calls + 1, e->cells};
    inner.this_value = *out;
    frame.making = *out;
    for (u32 i = 0; filled && i < frame.count; ++i) {
        const QualType param = decl_type(s, frame.decls[i], r.inst);
        if (i < argc && loses_class(s, param, frame.values[i]) && !is_unresolved(s, typed[i].type)) {
            const Type given = canonical_type(s, typed[i].type);
            if (given.kind == TypeKind::Pointer) filled = move_to_class(s, canonical(s, given.a) & ~kQualMask, &frame.values[i]);
        }
        if (places != nullptr && i < argc && !(p->decls.data[frame.decls[i]].flags & kDeclPack)) {
            Value place = places[i];
            filled = place_for(s, param, typed[i].type, &place) && (place.width != 0 || !writes_a_number(s, param));  // (what it writes would be lost)
            if (place.width == kWidthPlace) frame.values[i] = place;
            as_evaluated(s, place, &frame.values[i]);
        }
        if (places == nullptr && i < argc && writes_a_number(s, param)) filled = false;
        filled = filled && own_parameter(&inner, param, &frame.values[i], i < argc ? category_of(typed[i]) : u8{kPrvalue}, depth + 1);
    }
    frame.living = e->cells->living_count;
    Value result = {};
    u32 delegated = delegating_init(s, fd.init, record, inner.env);
    bool made = filled && (delegated != 0 ? construct_delegated(&inner, record, delegated, depth + 1) : init_fields(&inner, record, fd.init, depth + 1));
    Flow flow = made ? exec(&inner, fd.init, &result, depth + 1) : Flow::Fail;
    if ((flow == Flow::Next || flow == Flow::Return) && !end_objects(e, living, false, depth)) flow = Flow::Fail;
    temp_end(temp);
    if (e->cells->spoiled) return fail(e, Why::Call);
    if (flow != Flow::Next && flow != Flow::Return) return call_failed(e, inner);
    return true;
}

// The destructor of object `object`, of class or array `type`: what it does, and then its members' and its bases', the last first.
static bool destroy_object(Eval* e, Value object, QualType type, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (ends_trivially(s, type)) return true;
    const Type c = canonical_type(s, type);
    if (depth > 128 || e->calls >= 32) return false;
    if (c.kind == TypeKind::Array) {
        const u32 each = slot_count(s, c.a, 0);
        for (u32 i = c.b; i-- > 0;) {
            Value one = object;
            one.bits += u64{i} * each;
            if (!destroy_object(e, one, c.a, depth + 1)) return false;
        }
        return true;
    }
    u32 def = 0;
    u32 inst = 0;
    Why why = Why::None;
    const RecordLayout* layout = c.kind == TypeKind::Record ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || layout->vbase_count != 0 || !class_pattern(s, c.a, c.d, &def, &inst, &why)) return false;
    const u32 scope = p->decls.data[def].own_scope;
    const u32* named = scope != 0 ? p->names.find((u64{scope} << 32) | kNameDestructor) : nullptr;
    u32 fn = 0;
    for (u32 x = named != nullptr ? *named : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.parent != def) continue;
        if (d.kind != DeclKind::Function || fn != 0) return false;  // (one of several, each with its constraints)
        fn = x;
    }
    object.type = canonical(s, type) & ~kQualMask;
    if (fn != 0 && p->decls.data[fn].init == 0) {
        const DeclSyntax* sx = syntax_or_null(s, fn);
        if (sx != nullptr && (sx->extra & kSyntaxDefaulted)) {
            fn = 0;
        } else {
            fn = definition_of(s, fn, inst);
            if (fn == 0 || p->decls.data[fn].init == 0) return false;
        }
    }
    if (fn != 0) {
        if (!is_constexpr_function(s, fn)) return false;
        Temp temp = temp_begin(&s->scratch);
        Frame frame = {};
        fill_frame(s, fn, inst, nullptr, 0, &frame);
        frame_enter(&frame, e->frame);
        frame.making = object;
        frame.living = e->cells->living_count;
        const u32 before = e->cells->count;
        Eval inner = {s, Env{inst, fn}, Why::None, &frame, e->calls + 1, e->cells};
        inner.this_value = object;
        Value result = {};
        const Flow flow = exec(&inner, p->decls.data[fn].init, &result, depth + 1);
        cells_cut(e->cells, before);
        temp_end(temp);
        if (flow != Flow::Next && flow != Flow::Return) return false;
    }
    if (layout->flags & kLayoutUnion) return fn != 0;
    for (u32 i = layout->field_count; i-- > 0;) {
        const u32 field = s->field_decls.data[layout->first_field + i];
        const QualType held = member_type(s, layout, field);
        if (held == 0 || is_unresolved(s, held)) return false;
        if (ends_trivially(s, held)) continue;
        const Type hc = canonical_type(s, held);
        if (s->p->decls.data[field].kind == DeclKind::Class && hc.kind == TypeKind::Record) {
            // (The members of an unnamed union end where the program says.)
            const RecordLayout* inner = layout_of(s, hc.a, hc.d, &why);
            if (inner != nullptr && (inner->flags & kLayoutUnion)) continue;
        }
        u32 at = 0;
        QualType slot_type = 0;
        if (hc.kind == TypeKind::LValueRef || hc.kind == TypeKind::RValueRef) continue;
        if (!field_slot(s, object.type, field, &at, &slot_type, 0)) return false;
        Value part = object;
        part.bits += at;
        if (!destroy_object(e, part, held, depth + 1)) return false;
    }
    u32 at = 0;
    for (u32 i = 0; i < layout->base_count; ++i) at += slot_count(s, type_record(s, s->bases.data[layout->first_base + i].decl, s->bases.data[layout->first_base + i].inst), 0);
    for (u32 i = layout->base_count; i-- > 0;) {
        const BasePlace b = s->bases.data[layout->first_base + i];
        const QualType base = type_record(s, b.decl, b.inst);
        Value part = object;
        at -= slot_count(s, base, 0);
        part.bits += at;
        if (!destroy_object(e, part, base, depth + 1)) return false;
    }
    return true;
}

// The destructors of the objects made since Cells::living had `from`, the last first: of all, or only of the `temporaries`.
// What a call gives stays. Not run where nothing could see it (note_missed).
static bool end_objects(Eval* e, u32 from, bool temporaries, u32 depth) {
    Cells* cells = e->cells;
    for (u32 i = cells->living_count; i-- > from;) {
        const Living entry = cells->living[i];
        if (entry.state == kLivingGone || entry.state == kLivingResult || (temporaries && entry.state != kLivingTemporary)) continue;
        cells->living[i].state = kLivingGone;
        if (!cells->pointers) {
            cells->missed = true;
            continue;
        }
        Value object = make_value(entry.bits, 64, true);
        object.object = entry.object;
        if (!destroy_object(e, object, entry.type, depth + 1)) return fail(e, Why::Call);
        u64 have = 0;
        Value* slots = block_slots(e, entry.object, &have);
        for (u32 k = 0, count = slot_count(e->s, entry.type, 0); k < count && slots != nullptr && entry.bits + k < have; ++k) slots[entry.bits + k] = unknown_value();
    }
    u32 kept = from;
    for (u32 i = from; i < cells->living_count; ++i) {
        if (cells->living[i].state != kLivingGone) cells->living[kept++] = cells->living[i];
    }
    if (kept < cells->living_count) cells->living_count = kept;
    return true;
}

// Whether class `type` has an "operator new" or "operator delete" of its own, `name` or its array form.
static bool allocates_itself(Sema* s, QualType type, u32 name) {
    const Type c = canonical_type(s, type);
    u32 found = 0;
    u32 inst = 0;
    Why why = Why::None;
    return c.kind == TypeKind::Record && lookup_in_class(s, c.a, c.d, name, &found, &inst, &why, 0) != Found::No;
}

// A block that "new" makes, for an object of type `type`.
static bool heap_block(Eval* e, QualType type, u32 length, Value* out) {
    Cells* cells = e->cells;
    end_reclaim(e);
    if (length == 0 || u64{cells->count} + length + 1 > cells->cap) return false;
    cells->cap -= length + 1;
    std::memset(static_cast<void*>(cells->data + cells->cap), 0, (u64{length} + 1) * sizeof(Value));
    Value head = make_value(length, 64, true);
    head.object = kHeapLive;
    head.type = type;
    cells->data[cells->cap] = head;
    ++cells->allocated;
    *out = make_value(0, 64, true);
    out->object = cells->cap + 1;
    return true;
}

// Whether what is evaluated is in std::construct_at, the only function whose "::new (p) T(args...)" a constant evaluation
// may run ([expr.const]/6).
static bool in_construct_at(const Eval* e) {
    const Parser* p = e->s->p;
    const u32 fn = e->env.of;
    if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function || !str_eq(ident_text(e->s, p->decls.data[fn].name), str_lit("construct_at"))) return false;
    u32 parent = p->decls.data[fn].parent;
    while (parent > 1 && p->decls.data[parent].parent > 1) parent = p->decls.data[parent].parent;
    return parent != 0 && p->decls.data[parent].kind == DeclKind::Namespace && str_eq(ident_text(e->s, p->decls.data[parent].name), str_lit("std"));
}

// "new T", "new T(args)" and "new T[n]{...}" by the global operator new, which a constant evaluation may use where it deletes
// what they make ([expr.const]/5). None that is given arguments of its own.
static bool eval_new(Eval* e, u32 node, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 written = p->nodes.data[node].first;
    u32 placement = 0;
    if (written != 0 && p->nodes.data[written].kind == NodeKind::NewPlacement && in_construct_at(e)) {
        placement = p->nodes.data[written].first;
        written = p->nodes.data[written].next;
        if (placement == 0 || p->nodes.data[placement].next != 0) return fail(e, Why::Call);
    }
    if (e->cells == nullptr || written == 0 || p->nodes.data[written].kind != NodeKind::Type || !note_pointer(e)) return fail(e, Why::Call);
    bool invalid = false;
    const Expr x = unevaluated_expr(s, node, e->env, &invalid);
    const Type pointer = x.type != 0 && !invalid && !is_unresolved(s, x.type) ? canonical_type(s, x.type) : Type{};
    if (pointer.kind != TypeKind::Pointer || is_unresolved(s, pointer.a)) return fail(e, Why::Call);
    QualType element = canonical(s, pointer.a) & ~kQualMask;
    u32 bound = p->nodes.data[written].next;
    if (bound != 0 && (p->nodes.data[bound].kind == NodeKind::ParenInit || p->nodes.data[bound].kind == NodeKind::InitList)) bound = 0;
    const u32 init = bound != 0 ? p->nodes.data[bound].next : p->nodes.data[written].next;
    const u32 last = p->nodes.data[written].extra - 1;
    const Node in = init != 0 ? p->nodes.data[init] : Node{};
    u64 length = 0;
    bool array = bound != 0;
    if (!array && tok_is(s, last, Tok::RSquare)) {
        // ("new int[]{1, 2}": as many as there are.)
        const TypeKind kind = canonical_type(s, element).kind;
        for (u32 item = in.first; item != 0; item = p->nodes.data[item].next, ++length) {
            const NodeKind given = p->nodes.data[item].kind;
            if (given == NodeKind::Pack || given == NodeKind::String || given == NodeKind::Designator || (kind != TypeKind::Builtin && kind != TypeKind::Pointer)) return fail(e, Why::Call);
        }
        if (length == 0) return fail(e, Why::Call);
        array = true;
    } else if (!array) {
        // ("using A = int[2]; new A": an array too.)
        const QualType named = read_type_id(s, p->nodes.data[written].tok, p->nodes.data[written].extra, e->env);
        const Type nc = named != 0 && !is_unresolved(s, named) ? canonical_type(s, named) : Type{};
        if (nc.kind == TypeKind::Array && !(nc.flags & kTypeIncomplete)) {
            element = canonical(s, nc.a) & ~kQualMask;
            length = nc.b;
            array = true;
        }
    }
    if (placement == 0 && allocates_itself(s, element, array ? kNameOperatorNewArray : kNameOperatorNew)) return fail(e, Why::Call);
    QualType whole = element;
    if (array && bound == 0) {
        whole = type_array(s, element, static_cast<u32>(length), false);
    } else if (array) {
        Value count = {};
        if (!eval(e, bound, &count, depth + 1)) return false;
        if (count.object == 0 && !count.is_unsigned && value_signed(count) < 0) e->cells->misused = true;
        if (count.object != 0 || (!count.is_unsigned && value_signed(count) < 0) || count.bits > e->cells->end) return fail(e, Why::Call);
        whole = type_array(s, element, static_cast<u32>(count.bits), false);
    }
    const u32 each = slot_count(s, element, 0);
    const u64 slots = each != 0 && array ? u64{each} * canonical_type(s, whole).b : each;
    if (each == 0 || slots > e->cells->end) return fail(e, Why::Call);
    Value object = {};
    if (placement != 0) {
        if (slots == 0 || !eval(e, placement, &object, depth + 1)) return fail(e, Why::Call);
        to_contents(s, &object);
        u64 have = 0;
        const Value* target = object.object != 0 && !is_record_value(s, object) && !opaque_variable_block(s, object.object) ? block_slots(e, object.object, &have) : nullptr;
        if (target == nullptr || object.bits >= have || have - object.bits < slots || is_persistent_slot(s, target + object.bits)) return fail(e, Why::Call);
        const u32 at = static_cast<u32>(object.bits);
        Value made = {};
        // (What it is made from is worked out first: it may be of the object that was there.)
        if (!new_block(e, 0, static_cast<u32>(slots), &made)) return fail(e, Why::Call);
        if (!array && canonical_type(s, element).kind == TypeKind::Record) {
            if (!local_object(e, element, init, &made, depth + 1)) return false;
            if (!is_record_value(s, made)) return fail(e, Why::Call);
            // (The program ends it.)
            if (Living* entry = living_at(e->cells, made, 0); entry != nullptr && entry->state == kLivingTemporary) entry->state = kLivingGone;
        } else {
            u32 item = in.first;
            if (!fill_slots_of(e, whole, made.object, 0, init, &item, depth + 1) || item != 0) return fail(e, Why::Call);
            const TypeKind held = canonical_type(s, innermost_element(s, element)).kind;
            for (u64 i = 0; init == 0 && held != TypeKind::Record && i < slots; ++i) e->cells->data[made.object + i] = unknown_value();
        }
        if (!in_use(e, object.object, at, whole, true) || !move_slots(e, whole, made, object)) return fail(e, Why::Call);
        *out = object;
        out->type = canonical(s, x.type) & ~kQualMask;
        return true;
    }
    if (!array && canonical_type(s, element).kind == TypeKind::Record) {
        Value made = {};
        if (!local_object(e, element, init, &made, depth + 1)) return false;
        if (!is_record_value(s, made) || !heap_block(e, whole, each, &object) || !move_slots(e, element, made, object)) return fail(e, Why::Call);
    } else {
        // (One more slot, for an array of no elements.)
        if (!heap_block(e, whole, static_cast<u32>(slots) + (slots == 0), &object)) return fail(e, Why::Call);
        u32 item = in.first;
        if (slots != 0 && (!fill_slots_of(e, whole, object.object, 0, init, &item, depth + 1) || item != 0)) return fail(e, Why::Call);
        if (slots == 0 && item != 0) return fail(e, Why::Call);
        // (Numbers and pointers given nothing have no value until they are written.)
        const TypeKind held = canonical_type(s, innermost_element(s, element)).kind;
        for (u64 i = 0; init == 0 && held != TypeKind::Record && i < slots; ++i) e->cells->data[object.object + i] = unknown_value();
    }
    *out = object;
    out->type = canonical(s, x.type) & ~kQualMask;
    return true;
}

// "p->~T()" and "x.~T()", of a class or not: the object's destructor, and then nothing is there.
static bool destructor_call(Eval* e, const Node& callee, Value* out, u32 depth) {
    Sema* s = e->s;
    if (e->cells == nullptr || !note_pointer(e)) return fail(e, Why::Call);
    const bool arrow = callee.op == static_cast<u16>(Tok::Arrow);
    const bool own = s->p->nodes.data[callee.first].kind == NodeKind::This;
    QualType type = expression_type(e, callee.first, depth + 1);
    Type c = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) {
        type = c.a;
        c = canonical_type(s, type);
    }
    if (own || (arrow && c.kind != TypeKind::Pointer)) return fail(e, Why::Call);
    if (arrow) type = c.a;
    if (type == 0 || is_unresolved(s, type)) return fail(e, Why::Call);
    type = canonical(s, type) & ~kQualMask;
    c = canonical_type(s, type);
    Value object = {};
    if (!arrow && c.kind != TypeKind::Record) {
        const Value* place = place_of(e, callee.first, depth + 1);
        // (A local that is a number is no object of a block, and its end changes nothing.)
        *out = Value{};
        return place != nullptr;
    }
    if (!eval(e, callee.first, &object, depth + 1)) return false;
    if (arrow) to_contents(s, &object);
    u64 have = 0;
    Value* slots = object.object != 0 && !opaque_variable_block(s, object.object) ? block_slots(e, object.object, &have) : nullptr;
    const u32 length = slot_count(s, type, 0);
    if (slots == nullptr || length == 0 || object.bits >= have || have - object.bits < length || is_persistent_slot(s, slots + object.bits)) return fail(e, Why::Call);
    if (c.kind == TypeKind::Record && has_virtual_destructor(s, c.a, c.d)) return fail(e, Why::Call);  // (which one is not looked for here)
    const u32 at = static_cast<u32>(object.bits);
    if (!in_use(e, object.object, at, type, false)) return fail(e, Why::Constant);
    Value ended = make_value(at, 64, true);
    ended.object = object.object;
    if (!destroy_object(e, ended, type, depth + 1)) return fail(e, Why::Call);
    slots = block_slots(e, object.object, &have);
    for (u32 i = 0; i < length; ++i) {
        note_write(e, &slots[at + i]);
        slots[at + i] = unknown_value();
    }
    *out = Value{};
    return true;
}

// "delete p" and "delete[] p" of what those made: its destructor, and then it is gone.
static bool eval_delete(Eval* e, u32 node, Value* out, u32 depth) {
    Sema* s = e->s;
    const Node n = s->p->nodes.data[node];
    Value v = {};
    if (e->cells == nullptr || !eval(e, n.first, &v, depth + 1)) return fail(e, Why::Call);
    *out = Value{};
    if (is_record_value(s, v)) return fail(e, Why::Call);
    if (v.object == 0) return v.bits == 0 || fail(e, Why::Call);
    if (!is_heap(e->cells, v)) {
        // (Deleted before, or the address of what "new" never made.)
        e->cells->misused = true;
        return fail(e, Why::Call);
    }
    bool invalid = false;
    const Expr x = unevaluated_expr(s, n.first, e->env, &invalid);
    const Type pointer = x.type != 0 && !invalid && !is_unresolved(s, x.type) ? canonical_type(s, x.type) : Type{};
    if (pointer.kind != TypeKind::Pointer || is_unresolved(s, pointer.a)) return fail(e, Why::Call);
    const QualType named = canonical(s, pointer.a) & ~kQualMask;
    const u32 head = v.object - 1;
    const QualType whole = e->cells->data[head].type;
    const Type wc = canonical_type(s, whole);
    const bool array = n.op != 0;
    if (array != (wc.kind == TypeKind::Array)) e->cells->misused = true;
    if (array != (wc.kind == TypeKind::Array) || allocates_itself(s, named, array ? kNameOperatorDeleteArray : kNameOperatorDelete)) return fail(e, Why::Call);
    if (array ? v.bits != 0 || (canonical(s, wc.a) & ~kQualMask) != named : (canonical(s, whole) & ~kQualMask) != named) {
        // (By a base's pointer: only where the base's destructor is virtual.)
        const Type nc = canonical_type(s, named);
        if (array || nc.kind != TypeKind::Record || !has_virtual_destructor(s, nc.a, nc.d)) {
            bool base = false;
            Why why = Why::None;
            if (!array && nc.kind == TypeKind::Record && wc.kind == TypeKind::Record && is_base_of(s, Entity{nc.a, nc.d}, Entity{wc.a, wc.d}, &base, &why, 0) && base) e->cells->misused = true;
            return fail(e, Why::Call);
        }
    } else if (v.bits != 0) {
        e->cells->misused = true;  // ("delete p + 1")
        return fail(e, Why::Call);
    }
    Value object = v;
    object.bits = 0;
    object.type = 0;
    if (!destroy_object(e, object, whole, depth + 1)) return fail(e, Why::Call);
    if (e->cells->data[head].object != kHeapLive) return fail(e, Why::Call);  // (ended by its own destructor)
    e->cells->data[head].object = kHeapGone;
    for (u32 i = 0; i < e->cells->data[head].bits; ++i) e->cells->data[head + 1 + i] = unknown_value();
    --e->cells->allocated;
    return true;
}

}  // namespace

bool function_is_constexpr(const Sema* s, u32 fn) { return is_constexpr_function(s, fn); }

bool misuses_heap(Sema* s, u32 node, QualType type, Env env) {
    Eval e = {s, env, Why::None, nullptr, 0};
    Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, eval_cells(s));
    e.cells = &own;
    Value out = {};
    const bool made = type != 0 ? local_object(&e, type, node, &out, 0) : eval(&e, node, &out, 0);
    // (What is still there when the constant is had was never deleted: unless an object's ending was not run.)
    // (A variable's own object stays; its temporaries end here, and what they delete is deleted.)
    const bool misused = !own.spoiled && (own.misused || (made && !all_deleted(&e, out) && !own.missed && !own.spoiled));
    temp_end(temp);
    return misused;
}

// Whether `cls` is an aggregate although it declares constructors (C++17 and before).
bool aggregate_declaring_constructors(Sema* s, QualType cls) {
    if (!s->p->before_cxx20) return false;
    const Type c = canonical_type(s, cls);
    Why why = Why::None;
    u32 def = 0;
    u32 env = 0;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why) || !class_is_aggregate(s, cls)) return false;
    for (u32 child = s->p->decls.data[def].first_child; child != 0; child = s->p->decls.data[child].next) {
        const Decl& d = s->p->decls.data[child];
        if (d.name == kNameConstructor && !(d.flags & kDeclFriend)) return true;
    }
    return false;
}

// Whether class type `record` is an aggregate the evaluator fills from a braced list: no
// constructor of its own, nothing virtual, no bases, members that are all named.
bool plain_aggregate(Sema* s, QualType record) {
    const Type c = canonical_type(s, record);
    Why why = Why::None;
    const RecordLayout* layout = c.kind == TypeKind::Record ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || layout->vbase_count != 0 || layout->base_count != 0) return false;
    if (layout->flags & (kLayoutPolymorphic | kLayoutVbptr)) return false;
    if ((layout->flags & kLayoutUserCtor) && !aggregate_declaring_constructors(s, record)) return false;
    for (u32 i = 0; i < layout->field_count; ++i) {
        if (s->p->decls.data[s->field_decls.data[layout->first_field + i]].kind != DeclKind::Field) return false;
    }
    return !class_not_aggregate(s, record);
}

namespace {

// Whether class `record`, which declares no constructor and has no bases, has members in an unnamed struct or union.
static bool holds_unnamed_classes(Sema* s, QualType record) {
    const Type c = canonical_type(s, record);
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    if (layout == nullptr || layout->vbase_count != 0 || layout->base_count != 0 || (layout->flags & (kLayoutPolymorphic | kLayoutVbptr | kLayoutUserCtor))) return false;
    for (u32 i = 0; i < layout->field_count; ++i) {
        if (s->p->decls.data[s->field_decls.data[layout->first_field + i]].kind == DeclKind::Class) return true;
    }
    return false;
}

// Whether the designator at `item`, ".m = value", names a member of unnamed struct or union `type`.
static bool designates_inside(Sema* s, u32 item, QualType type) {
    const PpToken& word = tok_at(s, s->p->nodes.data[item].tok);
    const Type c = canonical_type(s, type);
    u32 field = 0;
    u32 inst = 0;
    Why why = Why::None;
    return word.kind == Tok::Identifier && c.kind == TypeKind::Record && lookup_in_class(s, c.a, c.d, word.ident, &field, &inst, &why, 0) == Found::Yes;
}

// plain_aggregate, or an aggregate with bases (C++17), which come before its members in a list.
// Or one with unnamed structs or unions in it, whose members a list fills as it would a named one's.
static bool filled_aggregate(Sema* s, QualType record) {
    if (plain_aggregate(s, record)) return true;
    if (canonical_type(s, record).kind == TypeKind::Record && holds_unnamed_classes(s, record)) return class_is_aggregate(s, record);
    const Type c = canonical_type(s, record);
    Why why = Why::None;
    const RecordLayout* layout = c.kind == TypeKind::Record ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || layout->base_count == 0 || layout->vbase_count != 0) return false;
    // (One that inherits constructors is made by those.)
    u32 def = 0;
    u32 env = 0;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why) || class_inherits_constructors(s, def)) return false;
    return class_is_aggregate(s, record);
}

// Union `layout`, whose slots begin at `at` of block `object`, is given its member number `member`.
static bool union_given(Eval* e, const RecordLayout& layout, u32 object, u32 at, u32 member) {
    u64 have = 0;
    Value* slots = block_slots(e, object, &have);
    const u64 told = u64{at} + union_slots(e->s, &layout, 0);
    if (slots == nullptr || told >= have) return false;
    slots[told] = make_value(member, 32, true);
    return true;
}

// The members of aggregate `record`, whose slots begin at `at` of block `object`, from the
// initializers from *item on; a member they do not reach takes its default member initializer,
// or stays zero.
bool fill_members(Eval* e, QualType record, u32 object, u32 at, u32* item, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Type c = canonical_type(s, record);
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    if (layout == nullptr || !filled_aggregate(s, record)) return fail(e, Why::Call);
    bool is_union = (layout->flags & kLayoutUnion) != 0;
    if (is_union && *item != 0 && p->nodes.data[*item].kind == NodeKind::Designator && layout->field_count != 0) {
        // ".m = value" of a union: m's value.
        const Node& dn = p->nodes.data[*item];
        const PpToken& word = tok_at(s, dn.tok);
        if (word.kind != Tok::Identifier || dn.last == 0) return fail(e, Why::Call);
        for (u32 i = 0; i < layout->field_count; ++i) {
            u32 field = s->field_decls.data[layout->first_field + i];
            QualType ft = member_type(s, layout, field);
            if (p->decls.data[field].kind != DeclKind::Field) {
                if (!designates_inside(s, *item, ft)) continue;
                return union_given(e, *layout, object, at, i) ? fill_members(e, ft, object, at, item, depth + 1) : fail(e, Why::Call);
            }
            if (p->decls.data[field].name != word.ident) continue;
            if (ft == 0 || is_unresolved(s, ft) || slot_count(s, ft, 0) == 0 || !union_given(e, *layout, object, at, i)) return fail(e, Why::Call);
            u32 value = dn.last;
            if (!fill_slots(e, ft, object, at, &value, false, depth + 1)) return false;
            if (value != 0) return fail(e, Why::Call);
            *item = dn.next;
            return true;
        }
        return fail(e, Why::Call);
    }
    // (Of nothing, "union { char c; char* at = &c; } u = {};": the member with an initializer of its own is made.)
    u32 made = 0;
    for (u32 i = 1; is_union && *item == 0 && i < layout->field_count; ++i) {
        if (holds_default_init(s, layout, s->field_decls.data[layout->first_field + i], 0)) made = i;
    }
    if (made != 0 && !union_given(e, *layout, object, at, made)) return fail(e, Why::Call);
    u32 offset = 0;
    for (u32 i = 0; i < layout->base_count; ++i) {
        const BasePlace b = s->bases.data[layout->first_base + i];
        const QualType base = type_record(s, b.decl, b.inst);
        const u32 slots = slot_count(s, base, 0);
        const RecordLayout* inner = layout_of(s, b.decl, b.inst, &why);
        if (inner == nullptr) return fail(e, Why::Call);
        if (inner->field_count != 0 || inner->base_count != 0) {
            if (slots == 0 || !fill_slots(e, base, object, at + offset, item, false, depth + 1)) return fail(e, Why::Call);
        } else if (*item != 0) {
            // (One that holds nothing, given "{}".)
            if (p->nodes.data[*item].kind != NodeKind::InitList || p->nodes.data[*item].first != 0 || !default_made_constant(s, base, depth + 1)) return fail(e, Why::Call);
            *item = p->nodes.data[*item].next;
        } else if (!default_made_constant(s, base, depth + 1)) {
            return fail(e, Why::Call);
        }
        offset += slots;
    }
    for (u32 i = made; i < layout->field_count; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        QualType ft = member_type(s, layout, field);
        if (ft == 0 || is_unresolved(s, ft)) return fail(e, Why::Call);
        u32 slots = slot_count(s, ft, 0);
        if (slots == 0) return fail(e, Why::Call);
        if (p->decls.data[field].kind == DeclKind::Class) {
            // (An unnamed struct or union: what designates members of it, or as many as a named one would take.)
            const bool others = *item != 0 && p->nodes.data[*item].kind == NodeKind::Designator && !designates_inside(s, *item, ft);
            u32 none = 0;
            const bool named = *item != 0 && p->nodes.data[*item].kind == NodeKind::Designator;
            if (named && !others ? !fill_members(e, ft, object, at + offset, item, depth + 1) : !fill_slots(e, ft, object, at + offset, others ? &none : item, false, depth + 1)) return false;
            if (is_union) break;
            offset += slots;
            continue;
        }
        if (p->decls.data[field].name == 0 && p->decls.data[field].kind == DeclKind::Field) {
            // (An unnamed bit-field takes no value from the list.)
            offset += slots;
            continue;
        }
        u32 designated = 0;
        if (*item != 0 && p->nodes.data[*item].kind == NodeKind::Designator) {
            // ".m = value": the members before m that the list leaves out take their defaults;
            // the value is m's. (Written in the members' order.)
            const Node& dn = p->nodes.data[*item];
            const PpToken& word = tok_at(s, dn.tok);
            if (word.kind != Tok::Identifier || dn.last == 0 || is_union) return fail(e, Why::Call);
            if (word.ident == p->decls.data[field].name) designated = *item;
        }
        if (designated != 0) {
            u32 value = p->nodes.data[designated].last;
            if (!fill_slots(e, ft, object, at + offset, &value, false, depth + 1)) return false;
            if (value != 0) return fail(e, Why::Call);
            *item = p->nodes.data[designated].next;
        } else if (*item != 0 && p->nodes.data[*item].kind != NodeKind::Designator) {
            if (!fill_slots(e, ft, object, at + offset, item, false, depth + 1)) return false;
        } else if (p->decls.data[field].init != 0) {
            // A default member initializer, of a member that holds one value.
            TypeKind kind = canonical_type(s, ft).kind;
            u32 init = p->decls.data[field].init;
            if (kind == TypeKind::Record) {
                // (Or of an object, "std::atomic<bool> b = false;" in "D d{};": made as the
                // member's declaration makes it, and its slots copied.)
                Eval in_class = *e;
                enter_default_member(&in_class, layout->inst, field, e->braces != 0 ? closing_brace(s, e->braces) : 0);
                Value v = {};
                if (!local_object(&in_class, ft, init, &v, depth + 1)) return fail(e, in_class.why == Why::None ? Why::Call : in_class.why);
                Value part = make_value(at + offset, 64, true);
                part.object = object;
                if (!is_record_value(s, v) || (canonical(s, v.type) & ~kQualMask) != (canonical(s, ft) & ~kQualMask) || !move_slots(e, ft, v, part)) return fail(e, Why::Call);
                if (is_union) break;
                offset += slots;
                continue;
            }
            if (kind == TypeKind::Array) {
                // ("int a[3]{f(2)};", or "char s[4] = "ab";".)
                Eval in_class = *e;
                enter_default_member(&in_class, layout->inst, field, e->braces != 0 ? closing_brace(s, e->braces) : 0);
                const bool listed = p->nodes.data[init].kind == NodeKind::InitList;
                u32 given = listed ? p->nodes.data[init].first : init;
                if (!(listed ? fill_slots_of(&in_class, ft, object, at + offset, init, &given, depth + 1) : fill_slots(&in_class, ft, object, at + offset, &given, false, depth + 1)) || given != 0) {
                    return fail(e, in_class.why == Why::None ? Why::Call : in_class.why);
                }
                if (is_union) break;
                offset += slots;
                continue;
            }
            if (kind != TypeKind::Builtin && kind != TypeKind::Enum && kind != TypeKind::Pointer && kind != TypeKind::MemberPointer) return fail(e, Why::Call);
            const Node in = p->nodes.data[init];
            const bool direct = direct_initialized(s, init);
            if (in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) {
                if (in.first != in.last) return fail(e, Why::Call);
                init = in.first;
            }
            Value v = int_value(0);
            Eval in_class = *e;
            enter_default_member(&in_class, layout->inst, field, e->braces != 0 ? closing_brace(s, e->braces) : 0);
            if (init != 0 && !eval(&in_class, init, &v, depth + 1)) return fail(e, in_class.why == Why::None ? Why::Call : in_class.why);
            Value converted = {};
            bool ok = scalar_value(&in_class, v, init, ft, direct, &converted, depth + 1);
            if (!ok && kind == TypeKind::Pointer && v.object != 0 && !is_record_value(s, v) && !loses_class(s, ft, v)) {
                converted = v;  // (an address the evaluator holds)
                ok = true;
            }
            u64 have = 0;
            Value* cells = block_slots(e, object, &have);
            if (!ok || cells == nullptr || at + offset >= have) return fail(e, Why::Call);
            cells[at + offset] = converted;
        } else {
            // A member the list leaves out, with no default initializer: a class (or an array of
            // them) is made as from "{}", by its default constructor if it has constructors.
            QualType element = ft;
            while (canonical_type(s, element).kind == TypeKind::Array) element = canonical_type(s, element).a;
            u32 none = 0;
            if (canonical_type(s, element).kind == TypeKind::Record && !fill_slots(e, ft, object, at + offset, &none, false, depth + 1)) return false;
        }
        if (slots == 1) {
            bool is_bit_field = false;
            const u32 width = field_bit_width(s, field, layout->inst, &is_bit_field);
            u64 have = 0;
            Value* held = is_bit_field ? block_slots(e, object, &have) : nullptr;
            if (held != nullptr && at + offset < have) held[at + offset] = bit_field_value(s, held[at + offset], ft, width);
        }
        if (is_union) break;  // (one member of a union is given a value)
        offset += slots;
    }
    return true;
}

// An object of type `type` at slot `at` of block `object`, from the initializers of a braced
// list from *item on, which it moves past what it takes. `own_list`: they are the whole list
// for this object. Otherwise one that is itself a list is this object's, and an array or an
// aggregate given something else takes as many as it needs (the braces left out).
bool fill_slots(Eval* e, QualType type, u32 object, u32 at, u32* item, bool own_list, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (depth > 64) return fail(e, Why::Call);
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Record && !own_list) {
        Why why = Why::None;
        const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
        if (layout == nullptr) return fail(e, Why::Call);
        if ((layout->flags & kLayoutUserCtor) && !aggregate_declaring_constructors(s, type)) {
            // A member (or element) of a class with constructors: made by one, from its
            // initializer, or by its default constructor where the list leaves it out ("{7}" of
            // "struct { int A; FReg R; }"), which must be constexpr.
            u32 node = *item;
            if (node != 0) *item = p->nodes.data[node].next;
            Value v = {};
            if (!local_object(e, type, node, &v, depth + 1)) return false;
            Value part = make_value(at, 64, true);
            part.object = object;
            if (!is_record_value(s, v) || slot_count(s, type, 0) == 0 || !move_slots(e, type, v, part)) return fail(e, Why::Call);
            return true;
        }
    }
    if (c.kind == TypeKind::Array || c.kind == TypeKind::Record || c.kind == TypeKind::Vector) {
        if (c.kind == TypeKind::Record && !own_list && *item != 0 && p->nodes.data[*item].kind == NodeKind::InitList) {
            // ("{q}" of an object of the class itself: a copy of it, not its first member made of it, [dcl.init.list]/3.)
            u32 only = p->nodes.data[*item].first;
            if (only != 0 && p->nodes.data[only].next == 0 && p->nodes.data[only].kind != NodeKind::InitList && p->nodes.data[only].kind != NodeKind::Designator) {
                QualType given = expression_type(e, only, depth + 1);
                if (given != 0 && !is_unresolved(s, given)) {
                    const Type& g = canonical_type(s, given);
                    if (g.kind == TypeKind::LValueRef || g.kind == TypeKind::RValueRef) given = g.a;
                }
                if (given != 0 && !is_unresolved(s, given) && (canonical(s, given) & ~kQualMask) == (canonical(s, type) & ~kQualMask)) {
                    const u32 next = p->nodes.data[*item].next;
                    if (!fill_slots(e, type, object, at, &only, false, depth + 1)) return false;
                    *item = next;
                    return true;
                }
            }
        }
        if (!own_list && *item != 0 && p->nodes.data[*item].kind == NodeKind::InitList) {
            // Its own braces.
            const u32 list = *item;
            u32 inner = p->nodes.data[list].first;
            *item = p->nodes.data[list].next;
            if (!fill_slots_of(e, type, object, at, list, &inner, depth + 1)) return false;
            return inner == 0 || fail(e, Why::Call);  // (more initializers than it holds)
        }
        // (Not a number, which is the first of what it holds, evaluated for that.)
        const QualType given_type = c.kind == TypeKind::Record && !own_list && *item != 0 && e->frame != nullptr ? expression_type(e, *item, depth + 1) : 0;
        const TypeKind given_kind = given_type != 0 && !is_unresolved(s, given_type) ? canonical_type(s, given_type).kind : TypeKind::None;
        if (c.kind != TypeKind::Array && !own_list && *item != 0 && given_kind != TypeKind::Builtin && given_kind != TypeKind::Enum) {
            // An object of the class (or the vector type) itself: its slots, copied.
            Value v = {};
            Eval probe = *e;
            Attempt attempt = {};
            attempt_begin(e, &attempt);
            const bool known = eval(&probe, *item, &v, depth + 1);
            attempt_end(e, &attempt);
            if (known && is_record_value(s, v) && (canonical(s, v.type) & ~kQualMask) == (canonical(s, type) & ~kQualMask)) {
                Value part = make_value(at, 64, true);
                part.object = object;
                if (is_record_value(s, v) && has_own_life(s, type) && !object_from(e, *item, v, &v, depth + 1)) return false;
                if (!move_slots(e, type, v, part)) return fail(e, Why::Call);
                *item = p->nodes.data[*item].next;
                return true;
            }
            attempt_again(e, attempt);
        }
        if (c.kind == TypeKind::Record) return fill_members(e, type, object, at, item, depth);
        // An array or a vector: its elements in order, as far as the initializers go.
        if (c.flags & kTypeIncomplete) return fail(e, Why::Call);
        u32 each = slot_count(s, c.a, 0);
        u32 count = c.kind == TypeKind::Vector ? vector_lanes(s, c) : c.b;
        if (each == 0 || count == 0) return fail(e, Why::Call);
        u32 text = *item;
        for (u32 steps = 0; steps < 8 && text != 0 && p->nodes.data[text].kind == NodeKind::Paren; ++steps) text = p->nodes.data[text].first;
        // (Not one of a user-defined literal, "u8"Win64"_PrivateU8SV" for an element of a class.)
        if (c.kind == TypeKind::Array && text != 0 && p->nodes.data[text].kind == NodeKind::String && !is_unresolved(s, c.a) && canonical_type(s, c.a).kind == TypeKind::Builtin) {
            // An array of characters from a string literal, "{1, "Hi"}" or "{1, ("Hi")}": its
            // characters, the terminating zero among them, and zeros after them
            // ([dcl.init.string]); not one element from the literal's address.
            Value literal = {};
            if (!eval(e, text, &literal, depth + 1)) return false;
            u64 have_from = 0;
            u64 have_to = 0;
            const Value* from = block_slots(e, literal.object, &have_from);
            if (from == nullptr || literal.bits > have_from || each != 1) return fail(e, Why::Call);
            u64 length = have_from - literal.bits;
            // (A zero that does not fit is left out, "char Tag[3] = "abc"" of C; any other
            // character is too many.)
            if (length > count + 1 || (length == count + 1 && from[literal.bits + count].bits != 0)) return fail(e, Why::Call);
            Value* to = block_slots(e, object, &have_to);
            if (to == nullptr || at + count > have_to) return fail(e, Why::Call);
            for (u64 i = 0; i < length && i < count; ++i) {
                bool ok = false;
                Value converted = convert_to(s, from[literal.bits + i], c.a, &ok);
                if (!ok) return fail(e, Why::Call);
                to[at + i] = converted;
            }
            *item = p->nodes.data[*item].next;
            return true;
        }
        // (Elements of class type it leaves out are made too, as from "{}".)
        bool made_each = canonical_type(s, c.a).kind == TypeKind::Record || canonical_type(s, c.a).kind == TypeKind::Array;
        for (u32 i = 0; i < count && (*item != 0 || made_each); ++i) {
            if (*item != 0 && p->nodes.data[*item].kind == NodeKind::Pack && each == 1 && !made_each) {
                // ("{ (TCHAR)Name[Indices]... }" of Unreal's GetGeneratedTypeName: one element for
                // each of the packs' elements.)
                u64 index = i;
                if (!fill_array_pack(e, p->nodes.data[*item], c.a, count, object, at, &index, depth + 1)) return false;
                *item = p->nodes.data[*item].next;
                i = static_cast<u32>(index) - 1;  // (the loop steps past the last)
                continue;
            }
            if (*item != 0 && p->nodes.data[*item].kind == NodeKind::Pack) {
                // ("{P(sizeof(T))...}" of objects, or of arrays: one for each of the packs' elements.)
                const Node& pack = p->nodes.data[*item];
                Opened o = {};
                if (!open_packs(e, pack.first, pack.tok, &o) || o.count > count - i) return fail(e, Why::Call);
                for (u32 k = 0; k < o.count; ++k) {
                    u32 pattern = pack.first;
                    if (!pack_step_begin(e, o, k)) return fail(e, Why::Call);
                    const bool filled = fill_slots(e, c.a, object, at + (i + k) * each, &pattern, false, depth + 1);
                    pack_step_end(e, o);
                    if (!filled || pattern != 0) return fail(e, Why::Call);
                }
                *item = pack.next;
                i += o.count - 1;  // (the loop steps past the last; of no elements, back to this one)
                continue;
            }
            if (!fill_slots(e, c.a, object, at + i * each, item, false, depth + 1)) return false;
        }
        return true;
    }
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) {
        Value bound = {};
        u64 have = 0;
        if (*item == 0 || !(bind_member(e, *item, type, &bound, depth + 1) || bind_temporary(e, *item, type, &bound, depth + 1))) return fail(e, Why::Call);
        Value* slots = block_slots(e, object, &have);
        if (slots == nullptr || at >= have) return fail(e, Why::Call);
        slots[at] = bound;
        *item = p->nodes.data[*item].next;
        return true;
    }
    if (c.kind != TypeKind::Builtin && c.kind != TypeKind::Enum && c.kind != TypeKind::Pointer && c.kind != TypeKind::MemberPointer) return fail(e, Why::Call);
    if (*item == 0) return true;
    // One value: an initializer, or one in braces of its own.
    u32 node = *item;
    *item = p->nodes.data[node].next;
    const Node in = p->nodes.data[node];
    Value v = int_value(0);
    if (in.kind == NodeKind::InitList) {
        if (in.first != in.last) return fail(e, Why::Call);
        node = in.first;
    }
    if (node != 0 && !eval(e, node, &v, depth + 1)) return false;
    Value converted = {};
    bool ok = scalar_value(e, v, node, type, false, &converted, depth + 1);
    if (!ok && c.kind == TypeKind::Pointer && v.object != 0 && !is_record_value(s, v) && !loses_class(s, type, v)) {
        converted = v;  // (an address the evaluator holds)
        ok = true;
    }
    u64 have = 0;
    Value* cells = block_slots(e, object, &have);
    if (!ok || cells == nullptr || at >= have) return fail(e, Why::Call);
    cells[at] = converted;
    return true;
}

// An aggregate of class type `record` from the braced list `list` (0 where that is not known), whose first initializer is `first`.
bool aggregate_object(Eval* e, QualType record, u32 list, u32 first, Value* out, u32 depth) {
    Sema* s = e->s;
    if (first != 0 && s->p->nodes.data[first].next == 0 && s->p->nodes.data[first].kind != NodeKind::InitList) {
        // (Of one object of the class itself, "A b{a};": a copy of it, not its first member made
        // of it.)
        bool invalid = false;
        QualType given = unevaluated_type(s, first, e->env, &invalid);
        if (given != 0 && !invalid && !is_unresolved(s, given) && (canonical(s, given) & ~kQualMask) == (canonical(s, record) & ~kQualMask)) {
            Value whole = {};
            if (!eval(e, first, &whole, depth + 1)) return false;
            return (is_record_value(s, whole) && object_from(e, first, whole, out, depth)) || fail(e, Why::Call);
        }
    }
    u32 length = slot_count(s, record, 0);
    if (length == 0 || !new_block(e, record, length, out)) return fail(e, Why::Call);
    u32 item = first;
    if (!fill_slots_of(e, record, out->object, static_cast<u32>(out->bits), list, &item, depth + 1)) return false;
    return item == 0 || fail(e, Why::Call);
}

// Where argument `node`, of value `v`, is, for a parameter that is a reference to it: a frame's entry
// for the place (place_entry), or nothing for one that is no plain lvalue, or not of a number or a pointer.
// (An object of a class with a copy constructor of its own: see kWidthNamedObject.)
static Value argument_place(Eval* e, u32 node, const Value& v, u32 depth) {
    Value entry = {};
    if (const u8 category = object_category(e, node, v); category != kPrvalue) {
        entry.width = kWidthNamedObject;
        entry.bits = category;
        return entry;
    }
    if (v.width <= kWidthPlace || is_record_value(e->s, v) || is_closure_value(e->s, v)) return entry;
    while (node != 0 && e->s->p->nodes.data[node].kind == NodeKind::Paren) node = e->s->p->nodes.data[node].first;
    if (node == 0 || !plain_place(e->s->p, node, 0)) return entry;
    const NodeKind kind = e->s->p->nodes.data[node].kind;
    if (kind != NodeKind::Name && kind != NodeKind::Member && kind != NodeKind::Subscript && kind != NodeKind::Unary && kind != NodeKind::NamedCast && kind != NodeKind::CStyleCast) return entry;
    Eval quiet = *e;
    const Value* place = place_of(&quiet, node, depth + 1);
    if (place == nullptr || place->width != v.width || place->bits != v.bits || place->object != v.object || !place_entry(e, place, &entry)) return Value{};
    return entry;
}

// The same for a parameter of type `param`: nothing where that does not bind to the argument itself.
static Value parameter_place(Eval* e, QualType param, u32 node, const Value& v, u32 depth) {
    Sema* s = e->s;
    if (node == 0 || is_unresolved(s, param)) return Value{};
    const TypeKind kind = canonical_type(s, param).kind;
    if (kind == TypeKind::Record || kind == TypeKind::Closure) {
        const Value entry = is_record_value(s, v) || is_closure_value(s, v) ? argument_place(e, node, v, depth) : Value{};
        return entry.width == kWidthNamedObject ? entry : Value{};
    }
    if (kind != TypeKind::LValueRef && kind != TypeKind::RValueRef) return Value{};
    const Value entry = argument_place(e, node, v, depth);
    return entry.width == kWidthPlace && binds_directly(s, param, scalar_lvalue_type(e, node)) ? entry : Value{};
}

// Whether evaluating `node` may change a variable: something in it is written, or a function is called.
static bool may_write(const Parser* p, u32 node, u32 depth) {
    if (depth > 32) return true;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Name: case NodeKind::Number: case NodeKind::Char: case NodeKind::String: case NodeKind::Bool: case NodeKind::Nullptr: case NodeKind::This:
        case NodeKind::Sizeof: case NodeKind::SizeofPack: case NodeKind::Alignof: case NodeKind::Noexcept: case NodeKind::TypeTrait: return false;
        case NodeKind::Paren: case NodeKind::Member: case NodeKind::Subscript: case NodeKind::Conditional: case NodeKind::Comma: case NodeKind::InitList: case NodeKind::Pack: break;
        case NodeKind::NamedCast: case NodeKind::CStyleCast: return may_write(p, n.last, depth + 1);
        case NodeKind::Unary:
            if (static_cast<Tok>(n.op) == Tok::PlusPlus || static_cast<Tok>(n.op) == Tok::MinusMinus) return true;
            break;
        case NodeKind::Binary:
            if (static_cast<Tok>(n.op) == Tok::LessLess || static_cast<Tok>(n.op) == Tok::GreaterGreater) return true;  // (into a stream)
            break;
        default: return true;
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (may_write(p, child, depth + 1)) return true;
    }
    return false;
}

// Whether argument `node` is braces with items that write, and those can be left until the function is chosen: what comes after it
// reads nothing that they may change.
static bool read_last(const Parser* p, u32 node) {
    if (p->nodes.data[node].kind != NodeKind::InitList || !may_write(p, node, 0)) return false;
    for (u32 later = p->nodes.data[node].next; later != 0; later = p->nodes.data[later].next) {
        const NodeKind kind = p->nodes.data[later].kind;
        if (kind == NodeKind::InitList ? !may_write(p, later, 0) : kind != NodeKind::Number && kind != NodeKind::Char && kind != NodeKind::Bool && kind != NodeKind::Nullptr) return false;
    }
    return true;
}

// Whether an argument after `node` may change what that one names.
static bool written_after(const Parser* p, u32 node) {
    for (u32 later = p->nodes.data[node].next; later != 0; later = p->nodes.data[later].next) {
        if (may_write(p, later, 0)) return true;
    }
    return false;
}

// What argument `node`, just evaluated to `v`, names, before the arguments after it change that: *place
// is where a number or a pointer is, of type *type, or a copy of an object (see kWidthNamedObject).
static void name_argument(Eval* e, u32 node, const Value& v, Value* place, QualType* type, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (is_record_value(s, v)) {
        Value copy = {};
        const u8 category = object_category(e, node, v);
        if (category == kPrvalue && has_own_life(s, v.type)) return;  // (a temporary: nothing else names it)
        if (slot_count(s, v.type, 0) == 0 || !copy_object(e, v, &copy, true)) return;
        if (Living* entry = living_at(e->cells, copy, 0)) entry->state = kLivingGone;  // (no object: what it holds now)
        place->width = kWidthNamedObject;
        place->bits = category;
        place->object = copy.object;
        return;
    }
    if (is_closure_value(s, v)) {
        // (One that changes what it holds.)
        const u8 category = object_category(e, node, v);
        Value copy = v;
        if (category == kPrvalue || !copy_closure(e, &copy, category)) return;
        place->width = kWidthNamedObject;
        place->bits = category;
        place->object = copy.object;
        return;
    }
    if (v.width <= kWidthPlace) return;
    while (p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    *type = scalar_lvalue_type(e, node);
    if (*type == 0) return;
    // ("++x" and "x += 2" are x.)
    u32 named = node;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Assign || (n.kind == NodeKind::Unary && (static_cast<Tok>(n.op) == Tok::PlusPlus || static_cast<Tok>(n.op) == Tok::MinusMinus))) named = n.first;
    if (may_write(p, named, 0)) {
        place->width = kWidthUnknownPlace;
        return;
    }
    Eval quiet = *e;
    const Value* at = place_of(&quiet, named, depth + 1);
    if (at != nullptr && at->width == v.width && at->bits == v.bits && at->object == v.object) place_entry(e, at, place);
}

// eval of argument `node`. *place and *type are what name_argument gives where an argument after it may
// change what it names, and where naming it twice would write twice, "*p++"; else *place is nothing.
static bool eval_argument(Eval* e, u32 node, Value* out, Value* place, QualType* type, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    *place = {};
    u32 inside = node;
    while (p->nodes.data[inside].kind == NodeKind::Paren) inside = p->nodes.data[inside].first;
    const Node& n = p->nodes.data[inside];
    const bool star = n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Star && e->cells != nullptr && may_write(p, n.first, 0);
    const bool element = n.kind == NodeKind::Subscript && e->cells != nullptr && n.first != 0 && p->nodes.data[n.first].kind == NodeKind::Name && may_write(p, inside, 0);
    const bool of_class = (star || element) && class_operand(e, n.first);
    if (star ? of_class : element && !of_class) {
        *type = scalar_lvalue_type(e, inside);
        if (*type != 0) {
            const Value* at = place_of(e, inside, depth + 1);
            if (at == nullptr) return false;
            *out = *at;
            if (out->width > kWidthPlace) place_entry(e, at, place);
            return true;
        }
    }
    if (star && !of_class) {
        *type = scalar_lvalue_type(e, inside);
        if (*type != 0) {
            Value pointer = {};
            if (!eval(e, n.first, &pointer, depth + 1)) return false;
            u64 length = 0;
            Value* slots = !is_record_value(s, pointer) ? block_slots(e, pointer.object, &length) : nullptr;
            if (e->cells->for_image && !is_record_value(s, pointer) && opaque_variable_block(s, pointer.object)) {
                // (A number in a variable whose contents are not known: its stand-in.)
                const Value* at = make_stand_in(e, pointer, *type, nullptr);
                if (at == nullptr) return fail(e, Why::Constant);
                *out = *at;
                place_entry(e, at, place);
                return true;
            }
            if (slots == nullptr) return fail(e, Why::Constant);
            if (pointer.bits >= length) return fail(e, Why::Call);
            *out = slots[pointer.bits];
            if (out->width > kWidthPlace) place_entry(e, &slots[pointer.bits], place);
            return true;
        }
    }
    if (n.kind == NodeKind::Conditional && e->cells != nullptr && e->cells->for_image && n.first != 0 && scalar_lvalue_type(e, inside) != 0) {
        // ("c ? a : f(b)" of two lvalues: the one it takes.)
        const u32 yes = p->nodes.data[n.first].next;
        Value cond = {};
        bool taken = false;
        if (!eval(e, n.first, &cond, depth + 1) || !condition_value(e, cond, n.first, &taken, depth)) return false;
        return eval_argument(e, taken ? yes : n.last, out, place, type, depth + 1);
    }
    if (n.kind == NodeKind::Call && e->cells != nullptr) {
        // ("v.at(i)" of a function that returns a reference to a number: what its return statement names.)
        *type = scalar_lvalue_type(e, inside);
        if (*type != 0) {
            Value* at = kPlaceIfKnown;
            Value** outer = e->returned_place;
            e->returned_place = &at;
            e->call_node = inside;
            const bool ran = eval_call(e, n, out, depth);
            e->returned_place = outer;
            if (!ran) return false;
            if (at == kPlaceIfKnown) at = nullptr;
            // (Or it was in the frame of that call, a number given to a reference parameter, "min(a.size(), 3)": which nothing after can change.)
            // (Then it is not there any more.)
            Value held = {};
            if (at != nullptr && !place_entry(e, at, &held) && out->width == kWidthUnknown) return fail(e, Why::Constant);
            const bool unknown = held.width != 0 && at->width == kWidthUnknown;
            if (at != nullptr && (out->width > kWidthPlace || unknown)) *place = held;
            if (unknown) *out = *at;
            if (at != nullptr && (out->width > kWidthPlace || unknown)) return true;
            if (written_after(p, node)) place->width = kWidthUnknownPlace;
            return true;
        }
    }
    const Why why = e->why;
    const u8 never = e->never;
    if (!eval_referent(e, node, out, depth + 1)) {
        // (A variable's object, which a reference may be bound to though nothing is known of what is in it.)
        // (Or its number or pointer.)
        if (const QualType lvalue = e->cells != nullptr && e->cells->for_image ? scalar_lvalue_type(e, inside) : 0; lvalue != 0) {
            Eval probe = *e;
            probe.why = Why::None;
            const Value* at = place_of(&probe, inside, depth + 1);
            if (at == nullptr || !place_entry(e, at, place)) return false;
            *type = lvalue;
            *out = *at;
            e->why = why;
            e->never = never;
            return true;
        }
        Eval quiet = *e;
        if (e->cells == nullptr || !e->cells->for_image || e->frame != nullptr || !variable_address(&quiet, node, out)) return false;
        const QualType named = canonical(s, canonical_type(s, out->type).a) & ~kQualMask;
        if (canonical_type(s, named).kind != TypeKind::Record) return false;
        out->type = named;
        e->why = why;
        e->never = never;
        return true;
    }
    if (e->cells != nullptr && written_after(p, node)) name_argument(e, node, *out, place, type, depth);
    return true;
}

// For a parameter of type `param`, what eval_argument gave as the place of its argument, of type `type`:
// nothing where it does not bind to that. False where it does, and what that is is not known.
static bool place_for(Sema* s, QualType param, QualType type, Value* place) {
    if (place->width == kWidthNamedObject) {
        const TypeKind kind = is_unresolved(s, param) ? TypeKind::None : canonical_type(s, param).kind;
        if (kind != TypeKind::Record && kind != TypeKind::Closure) *place = {};
        return true;
    }
    if (place->width == 0 || binds_directly(s, param, type)) return place->width != kWidthUnknownPlace;
    *place = {};
    return true;
}

// `v`, an argument given to a parameter that takes it by value, as it was when it was evaluated.
static void as_evaluated(const Sema* s, const Value& place, Value* v) {
    if (place.width != kWidthNamedObject || place.object == 0) return;
    v->object = place.object;
    if (is_record_value(s, *v)) v->bits = 0;
}

static bool run_operator(Eval* e, u32 fn, u32 fn_inst, QualType fn_type, Value* args, u32 argc, const Value& this_value, Value* out, u32 depth);

// run_operator of an operator's function, whose operands `args` (at most two) are at `nodes`. What it writes
// to a number or a pointer it takes by reference is written where that is. `named` and `named_types`, unless
// null: what name_argument gave for an operand (nothing for one it was not asked of).
static bool run_operator_at(Eval* e, u32 fn, u32 fn_inst, QualType fn_type, Value* args, const u32* nodes, u32 argc, Value this_value, Value* out, u32 depth, const Value* named, const QualType* named_types) {
    Sema* s = e->s;
    const Type ft = canonical_type(s, fn_type);
    Value places[2] = {};
    Value given[2] = {};
    bool any_place = false;
    Value** wanted = e->returned_place;  // (of this call: not of those its operands make)
    e->returned_place = nullptr;
    for (u32 i = 0; i < argc && i < 2 && i < ft.c; ++i) {
        const QualType param = s->type_lists.data[ft.b + i];
        if (named != nullptr && named[i].width != 0) {
            places[i] = named[i];
            if (!place_for(s, param, named_types[i], &places[i])) return fail(e, Why::Call);
        } else {
            places[i] = parameter_place(e, param, nodes[i], args[i], depth);
        }
        given[i] = args[i];
        any_place = any_place || places[i].width != 0;
    }
    e->arg_places = any_place ? places : nullptr;
    e->returned_place = wanted;
    const bool ran = run_operator(e, fn, fn_inst, fn_type, args, argc, this_value, out, depth);
    e->arg_places = nullptr;
    if (!ran) return false;
    for (u32 i = 0; i < argc && i < 2 && i < ft.c; ++i) {
        // (Written, and where it is is not known.)
        if (!writes_through(s, s->type_lists.data[ft.b + i]) || is_record_value(s, given[i])) continue;
        if (args[i].bits != given[i].bits || args[i].width != given[i].width || args[i].object != given[i].object) return fail(e, Why::Call);
    }
    return true;
}

// The arguments a pack expansion "pattern..." stands for, "V[I]..." with I a pack bound for
// this reading: each element's value, appended to args (and its type to typed, unless that is
// null) from *argc on.
// `places` and `place_types`, unless null: for each that names a number or a pointer, where it is
// (place_entry) and its type.
static bool expanded_args(Eval* e, u32 node, Value* args, Expr* typed, u32* argc, u32 cap, u32 depth, Value* places, QualType* place_types) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node c = p->nodes.data[node];
    Opened o = {};
    if (!open_packs(e, c.first, c.tok, &o)) return false;
    for (u32 i = 0; i < o.count; ++i) {
        if (*argc >= cap || !pack_step_begin(e, o, i)) return false;
        bool ok = eval(e, c.first, &args[*argc], depth + 1);
        if (ok && places != nullptr) places[*argc] = argument_place(e, c.first, args[*argc], depth);
        if (ok && places != nullptr && places[*argc].width == kWidthPlace) place_types[*argc] = scalar_lvalue_type(e, c.first);
        if (ok && typed != nullptr) typed[*argc] = object_expr(e, c.first, args[*argc]);
        pack_step_end(e, o);
        if (!ok) return false;
        if (typed != nullptr) {
            if (typed[*argc].type == 0) return false;
        }
        ++*argc;
    }
    return true;
}

// local_object with room for the arguments of its constructor (kMaxCallArgs each).
// Whether `node` is a call of "__builtin_FILE()" or "__builtin_FUNCTION()", whose value is a string.
static bool place_string_call(const Sema* s, u32 node) {
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (n.kind != NodeKind::Call || n.first == 0 || p->nodes.data[n.first].next != 0) return false;
    const Node& callee = p->nodes.data[n.first];
    if (callee.kind != NodeKind::Name || callee.ref != 0) return false;
    const PpToken& word = tok_at(s, callee.tok);
    Str text = word.kind == Tok::Identifier ? ident_text(s, word.ident) : Str{};
    return str_eq(text, str_lit("__builtin_FILE")) || str_eq(text, str_lit("__builtin_FUNCTION"));
}

static bool local_object_in(Eval* e, QualType type, u32 init, u32 site, Value* out, u32 depth, Value* args, Expr* typed);

// How argument `arg` of a constructor, of value `v`, is typed for choosing the constructor: as
// its value says, else as the expression is.
static Expr constructor_arg(Eval* e, u32 arg, const Value& v, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Expr x = object_expr(e, arg, v);
    if (x.category != value_expr(s, v).category) return x;
    if (!is_record_value(s, v)) {
        // (A variable that is a number or a pointer, which "int&" takes, "Counter c(total);".)
        bool invalid = false;
        const Expr told = unevaluated_expr(s, arg, e->env, &invalid);
        const TypeKind kind = !invalid && told.type != 0 && !is_unresolved(s, told.type) ? canonical_type(s, told.type).kind : TypeKind::None;
        if (told.category != kPrvalue && (kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Pointer)) return told;
        // ("(const Base*)&data": a pointer to a class keeps the type it was made with, but is chosen for as the expression says.)
        if (kind == TypeKind::Pointer && v.object != 0 && !is_unresolved(s, canonical_type(s, told.type).a) && canonical_type(s, canonical_type(s, told.type).a).kind == TypeKind::Record) return told;
    }
    if (v.object == 0 && v.bits == 0 && v.width != 0) {
        // (The literal 0, which a pointer takes too.)
        u32 literal = arg;
        while (p->nodes.data[literal].kind == NodeKind::Paren && p->nodes.data[literal].first != 0) literal = p->nodes.data[literal].first;
        x.is_null = !is_floating(s, v) && (p->nodes.data[literal].kind == NodeKind::Number || zero_constant(s, p->nodes.data[literal]));
    }
    if (x.type == 0 && p->nodes.data[arg].kind == NodeKind::String && v.object != 0) {
        // (A string literal, held as a pointer to its first character: chosen for as the
        // array it is, an lvalue, which "View(const C* s, int len)" given "// " takes as that
        // pointer and "FAsciiSet(const CharType (&Chars)[N])" takes whole.)
        x.type = string_literal_type(s, arg);
        x.category = kLvalue;
        x.is_string = true;  // ("char*" takes it too)
        if (x.type == 0) {
            x.type = type_pointer(s, type_builtin(s, Builtin::Char) | kQualConst);
            x.category = kPrvalue;
        }
    } else if (x.type == 0 && v.object != 0 && place_string_call(s, arg)) {
        // ("__builtin_FILE()": a pointer to its first character.)
        x.type = type_pointer(s, type_builtin(s, Builtin::Char) | kQualConst);
        x.category = kPrvalue;
    } else if (x.type == 0 && v.object != 0 && v.type != 0 && !is_unresolved(s, v.type) &&
               (canonical_type(s, v.type).kind == TypeKind::Pointer || canonical_type(s, v.type).kind == TypeKind::Array)) {
        // (A pointer of the type it was made with, "+Nums"; or an array a call returned a
        // reference to, "Forward<R>(Other)": an lvalue.)
        x.type = v.type;
        x.category = canonical_type(s, v.type).kind == TypeKind::Array ? kLvalue : kPrvalue;
    } else if (x.type == 0) {
        x.type = expression_type(e, arg, depth + 1);
        x.category = kLvalue;
        // (Of a reference, what it refers to: a parameter "const C (&In)[N]" is an array.)
        const Type held = x.type != 0 && !is_unresolved(s, x.type) ? canonical_type(s, x.type) : Type{};
        if (held.kind == TypeKind::LValueRef || held.kind == TypeKind::RValueRef) x.type = held.a;
    } else if (x.type != 0 && !is_unresolved(s, x.type) && p->nodes.data[arg].kind == NodeKind::Name) {
        // (A name of a reference, "_Al" of "const _Alloc& _Al", is an lvalue of the type it refers
        // to, const as that is: its value holds the object but neither, and a constructor that
        // takes it by "const T&" is a tie with one that takes "T&&", not a worse match.)
        QualType named = expression_type(e, arg, depth + 1);
        const Type nc = named != 0 && !is_unresolved(s, named) ? canonical_type(s, named) : Type{};
        if ((nc.kind == TypeKind::LValueRef || nc.kind == TypeKind::RValueRef) && !is_unresolved(s, nc.a) &&
            (canonical(s, nc.a) & ~kQualMask) == (canonical(s, x.type) & ~kQualMask)) {
            x.type = canonical(s, nc.a);
            x.category = kLvalue;
        }
    }
    return x;
}

// "TStringView(Ptr)", a class template named without arguments: the class the arguments deduce,
// as the expression is typed. 0 if none.
static QualType deduced_construct(Eval* e, u32 node) {
    bool invalid = false;
    QualType deduced = unevaluated_type(e->s, node, e->env, &invalid);
    if (deduced == 0 || invalid || is_unresolved(e->s, deduced) || canonical_type(e->s, deduced).kind != TypeKind::Record) return 0;
    return deduced;
}

// A local variable of class type `type` from its initializer: nothing, "(args)", "{args}" or
// an expression. (The arguments are kept on the scratch arena: as many as a call takes, and
// "TStaticArray<T, N>(V[I]...)" can be many, which would not fit the stack of every call.)
bool local_object(Eval* e, QualType type, u32 init, Value* out, u32 depth) {
    Sema* s = e->s;
    Temp temp = temp_begin(&s->scratch);
    Value* args = push_array<Value>(&s->scratch, kMaxCallArgs);
    Expr* typed = push_array<Expr>(&s->scratch, kMaxCallArgs);
    const u32 site = init != 0 && site_is_initializer(s, init) ? kSiteStart | init : e->named_at;
    e->named_at = 0;
    bool ok = local_object_in(e, type, init, site, out, depth, args, typed);
    temp_end(temp);
    return ok;
}

static bool list_array(Eval* e, u32 node, Value* out, u32 depth);
static bool list_object(Eval* e, QualType param, Value array, Value* out);

// Braces of braces, the array of lists they make for a list of lists: each made as a list of
// its own, and copied into one block.
static bool lists_array(Eval* e, QualType element, u32 node, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 items = 0;
    for (u32 item = p->nodes.data[node].first; item != 0; item = p->nodes.data[item].next) {
        if (p->nodes.data[item].kind != NodeKind::InitList) return fail(e, Why::Call);
        ++items;
    }
    const u32 length = items * 2;
    Cells* cells = e->cells;
    if (cells == nullptr || depth > 128 || slot_count(s, element, 0) != 2 || u64{cells->count} + length + 1 > cells->cap) return fail(e, Why::Call);
    const u32 base = cells->count;
    cells->data[base] = make_value(length, 64, true);
    cells->count += length + 1;
    u32 at = base + 1;
    for (u32 item = p->nodes.data[node].first; item != 0; item = p->nodes.data[item].next, at += 2) {
        Value one = {};
        if (!local_object(e, element, item, &one, depth + 1)) return false;
        u64 have = 0;
        const Value* slots = block_slots(e, one.object, &have);
        if (slots == nullptr || one.bits + 2 > have) return fail(e, Why::Call);
        cells->data[at] = slots[one.bits];
        cells->data[at + 1] = slots[one.bits + 1];
    }
    *out = make_value(0, 64, true);
    out->object = base + 1;
    return true;
}

static bool opaque_array_offset(Eval* e, u32 node, Value* out);

// The std::initializer_list of class `list` that the initializers from `first` on make: an array of them, each as an element is
// made from it, then the pointer to its first and the pointer past its last, or how many there are.
static bool list_of_items(Eval* e, QualType list, u32 first, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const QualType element = list_element(s, list);
    u32 count = 0;
    bool plain = true;
    for (u32 item = first; item != 0; item = p->nodes.data[item].next, ++count) plain = plain && p->nodes.data[item].kind != NodeKind::Pack;
    const Type lc = canonical_type(s, list);
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, lc.a, lc.d, &why);
    if (!plain || element == 0 || e->cells == nullptr || layout == nullptr || layout->field_count != 2 || layout->base_count != 0) return fail(e, Why::Call);
    const u32 field = layout->first_field;
    const QualType types[2] = {member_type(s, layout, s->field_decls.data[field]), member_type(s, layout, s->field_decls.data[field + 1])};
    const u32 stride = slot_count(s, element, 0);
    Value array = {};
    if (stride == 0) return fail(e, Why::Call);
    if (count != 0 && (!aggregate_object(e, type_array(s, element, count, false), 0, first, &array, depth + 1) || array.object == 0)) return fail(e, Why::Call);
    if (types[1] == 0 || is_unresolved(s, types[1]) || !new_block(e, canonical(s, list) & ~kQualMask, 2, out)) return fail(e, Why::Call);
    Value begin = make_value(array.bits, 64, true);
    begin.object = array.object;
    Value rest = begin;
    if (canonical_type(s, types[1]).kind == TypeKind::Pointer) {
        rest.bits += u64{count} * stride;
    } else {
        rest = make_value(count, 64, true);
        rest.type = canonical(s, types[1]) & ~kQualMask;
    }
    e->cells->data[out->object] = begin;
    e->cells->data[out->object + 1] = rest;
    return true;
}

// "T{a, b}" of a class whose constructor from a std::initializer_list takes what is in the braces, node `list_node`
// ([over.match.list]/1.1): the object it makes. *taken false, with nothing done, if the class has no such constructor or it is not chosen.
// (`list_node` 0: "{}", for an element or a member that a list leaves out.)
static bool list_constructed(Eval* e, QualType type, u32 list_node, u32 site, Value* out, u32 depth, bool* taken) {
    Sema* s = e->s;
    const Parser* p = s->p;
    *taken = false;
    if (e->cells == nullptr || canonical_type(s, type).kind != TypeKind::Record) return false;
    const u32 first = list_node != 0 ? p->nodes.data[list_node].first : 0;
    const QualType self = canonical(s, type) & ~kQualMask;
    const OverloadResult r = first != 0 ? braced_constructor(s, self, list_node, e->env) : resolve_constructor(s, self, nullptr, 0, true, true);
    if (r.kind != Overload::Chosen || r.list_element == 0 || r.implicit != kImplicitNone) return false;
    const QualType made = decl_type(s, r.decl, r.inst);
    const Type ft = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
    QualType list = ft.kind == TypeKind::Function && ft.c != 0 ? s->type_lists.data[ft.b] : 0;
    if (list_element(s, list) == 0) return false;
    *taken = true;
    if (const Type lc = canonical_type(s, list); lc.kind == TypeKind::LValueRef) list = lc.a;
    list = canonical(s, list) & ~kQualMask;
    Value given = {};
    if (!list_of_items(e, list, r.list_inner ? p->nodes.data[first].first : first, &given, depth)) return false;
    const Expr one = value_expr(s, given);
    e->made_at = site;
    return construct(e, type, &given, &one, 1, out, depth + 1);
}

// Of the arguments from `first` on, whether one is braces with items that write and that cannot be left until the function is chosen
// (read_last): it is made in its turn, where its parameter's type can be told before.
static bool list_in_turn(const Eval* e, u32 first) {
    const Parser* p = e->s->p;
    for (u32 arg = e->frame != nullptr ? first : 0; arg != 0; arg = p->nodes.data[arg].next) {
        if (p->nodes.data[arg].kind == NodeKind::InitList && may_write(p, arg, 0) && !read_last(p, arg)) return true;
    }
    return false;
}

// The class that braces for a parameter of type `param` make an object of; 0 for any other parameter.
static QualType class_of_parameter(Sema* s, QualType param) {
    if (param == 0 || is_unresolved(s, param)) return 0;
    const Type c = canonical_type(s, param);
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) param = c.a;
    if (is_unresolved(s, param) || canonical_type(s, param).kind != TypeKind::Record) return 0;
    return canonical(s, param) & ~kQualMask;
}

// The type of the constructor of class `type` that takes the arguments from `first` on, chosen by their types alone; 0 if not told.
static QualType constructor_by_types(Eval* e, QualType type, u32 first) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Temp temp = temp_begin(&s->scratch);
    Expr* typed = push_array_zero<Expr>(&s->scratch, kMaxCallArgs);
    u32 argc = 0;
    bool told = true;
    for (u32 arg = first; arg != 0 && told; arg = p->nodes.data[arg].next, ++argc) {
        bool invalid = false;
        told = argc < kMaxCallArgs && p->nodes.data[arg].kind != NodeKind::Pack;
        if (told) typed[argc] = p->nodes.data[arg].kind == NodeKind::InitList ? list_expr(s, arg, e->env) : unevaluated_expr(s, arg, e->env, &invalid);
        told = told && !invalid && typed[argc].type != 0;
    }
    const OverloadResult r = told ? resolve_constructor(s, type, typed, argc, false, false) : OverloadResult{};
    temp_end(temp);
    const QualType chosen = r.kind == Overload::Chosen && r.implicit == kImplicitNone ? decl_type(s, r.decl, r.inst) : 0;
    return chosen != 0 && !is_unresolved(s, chosen) && canonical_type(s, chosen).kind == TypeKind::Function ? chosen : 0;
}

// The type of the one of the functions named `found` (a member's object `object`) that takes the arguments from `first` on, chosen by
// their types alone; 0 if not told.
static QualType function_by_types(Eval* e, u32 found, u32 inst, const Expr* object, u32 callee_tok, u32 first, u32* decl) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const DeclKind kind = p->decls.data[found].kind;
    if (kind != DeclKind::Function && kind != DeclKind::FunctionTemplate) return 0;
    Temp temp = temp_begin(&s->scratch);
    // (The template arguments written for the call, "u<P>(...)".)
    Array<TArg> written = {};
    written.init(&s->scratch, 8);
    Why why = Why::None;
    const u32 less = callee_tok + 1;
    if (tok_is(s, less, Tok::Less) && skip_template_args(s, less) != 0 && !read_template_args(s, less, e->env, &written, &why)) {
        temp_end(temp);
        return 0;
    }
    Expr* typed = push_array_zero<Expr>(&s->scratch, kMaxCallArgs);
    u32 argc = 0;
    bool told = true;
    for (u32 arg = first; arg != 0 && told; arg = p->nodes.data[arg].next, ++argc) {
        bool invalid = false;
        told = argc < kMaxCallArgs && p->nodes.data[arg].kind != NodeKind::Pack;
        if (told) typed[argc] = p->nodes.data[arg].kind == NodeKind::InitList ? list_expr(s, arg, e->env) : unevaluated_expr(s, arg, e->env, &invalid);
        told = told && !invalid && typed[argc].type != 0;
    }
    const OverloadResult r = told ? resolve_call(s, e->env.of, found, p->decls.data[found].name, inst, object, typed, argc, false, written.count != 0 ? written.data : nullptr, written.count) : OverloadResult{};
    temp_end(temp);
    const QualType chosen = r.kind == Overload::Chosen && r.decl != 0 ? decl_type(s, r.decl, r.inst) : 0;
    if (chosen == 0 || is_unresolved(s, chosen) || canonical_type(s, chosen).kind != TypeKind::Function) return 0;
    const u32 parent = p->decls.data[r.decl].parent;
    if (p->decls.data[r.decl].kind == DeclKind::Function && !(parent != 0 && p->decls.data[parent].kind == DeclKind::FunctionTemplate)) *decl = r.decl;
    return chosen;
}

static bool local_object_in(Eval* e, QualType type, u32 init, u32 site, Value* out, u32 depth, Value* args, Expr* typed) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 argc = 0;
    Node in = init != 0 ? p->nodes.data[init] : Node{};
    if (in.kind == NodeKind::MemInit) in.kind = NodeKind::ParenInit;  // (a member's "m(args)")
    u32 list_node = in.kind == NodeKind::InitList ? init : 0;
    if ((in.kind == NodeKind::Construct || in.kind == NodeKind::CompoundLiteral) && in.first != 0 && p->nodes.data[in.first].kind == NodeKind::Type) {
        // "T(args)" or "T{args}" of this class (or C's "(T){args}"): made from those, as "(args)" would be.
        const Node tn = p->nodes.data[in.first];
        QualType made = read_type_id(s, tn.tok, tn.extra, e->env);
        if (made == 0 || is_unresolved(s, made)) made = deduced_construct(e, init);
        if (made != 0 && !is_unresolved(s, made) && (canonical(s, made) & ~kQualMask) == (canonical(s, type) & ~kQualMask)) {
            u32 first = tn.next;
            in.kind = NodeKind::ParenInit;
            // ("T{args}", or "T({args})" of an aggregate, which is the same object. Of another
            // class "T({args})" is one argument, a list: "FAsciiSet({'.', '['})".)
            if (first != 0 && p->nodes.data[first].kind == NodeKind::InitList && p->nodes.data[first].next == 0 &&
                (tok_is(s, in.tok, Tok::LBrace) || filled_aggregate(s, type))) {
                list_node = first;
                first = p->nodes.data[first].first;
                in.kind = NodeKind::InitList;
            }
            in.first = first;
        }
    }
    bool vector = canonical_type(s, type).kind == TypeKind::Vector;
    if (init != 0 && p->nodes.data[init].kind == NodeKind::InitList && list_element(s, type) != 0) {
        // (A std::initializer_list from braces: of an array they make, or a copy of the one that is alone in them.)
        const u32 only = in.first != 0 && p->nodes.data[in.first].next == 0 ? in.first : 0;
        if (only != 0 && p->nodes.data[only].kind != NodeKind::InitList && p->nodes.data[only].kind != NodeKind::Pack && p->nodes.data[only].kind != NodeKind::Designator) {
            bool invalid = false;
            const Expr one = unevaluated_expr(s, only, e->env, &invalid);
            if (one.type != 0 && !invalid && !is_unresolved(s, one.type) && ((canonical(s, one.type) ^ canonical(s, type)) & ~kQualMask) == 0) {
                Value from = {};
                return eval(e, only, &from, depth + 1) && copy_object(e, from, out);
            }
        }
        Value array = {};
        const Why why = e->why;
        const u8 never = e->never;
        Attempt attempt = {};
        attempt_begin(e, &attempt);
        const bool listed = list_of_items(e, type, p->nodes.data[init].first, out, depth);
        attempt_end(e, &attempt);
        if (listed) return true;
        attempt_again(e, attempt);
        e->why = why;
        e->never = never;
        const QualType element = list_element(s, type);
        bool made = list_element(s, element) != 0 ? lists_array(e, element, init, &array, depth) : list_array(e, init, &array, depth);
        return made && list_object(e, type, array, out);
    }
    if (init != 0 && (in.kind == NodeKind::InitList || (vector && in.kind == NodeKind::ParenInit)) && (vector || filled_aggregate(s, type))) {
        // "{a, b}" of an aggregate: its members from those.
        return aggregate_object(e, canonical(s, type) & ~kQualMask, list_node != 0 ? list_node : init, in.first, out, depth);
    }
    if (list_node != 0 || init == 0) {
        bool taken = false;
        if (list_constructed(e, type, list_node, site, out, depth, &taken)) return true;
        if (taken) return fail(e, Why::Call);
    }
    if (init != 0 && in.kind != NodeKind::ParenInit && in.kind != NodeKind::InitList) {
        Value v = {};
        QualType whole = 0;
        u8 never = e->never;
        if (!eval(e, init, &v, depth + 1)) {
            // ("TConstArrayView<FTestPair> Paths = StaticPaths;" of an array whose elements are
            // not known: its address, to a converting constructor.)
            if (!opaque_array_name(e, init, &v, &whole)) return false;
            e->why = Why::None;
            e->never = never;
            Expr typed_array = {};
            typed_array.type = whole;
            typed_array.category = kLvalue;
            e->made_at = site;
            return construct(e, type, &v, &typed_array, 1, out, depth);
        }
        if (!is_record_value(s, v) || (canonical(s, v.type) & ~kQualMask) != (canonical(s, type) & ~kQualMask)) {
            // "U p = 1;" or "T t = other;": made of it by a converting constructor.
            if (v.width == 0 && v.object == 0) return fail(e, Why::Call);
            // (An array, an address, a literal or 0: as given in parentheses.)
            const Expr typed_one = constructor_arg(e, init, v, depth);
            if (typed_one.type == 0) return fail(e, Why::Call);
            Value place = {};
            place_number(e, init, v, &place, depth);
            e->made_from_places = place.width != 0 ? &place : nullptr;
            e->made_at = site;
            const bool made = construct(e, type, &v, &typed_one, 1, out, depth);
            e->made_from_places = nullptr;
            return made;
        }
        return object_from(e, init, v, out, depth) || fail(e, Why::Call);
    }
    // (What eval_argument gives as the arguments' places.)
    Value* places = init != 0 && in.first != 0 ? push_array_zero<Value>(&s->scratch, kMaxCallArgs) : nullptr;
    u32 list_nodes[32] = {};  // (each argument's braces taken as an array of numbers, to be tried as a list too)
    Attempt lists_wrote = {};  // (whether one of those, or an argument after one, wrote something)
    Attempt late_wrote = {};   // (and whether one did after braces that are read once the constructor is chosen)
    bool deferred = false;
    const QualType chosen = init != 0 && list_in_turn(e, in.first) ? constructor_by_types(e, type, in.first) : 0;
    const Type ct = chosen != 0 ? canonical_type(s, chosen) : Type{};
    for (u32 arg = in.first; init != 0 && arg != 0; arg = p->nodes.data[arg].next) {
        if (p->nodes.data[arg].kind == NodeKind::Pack) {
            // "T(V[I]...)": one argument for each of the pack's elements.
            if (!expanded_args(e, arg, args, typed, &argc, kMaxCallArgs, depth)) return fail(e, Why::Call);
            continue;
        }
        const QualType cls = argc < ct.c && argc < kMaxCallArgs && p->nodes.data[arg].kind == NodeKind::InitList ? class_of_parameter(s, s->type_lists.data[ct.b + argc]) : 0;
        if (cls != 0) {
            if (!local_object(e, cls, arg, &args[argc], depth + 1)) return false;
            typed[argc] = {};
            typed[argc].type = cls;
            typed[argc].category = kPrvalue;
            ++argc;
            continue;
        }
        bool list_of_numbers = false;
        Value list_made = {};
        // (One whose items write is evaluated once, for the parameter.)
        const bool once = e->frame != nullptr && read_last(p, arg);
        if (argc < kMaxCallArgs && !once && p->nodes.data[arg].kind == NodeKind::InitList && p->nodes.data[arg].first != p->nodes.data[arg].last) {
            Eval probe = *e;
            Attempt attempt = {};
            attempt_begin(e, &attempt);
            list_of_numbers = list_array(&probe, arg, &list_made, depth);
            attempt_end(e, &attempt);
            if (list_of_numbers && argc < 32) list_nodes[argc] = arg;
            lists_wrote.wrote = lists_wrote.wrote || attempt.wrote;
            lists_wrote.made = lists_wrote.made || attempt.made;
            late_wrote.made = late_wrote.made || (deferred && attempt.made);
            late_wrote.wrote = late_wrote.wrote || (deferred && attempt.wrote);
            if (!list_of_numbers) attempt_again(e, attempt);
        }
        if (argc < kMaxCallArgs && p->nodes.data[arg].kind == NodeKind::InitList && !list_of_numbers) {
            // ("{}", "{13, 0, 0, offsetof(...)}" of protobuf's TcFieldData: the parameter's
            // type made of the list, once the constructor is chosen. The list's node in `bits`.)
            args[argc] = {};
            args[argc].bits = arg;
            typed[argc] = {};
            typed[argc].type = type_builtin(s, Builtin::Void);
            typed[argc].category = kPrvalue;
            typed[argc].is_list = true;
            u32 count = 0;
            for (u32 item = p->nodes.data[arg].first; item != 0 && count < 255; item = p->nodes.data[item].next) ++count;
            typed[argc].list_count = static_cast<u8>(count);
            if (const Expr told = once ? list_expr(s, arg, e->env) : Expr{}; told.type != 0) typed[argc] = told;
            ++argc;
            deferred = true;
            continue;
        }
        if (argc < kMaxCallArgs && p->nodes.data[arg].kind == NodeKind::InitList && p->nodes.data[arg].first != p->nodes.data[arg].last) {
            // (Braces of numbers of one type, for "const T (&)[N]": the array they make,
            // "FAsciiSet({'.', '[', ']', '\0'})".)
            args[argc] = list_made;
            typed[argc] = {};
            typed[argc].type = args[argc].type;
            typed[argc].category = kPrvalue;
            ++argc;
            continue;
        }
        if (argc >= kMaxCallArgs || p->nodes.data[arg].kind == NodeKind::InitList) return fail(e, Why::Call);
        u8 never = e->never;
        QualType named = 0;
        Attempt attempt = {};
        attempt_begin(e, &attempt);
        const bool worked_out = places != nullptr ? eval_argument(e, arg, &args[argc], &places[argc], &named, depth) : eval(e, arg, &args[argc], depth + 1);
        attempt_end(e, &attempt);
        lists_wrote.wrote = lists_wrote.wrote || attempt.wrote;
        lists_wrote.made = lists_wrote.made || attempt.made;
        late_wrote.made = late_wrote.made || (deferred && attempt.made);
        late_wrote.wrote = late_wrote.wrote || (deferred && attempt.wrote);
        if (!worked_out) {
            // (Or an array variable whose elements are not known, given whole to a reference to an
            // array, "TConstArrayView<FTestPair> Paths = StaticPaths;": its address.)
            QualType whole = 0;
            const bool named_whole = opaque_array_name(e, arg, &args[argc], &whole);
            // (Or "ga + 2": a pointer into one.)
            if (!named_whole && !opaque_array_offset(e, arg, &args[argc])) return false;
            e->why = Why::None;
            e->never = never;
            typed[argc] = {};
            typed[argc].type = named_whole ? whole : args[argc].type;
            typed[argc].category = named_whole ? kLvalue : kPrvalue;
            ++argc;
            continue;
        }
        if (places != nullptr) place_number(e, arg, args[argc], &places[argc], depth);
        typed[argc] = constructor_arg(e, arg, args[argc], depth);
        ++argc;
    }
    u8 never = e->never;
    e->made_from_places = places;
    attempt_again(e, late_wrote);
    e->made_at = site;
    if (construct(e, type, args, typed, argc, out, depth)) return true;
    // (Braces of numbers taken as an array above that no constructor takes so: each a list the
    // chosen constructor's parameter is made of, "TcFieldData{13, 0, 0, 8}".)
    bool retried = false;
    for (u32 i = 0; i < argc && i < 32; ++i) {
        if (list_nodes[i] == 0) continue;
        u32 arg = list_nodes[i];
        args[i] = {};
        args[i].bits = arg;
        typed[i] = {};
        typed[i].type = type_builtin(s, Builtin::Void);
        typed[i].category = kPrvalue;
        typed[i].is_list = true;
        u32 count = 0;
        for (u32 item = p->nodes.data[arg].first; item != 0 && count < 255; item = p->nodes.data[item].next) ++count;
        typed[i].list_count = static_cast<u8>(count);
        if (const Expr told = list_expr(s, arg, e->env); told.type != 0) typed[i] = told;
        retried = true;
    }
    if (!retried) return false;
    attempt_again(e, lists_wrote);
    e->why = Why::None;
    e->never = never;
    e->made_from_places = places;
    e->made_at = site;
    return construct(e, type, args, typed, argc, out, depth);
}

// The types a generic lambda's parameters, packs and own template parameters have in the call with
// arguments `typed` (and Sema::explicit_own), pushed on Sema::pack_subs for its body, as they are
// where the call is generated. *pushed is how many, for pack_end, and *made the call's function type.
static bool bind_lambda_call(Sema* s, QualType closure, const Expr* typed, u32 argc, u32* pushed, QualType* made) {
    TArg written[kMaxExplicitOwn] = {};
    const u32 written_count = s->explicit_own_count;
    for (u32 i = 0; i < written_count; ++i) written[i] = s->explicit_own[i];
    Typer t = {};
    t.s = s;
    const QualType function = body_closure_function(&t, closure, typed, argc);
    if (function == 0) return false;
    *made = function;
    for (u32 i = 0; i < written_count; ++i) s->explicit_own[i] = written[i];
    s->explicit_own_count = written_count;
    const bool begun = body_closure_begin(s, &t, closure, function);
    s->explicit_own_count = 0;
    if (begun) *pushed = bind_auto_subs(&t);
    return begun;
}

// The type of the closure lambda `node` makes here. (Of one that takes "auto" in the body of another
// being run: with the types that one's parameters have in the call.)
static QualType closure_type_here(Eval* e, u32 node) {
    const QualType plain = type_closure(e->s, node, e->env.inst);
    if (e->s->pack_subs.count == 0 || lambda_generic(e->s, node, e->env.inst) == 0) return plain;
    note_lambda_site(e->s, node, e->env);
    bool invalid = false;
    const QualType bound = unevaluated_type(e->s, node, e->env, &invalid);
    return bound != 0 ? bound : plain;
}

// `v`, what a variable of type `type` (0 if not known) holds, as a lambda that captures it by copy has it:
// an array, an object or a closure of its own.
static bool copy_captured(Eval* e, QualType type, Value* v, u8 category = kLvalue) {
    Sema* s = e->s;
    if (is_record_value(s, *v)) {
        if (slot_count(s, v->type, 0) != 0 && !copy_constructed(e, v->type, *v, category, v, 0)) return false;
        living_lost(e, *v);
        return true;
    }
    if (is_closure_value(s, *v)) return copy_closure(e, v, category);
    if (type == 0 || is_unresolved(s, type) || v->object == 0 || (v->object & kValuePersist)) return true;
    Type c = canonical_type(s, type);
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) c = canonical_type(s, c.a);
    if (c.kind != TypeKind::Array) return true;
    u64 length = 0;
    if (block_slots(e, v->object, &length) == nullptr || v->bits != 0 || u64{e->cells->count} + length + 1 > e->cells->cap) return false;
    const u32 from = v->object - 1;
    const u32 base = e->cells->count;
    e->cells->count += static_cast<u32>(length) + 1;
    for (u32 i = 0; i <= length; ++i) e->cells->data[base + i] = e->cells->data[from + i];
    v->object = base + 1;
    return true;
}

// What a closure being made holds, two entries for each thing it captured (see lambda_value).
struct Captures {
    Value* slots;
    u32 count;
    u32 cap;
};

static void add_captured(Captures* c, u32 decl, bool by_copy, const Value& v) {
    if (c->count + 2 > c->cap) return;
    Value marker = make_value(decl | (by_copy ? u64{kCapturedByCopy} << 32 : 0), 64, true);
    marker.width = 0;
    c->slots[c->count++] = marker;
    c->slots[c->count++] = v;
}

// The frame's entries from `first` to `last`, of one variable, captured. One whose value is not known
// is left out: the lambda's body fails to read it.
static void capture_entries(Eval* e, Captures* c, u32 first, u32 last, bool by_copy) {
    for (u32 i = first; i < last; ++i) {
        const u32 decl = e->frame->decls[i];
        const Value entry = e->frame->values[i];
        if (!by_copy) {
            // (An object is shared as it is.)
            const bool held = entry.width == kWidthPlace || is_record_value(e->s, entry);
            add_captured(c, decl, false, held ? entry : place_in_frame(e->frame, i));
            continue;
        }
        const Value* from = referred(e, &e->frame->values[i]);
        Value v = from != nullptr ? *from : Value{};
        const QualType type = from != nullptr && v.object != 0 && !is_record_value(e->s, v) ? decl_type(e->s, decl, e->env.inst) : 0;
        if (from != nullptr && copy_captured(e, type, &v)) add_captured(c, decl, true, v);
    }
}

// "[x = init]" and "[&x = init]".
static void capture_init(Eval* e, Captures* c, u32 decl, bool by_reference) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 init = p->decls.data[decl].init;
    if (init != 0 && (p->nodes.data[init].kind == NodeKind::InitList || p->nodes.data[init].kind == NodeKind::ParenInit)) {
        init = p->nodes.data[init].first == p->nodes.data[init].last ? p->nodes.data[init].first : 0;
    }
    if (init == 0) return;
    const Why why = e->why;
    const auto never = e->never;
    Value v = {};
    const QualType of = by_reference ? scalar_lvalue_type(e, init) : 0;
    bool ok = of != 0 ? refer_to(e, init, of, (of & kQualConst) != 0, &v, 0) : eval(e, init, &v, 0);
    if (ok && of == 0 && v.width == 0 && v.object == 0 && v.type == 0) unset_as_zero(e, init, &v, 0);
    if (ok && by_reference && of == 0) ok = is_record_value(s, v);
    if (ok && !by_reference) ok = copy_captured(e, 0, &v, object_category(e, init, v));
    if (ok) add_captured(c, decl, !by_reference, v);
    e->why = why;
    e->never = never;
}

// "this", or "*this" (`by_copy`).
static void capture_this(Eval* e, Captures* c, bool by_copy, u32 lambda) {
    Sema* s = e->s;
    if (!is_record_value(s, e->this_value) || c->count + 2 > c->cap) return;
    Value v = e->this_value;
    if (by_copy) {
        // (The copy is const unless the lambda is mutable, which the member functions called on it are
        // chosen by: only where the function around it says the same.)
        const u32 of = e->env.of;
        const QualType type = of != 0 && s->p->decls.data[of].kind == DeclKind::Function ? decl_type(s, of, e->env.inst) : 0;
        if (type == 0 || is_unresolved(s, type) || ((canonical_type(s, type).flags & kTypeConst) != 0) == lambda_is_mutable(s, lambda) || !copy_captured(e, 0, &v)) return;
    }
    Value marker = make_value(e->env.of, 64, true);
    marker.width = kMarkerThis;
    c->slots[c->count++] = marker;
    c->slots[c->count++] = v;
}

// The variables of the frame named in the lambda's body, for "[&]" and "[=]", but those `named` already.
static void capture_default(Eval* e, Captures* c, u32 lambda, bool by_copy) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 body = 0;
    for (u32 child = p->nodes.data[lambda].first; child != 0; child = p->nodes.data[child].next) body = child;
    if (body == 0) return;
    const u32 begin = p->nodes.data[body].tok;
    const u32 end = skip_group(s, begin, p->toks.count);
    const u32 named = c->count;
    const u32 frame_count = e->frame->count;
    for (u32 first = 0, last = 0; first < frame_count; first = last) {
        const u32 decl = e->frame->decls[first];
        for (last = first + 1; last < frame_count && e->frame->decls[last] == decl;) ++last;
        const u32 name = decl < p->decls.count ? p->decls.data[decl].name : 0;  // (else a range-for's ~var)
        bool wanted = name != 0 && !(last - first > 1 && s->const_pack_at != 0);  // (a pack being expanded around the lambda: which of its elements is meant is not known)
        for (u32 i = 0; wanted && i < named; i += 2) wanted = c->slots[i].width != 0 || static_cast<u32>(c->slots[i].bits) != decl;
        if (!wanted) continue;
        wanted = false;
        for (u32 tok = begin; tok < end && !wanted; ++tok) {
            const PpToken& t = tok_at(s, tok);
            wanted = t.kind == Tok::Identifier && t.reserved == 0 && t.ident == name;
        }
        if (wanted) capture_entries(e, c, first, last, by_copy);
    }
}

// A lambda's closure, "[&Args] { return E(Fwd<A>(Args)); }": its type, and what it captures
// from the frame, with the packs' elements bound for this reading (inside "...", each
// lambda captures its own element), kept in a block of the cells: two cells for each, a marker
// and then the value. The marker of a variable has its declaration and whether it is a copy
// (kCapturedByCopy) as bits, width 0; that of a pack its parameter, width 1, and its argument's
// type and reserved byte (the value then: its argument's value, kind as width, and reserved2 as type);
// that of "this" the function around the lambda, width kMarkerThis. call_lambda puts them back.
static bool lambda_value(Eval* e, u32 node, Value* out) {
    Sema* s = e->s;
    const Parser* p = s->p;
    *out = make_value(0, 64, true);
    if (e->env.of != 0) note_lambda_site(s, node, e->env);
    out->type = closure_type_here(e, node);
    const Node ln = p->nodes.data[node];
    const u32 end = skip_group(s, ln.tok, p->toks.count);
    Cells* cells = e->cells;
    if (cells == nullptr || e->frame == nullptr || !tok_is(s, ln.tok, Tok::LSquare) || end == ln.tok + 2) return true;
    Temp temp = temp_begin(&s->scratch);
    Captures c = {};
    c.cap = 2 * (e->frame->count + 40);
    c.slots = push_array<Value>(&s->scratch, c.cap);
    Tok by_default = Tok::None;
    for (u32 tok = ln.tok + 1; tok + 1 < end; ++tok) {
        // One capture, up to its comma.
        const u32 start = tok;
        for (; tok + 1 < end && !tok_is(s, tok, Tok::Comma); ++tok) {
            const Tok k = tok_at(s, tok).kind;
            if (k == Tok::LParen || k == Tok::LBrace || k == Tok::LSquare) tok = skip_group(s, tok, end) - 1;
            const u32 after = k == Tok::Less ? skip_template_args(s, tok) : 0;
            if (after != 0 && after < end) tok = after - 1;
        }
        const bool by_reference = tok_is(s, start, Tok::Amp);
        const u32 name = start + (by_reference || tok_is(s, start, Tok::Star) ? 1 : 0);
        if (tok == name || (tok == name + 1 && tok_is(s, start, Tok::Equal))) {
            by_default = by_reference ? Tok::Amp : Tok::Equal;
            continue;
        }
        if (kw_at(s, name) == Kw::this_) {
            capture_this(e, &c, name != start, node);
            continue;
        }
        const u32 decl = tok_at(s, name).kind == Tok::Identifier ? p->tok_ref.data[name] : 0;
        if (decl == 0) continue;  // ("...xs = args")
        const bool whole = tok == name + 2 && tok_is(s, name + 1, Tok::Ellipsis);
        if (tok != name + 1 && !whole) {
            capture_init(e, &c, decl, by_reference);
            continue;
        }
        // (A pack captured whole, "[&Args...]", is every element the frame holds for it, one after
        // another as fill_frame put them, so that "E(Args...)" in the body opens them again; a name
        // alone is its last entry, the element bound for this reading inside a "...".)
        u32 first = 0;
        u32 last = 0;
        if (whole) {
            while (first < e->frame->count && e->frame->decls[first] != decl) ++first;
            last = first;
            while (last < e->frame->count && e->frame->decls[last] == decl) ++last;
        } else {
            for (last = e->frame->count; last > 0 && e->frame->decls[last - 1] != decl;) --last;
            first = last != 0 ? last - 1 : 0;
        }
        capture_entries(e, &c, first, last, !by_reference);
    }
    if (by_default != Tok::None) {
        capture_default(e, &c, node, by_default == Tok::Equal);
        bool has_this = false;
        for (u32 i = 0; i < c.count; i += 2) has_this = has_this || c.slots[i].width == kMarkerThis;
        if (!has_this) capture_this(e, &c, false, node);
    }
    const u32 length = c.count + 2 * s->pack_subs.count;
    if (c.count != 0 && u64{cells->count} + length + 1 <= cells->cap) {
        const u32 base = cells->count;
        u32 at = base + 1;
        for (u32 i = 0; i < c.count; ++i) cells->data[at++] = c.slots[i];
        for (u32 i = 0; i < s->pack_subs.count; ++i) {
            const PackSub& sub = s->pack_subs.data[i];
            Value marker = make_value(sub.param | (u64{sub.arg.reserved} << 32), 64, true);
            marker.width = 1;
            marker.type = sub.arg.type;
            Value arg = make_value(sub.arg.value, 64, true);
            arg.width = static_cast<u8>(sub.arg.kind);
            arg.type = sub.arg.reserved2;
            cells->data[at++] = marker;
            cells->data[at++] = arg;
        }
        cells->data[base] = make_value(length, 64, true);
        cells->count = at;
        out->object = base + 1;
    }
    temp_end(temp);
    return true;
}

// What closure `captured` (a Value's object) holds, put back: its variables in `frame`, its
// packs' elements on Sema::pack_subs, and "this" and the function that is of, if it holds that.
// Returns how many elements, for pack_end.
static u32 restore_captures(Eval* e, u32 captured, Frame* frame, Value* this_value, u32* of) {
    Sema* s = e->s;
    u64 length = 0;
    const Value* slots = captured != 0 ? block_slots(e, captured, &length) : nullptr;
    u32 subs = 0;
    for (u64 k = 0; slots != nullptr && k + 1 < length; k += 2) {
        const Value marker = slots[k];
        if (marker.width == 0 && frame->count < frame->cap) {
            const Value v = slots[k + 1];
            frame->decls[frame->count] = static_cast<u32>(marker.bits);
            frame->values[frame->count] = v;
            if ((marker.bits >> 32) == kCapturedByCopy && !is_record_value(s, v) && !(captured & kValuePersist)) {
                // (The closure's own number or pointer, which a mutable lambda changes.)
                Value place = {};
                place.width = kWidthPlace;
                place.object = captured + static_cast<u32>(k) + 1;
                frame->values[frame->count] = place;
            }
            ++frame->count;
        } else if (marker.width == kMarkerThis) {
            *this_value = slots[k + 1];
            *of = static_cast<u32>(marker.bits);
        } else if (marker.width == 1) {
            PackSub sub = {};
            sub.param = static_cast<u32>(marker.bits);
            sub.arg.kind = static_cast<ArgKind>(slots[k + 1].width);
            sub.arg.reserved = static_cast<u8>(marker.bits >> 32);
            sub.arg.reserved2 = static_cast<u16>(slots[k + 1].type);
            sub.arg.type = marker.type;
            sub.arg.value = slots[k + 1].bits;
            s->pack_subs.push(sub);
            ++subs;
        }
    }
    return subs;
}

// The type parameter `param` of a lambda has in the call bind_lambda_call bound, or as declared;
// for a pack, that of its element `index`.
static QualType lambda_param_type(Sema* s, u32 param, u32 inst, u32 index) {
    for (u32 i = s->pack_subs.count; i-- > 0;) {
        const PackSub& sub = s->pack_subs.data[i];
        if (sub.param != param) continue;
        if (sub.arg.kind != ArgKind::Pack) return sub.arg.type;
        return index < pack_count(sub.arg) ? s->targs.data[pack_first(sub.arg) + index].type : 0;
    }
    return decl_type_fresh(s, param, inst);
}

// The default argument of parameter `param`, read in `env`, its function's own instance. `type`: the parameter's, or 0 to find it. `site`:
// where the call begins, for one that is in no other call.
static bool default_argument(Eval* e, u32 param, Env env, QualType type, u32 site, Value* out, u32 depth) {
    Sema* s = e->s;
    const Decl& d = s->p->decls.data[param];
    Eval inner = {s, env, Why::None, nullptr, e->calls, e->cells, Value{}};
    inner.in_default_argument = true;
    inner.call_site = site_of(e) != 0 ? site_of(e) : site;
    const Node given = s->p->nodes.data[d.init];
    const bool empty = given.kind == NodeKind::InitList && given.first == 0;
    if (empty && type == 0) type = decl_type(s, param, env.inst);
    if (empty && type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Record && e->cells != nullptr) {
        // "_Pj _Proj = {}" of a class: the object made of nothing, as "T{}" is.
        return construct(e, canonical(s, type) & ~kQualMask, nullptr, nullptr, 0, out, depth + 1) || fail(e, Why::Call);
    }
    return eval(&inner, d.init, out, depth + 1) || fail(e, inner.why == Why::None ? Why::Call : inner.why);
}

// "f(args)" where f is a local variable holding a lambda's closure: the lambda's body run on the
// arguments. What it captured by name (`captured`, lambda_value's block, or 0) is put back; what
// else the body reads from around it must be constant. `typed`: the arguments as expressions, of a generic
// lambda. `places` and `place_types`: where each that is a number or a pointer is (a frame's entry), and its type.
bool call_lambda(Eval* e, QualType closure, u32 captured, const Value* args, const Expr* typed, const Value* places, const QualType* place_types, u32 argc, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Type ct = canonical_type(s, closure);
    const Node ln = p->nodes.data[ct.a];
    if (ln.kind != NodeKind::Lambda || e->calls >= 32 || e->cells == nullptr) return fail(e, Why::Call);
    const u32 pack = lambda_pack_param(s, ct.a);
    if (pack == 0 ? argc > ln.op : argc + 1 < ln.op || ln.op == 0) return fail(e, Why::Call);
    for (u32 param = ln.ref, i = 0; pack == 0 && param != 0 && i < ln.op; param = p->decls.data[param].next, ++i) {
        if (i >= argc && p->decls.data[param].init == 0) return fail(e, Why::Call);
    }
    u32 body = 0;
    for (u32 child = ln.first; child != 0; child = p->nodes.data[child].next) body = child;
    if (body == 0) return fail(e, Why::Call);
    Temp temp = temp_begin(&s->scratch);
    Frame frame = {};
    frame.cap = 64;
    frame.decls = push_array<u32>(&s->scratch, frame.cap);
    frame.values = push_array<Value>(&s->scratch, frame.cap);
    frame.own = push_array_zero<u32>(&s->scratch, frame.cap);
    frame_enter(&frame, e->frame);
    Value** wanted = e->returned_place;
    e->returned_place = nullptr;
    u32 fn = e->env.of;
    u32 this_of = 0;
    Value this_value = {};
    u32 restored = restore_captures(e, captured, &frame, &this_value, &this_of);
    u32 bound = 0;
    QualType function = 0;
    if (typed != nullptr && !bind_lambda_call(s, closure, typed, argc, &bound, &function)) {
        pack_end(s, restored);
        temp_end(temp);
        return fail(e, Why::Call);
    }
    QualType* types = push_array<QualType>(&s->scratch, frame.cap);  // (each parameter's in this call)
    const u32 captures = frame.count;
    frame.captures = captures;
    frame.args = argc;
    u32 taken = 0;
    bool placed = true;
    for (u32 param = ln.ref, i = 0; param != 0 && i < ln.op; param = p->decls.data[param].next, ++i) {
        // (A parameter pack: an entry for each of its arguments, as fill_frame has them.)
        const u32 each = param == pack ? argc + 1 - ln.op : 1u;
        for (u32 k = 0; k < each && frame.count < frame.cap; ++k) {
            types[frame.count] = lambda_param_type(s, param, ct.d, k);
            frame.decls[frame.count] = param;
            if (taken >= argc) {
                // (Not given: its default argument.)
                Value given = {};
                if (!default_argument(e, param, Env{ct.d, p->decls.data[param].parent}, types[frame.count], 0, &given, depth)) {
                    pack_end(s, bound + restored);
                    temp_end(temp);
                    return fail(e, Why::Call);
                }
                frame.values[frame.count] = as_number_of(s, types[frame.count], as_param(s, param, ct.d, given));
                if (holds_own_value(s, types[frame.count])) frame.own[frame.count] = param;
                ++frame.count;
                continue;
            }
            frame.values[frame.count] = as_number_of(s, types[frame.count], as_param(s, param, ct.d, args[taken]));
            if (holds_own_value(s, types[frame.count])) frame.own[frame.count] = param;
            if (places[taken].width >= kWidthPlace && places[taken].width != kWidthNamedObject && binds_directly(s, types[frame.count], place_types[taken])) {
                frame.values[frame.count] = places[taken];
                placed = placed && places[taken].width == kWidthPlace;
            } else if (holds_own_value(s, types[frame.count]) && (is_record_value(s, args[taken]) || is_closure_value(s, args[taken]))) {
                as_evaluated(s, places[taken], &frame.values[frame.count]);
            } else if (writes_through(s, types[frame.count]) && !is_record_value(s, args[taken]) && !is_closure_value(s, args[taken])) {
                placed = placed && canonical_type(s, canonical_type(s, types[frame.count]).a).kind == TypeKind::Array;
            }
            ++frame.count;
            ++taken;
        }
        fn = p->decls.data[param].parent;
    }
    if (this_of != 0) fn = this_of;
    Cells* cells = e->cells;
    u32 cells_before = cells->count;
    const u32 living = cells->living_count;
    frame.living = e->frame != nullptr ? e->frame->living : 0;
    Eval inner = {s, Env{ct.d, fn}, Why::None, &frame, e->calls + 1, cells, this_value};
    frame.returned_place = wanted;
    inner.closure = closure;
    inner.closure_function = function;
    bool owned = placed;
    for (u32 i = captures; owned && i < frame.count; ++i) owned = own_parameter(&inner, types[i], &frame.values[i], i - captures < argc ? category_given(places[i - captures]) : u8{kPrvalue}, depth + 1);
    if (!owned) {
        cells_cut(cells, cells_before);
        pack_end(s, bound + restored);
        temp_end(temp);
        return fail(e, Why::Call);
    }
    frame.living = cells->living_count;
    Value result = {};
    Flow flow = exec(&inner, body, &result, depth + 1);
    if (flow == Flow::Next) {
        // (One that gives nothing may end without a return.)
        Typer t = {};
        t.s = s;
        if (typed == nullptr) function = body_closure_function(&t, closure, nullptr, argc);
        const Type ft = function != 0 && !is_unresolved(s, function) ? canonical_type(s, function) : Type{};
        const Type rt = ft.kind == TypeKind::Function && !is_unresolved(s, ft.a) ? canonical_type(s, ft.a) : Type{};
        if (rt.kind == TypeKind::Builtin && rt.builtin == Builtin::Void) flow = Flow::Return;
    }
    if (flow == Flow::Return && !end_objects(&inner, living, false, depth)) flow = Flow::Fail;
    pack_end(s, bound + restored);
    bool kept = flow == Flow::Return && keep_result(&inner, &result, cells_before);
    if (!kept) cells_cut(cells, cells_before);
    temp_end(temp);
    if (flow != Flow::Return) return call_failed(e, inner);
    if (!kept || cells->spoiled) return fail(e, Why::Call);
    *out = result;
    return true;
}

// The closure a callee names, if it is a local variable holding one: its type, else 0.
QualType callee_closure(Eval* e, const Node& callee, u32* captured) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (callee.kind != NodeKind::Name || callee.ref == 0 || (p->decls.data[callee.ref].kind != DeclKind::Var && p->decls.data[callee.ref].kind != DeclKind::Param)) return 0;
    if (e->frame != nullptr) {
        for (u32 i = e->frame->count; i-- > 0;) {
            if (e->frame->decls[i] != callee.ref) continue;
            const Value* held = referred(e, &e->frame->values[i]);
            const Value v = held != nullptr ? *held : Value{};
            if (!is_closure_value(s, v)) return 0;
            *captured = v.object;
            return v.type;
        }
    }
    // (Outside the call: a variable initialized with a lambda, read from its initializer. Its
    // type is not asked for: that may need the body of the function being typed.)
    u32 init = p->decls.data[callee.ref].init;
    while (init != 0 && (p->nodes.data[init].kind == NodeKind::Paren ||
                         ((p->nodes.data[init].kind == NodeKind::InitList || p->nodes.data[init].kind == NodeKind::ParenInit) && p->nodes.data[init].first == p->nodes.data[init].last))) {
        init = p->nodes.data[init].first;
    }
    // (A lambda of a namespace is of no instance, whichever names it.)
    const bool in_namespace = p->scopes.data[p->decls.data[callee.ref].scope].kind == ScopeKind::Namespace;
    return init != 0 && p->nodes.data[init].kind == NodeKind::Lambda ? type_closure(s, init, in_namespace ? 0 : e->env.inst) : 0;
}

// f(args): the one constexpr function of that name that takes that many arguments, run on the
// arguments' values.
bool eval_call_in(Eval* e, const Node& n, Value* out, u32 depth);

// A field of an object, "T().value" or "T{}.value" outside any call: the object is made in
// cells of its own, as for a call.
bool eval_member_of(Eval* e, u32 node, Value* out, u32 depth) {
    if (e->cells != nullptr) return eval_member(e, node, out, depth);
    // (Of an object a call returns, that call keeps it: read as it is.)
    Why before = e->why;
    u8 never = e->never;
    if (eval_member(e, node, out, depth)) return true;
    e->why = before;
    e->never = never;
    Sema* s = e->s;
    Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, eval_cells(s));
    e->cells = &own;
    bool ok = eval_member(e, node, out, depth);
    if (ok && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
    e->cells = nullptr;
    temp_end(temp);
    return ok;
}

// (The store of arrays is there before the outermost call's arguments are read: a string
// literal among them is an array too.)
bool eval_call(Eval* e, const Node& n, Value* out, u32 depth) {
    if (e->cells != nullptr) return eval_call_in(e, n, out, depth);
    Sema* s = e->s;
    Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, eval_cells(s));
    e->cells = &own;
    bool ok = eval_call_in(e, n, out, depth);
    // (An object it returns outlives these cells.)
    if (ok && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
    e->cells = nullptr;
    temp_end(temp);
    return ok;
}

// Whether a parameter of type `pt` is a reference the function may write a number or pointer
// through ("void set(unsigned& out)"): its argument's place is given what it holds at the end.
bool writes_through(Sema* s, QualType pt) {
    if (pt == 0 || is_unresolved(s, pt)) return false;
    const Type ct = canonical_type(s, pt);
    if (ct.kind != TypeKind::LValueRef || is_unresolved(s, ct.a)) return false;
    QualType held = canonical(s, ct.a);
    return (held & kQualConst) == 0 && type_of(s, held).kind != TypeKind::Record;
}

// Constexpr function `chosen`, of type `fn_type`, run in instance `body_inst` on the arguments'
// values, for object `this_value` if it is a member function called on one. An argument for a
// parameter that writes_through is left holding the parameter's value at the end.
bool run_function_body(Eval* e, u32 chosen, u32 body_inst, QualType fn_type, Value* args, u32 argc, Value this_value, Value* out, u32 depth);


// Calls inside calls are as deep as the stack allows them, a megabyte of it, and two on Windows, where
// a thread has 64 (build.py's BIG_STACK) and a call takes 20 KB from our own optimizer: deep enough for a
// function that calls itself once for each character of a string (Unreal's
// GetTypeSubstr), and far from the end of a thread's stack.
// (Under AddressSanitizer each frame is several times its size: four megabytes.)
#if defined(__has_feature)
#if __has_feature(address_sanitizer)
#define UC_EVAL_BIG_FRAMES 1
#endif
#endif
#if defined(__SANITIZE_ADDRESS__)
#define UC_EVAL_BIG_FRAMES 1
#endif
// (And so is MSVC's unoptimised build, /Od /RTC1, whose frames keep every local apart.)
#if defined(_MSC_VER) && !defined(__clang__) && defined(_DEBUG)
#define UC_EVAL_BIG_FRAMES 1
#endif
#if defined(UC_EVAL_BIG_FRAMES)
enum : u64 { kEvalStackBytes = u64{4} << 20 };
#elif defined(_WIN32)
enum : u64 { kEvalStackBytes = u64{2} << 20 };
#else
enum : u64 { kEvalStackBytes = u64{1} << 20 };
#endif

// Whether a call's result can be kept for the rest of the translation unit (Sema::const_calls):
// a call given nothing, of a constexpr function that is no member and returns a value, as
// "GetTypeSubstr<T>()" is called once for each character of a type's name by
// "TypeSubstrToCharArray<T>". Its body reads nothing but its template's arguments and constants.
static bool keeps_result(Eval* e, u32 chosen, QualType fn_type, u32 argc, const Value& this_value) {
    Sema* s = e->s;
    if (argc != 0 || this_value.object != 0 || e->returned_place != nullptr || e->in_default_argument || is_unresolved(s, fn_type)) return false;
    const Type ft = canonical_type(s, fn_type);
    if (ft.kind != TypeKind::Function || ft.c != 0 || is_unresolved(s, ft.a)) return false;
    const Type rt = canonical_type(s, ft.a);
    if (rt.kind == TypeKind::LValueRef || rt.kind == TypeKind::RValueRef || (rt.kind == TypeKind::Builtin && rt.builtin == Builtin::Void)) return false;
    return is_constexpr_function(s, chosen);
}

// The result kept for such a call, as the caller's own copy. False if there is none to give.
static bool kept_call_result(Eval* e, u32 fn, u32 inst, u64 key, Value* out) {
    Sema* s = e->s;
    const u32* head = s->const_calls.find(key);
    for (u32 i = head != nullptr ? *head : 0; i != 0; i = s->const_call_list.data[i - 1].next) {
        const ConstCall& c = s->const_call_list.data[i - 1];
        if (c.fn != fn || !same_inst_args(s, c.inst, inst)) continue;
        if (!is_record_value(s, c.value)) {
            *out = c.value;
            return true;
        }
        return e->cells != nullptr && copy_object(e, c.value, out);
    }
    return false;
}

// Keeps a call's result where it holds nothing of the call's cells but a whole object of its own
// (kept in Sema::const_cells).
static void keep_call_result(Eval* e, u32 fn, u32 inst, u64 key, const Value& result) {
    Sema* s = e->s;
    if (e->cells != nullptr && e->cells->allocated != 0) return;  // (what it left is to be found again)
    ConstCall c = {};
    c.fn = fn;
    c.inst = inst;
    c.value = result;
    if (result.object != 0 && !(result.object & kValuePersist)) {
        if (!is_record_value(s, result) || result.bits != 0) return;
        u64 length = 0;
        const Value* slots = block_slots(e, result.object, &length);
        if (slots == nullptr || length != slot_count(s, result.type, 0)) return;
        c.value.object = persist_block(s, canonical(s, result.type) & ~kQualMask, slots, static_cast<u32>(length));
        if (c.value.object == 0) return;
    }
    const u32* head = s->const_calls.find(key);
    c.next = head != nullptr ? *head : 0;
    s->const_call_list.push(c);
    s->const_calls.put(key, s->const_call_list.count);
}

// The object that is `object` or that has it as a base's part, and that is no base's part itself: `t`, of which `object`
// (whose class is `named`) begins `offset` slots on, or an element or a member of it. Its class, and in *at where in `t` it begins.
static QualType whole_object(Sema* s, QualType t, u64 offset, QualType named, u64* at) {
    *at = 0;
    for (u32 steps = 0; steps < 16 && t != 0 && !is_unresolved(s, t); ++steps) {
        const Type c = canonical_type(s, t);
        if (c.kind == TypeKind::Array) {
            const u32 stride = slot_count(s, c.a, 0);
            if (stride == 0) return 0;
            *at += offset / stride * stride;
            offset %= stride;
            t = c.a;
            continue;
        }
        if (c.kind != TypeKind::Record) return 0;
        t = canonical(s, t) & ~kQualMask;
        u32 part = 0;
        if (offset == 0 && (t == named || (base_slot_of(s, t, named, &part, 0) && part == 0))) return t;
        Why why = Why::None;
        const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
        if (layout == nullptr || layout->vbase_count != 0) return 0;
        u64 from = 0;
        for (u32 i = 0; i < layout->base_count; ++i) {
            const BasePlace b = s->bases.data[layout->first_base + i];
            from += slot_count(s, type_record(s, b.decl, b.inst), 0);
        }
        if (offset < from) return t;
        QualType member = 0;
        for (u32 i = 0; i < layout->field_count && member == 0; ++i) {
            const QualType type = member_type(s, layout, s->field_decls.data[layout->first_field + i]);
            const u32 length = slot_count(s, type, 0);
            if (length == 0) return 0;
            // (Of a union, the member of that class: which one it has is not looked at here.)
            const bool in_union = (layout->flags & kLayoutUnion) != 0;
            if (offset < from + length && (!in_union || object_begins_at(s, type, offset, named, 0))) member = type;
            else if (!in_union) from += length;
        }
        *at += from;
        offset -= from;
        t = member;
    }
    return 0;
}

// Member function `fn` as its class declares it, where it is a definition outside the class.
static u32 declared_in_class(Sema* s, u32 fn, u32 inst) {
    const Parser* p = s->p;
    const u32 owner = p->decls.data[fn].parent;
    if (owner != 0 && p->decls.data[owner].kind == DeclKind::Class) return fn;
    const Scope& scope = p->scopes.data[p->decls.data[fn].scope];
    if (scope.kind != ScopeKind::Class || scope.owner == 0) return fn;
    for (u32 at = member_functions(s, scope.owner, p->decls.data[fn].name); at != 0; at = s->member_fn_list.data[at - 1].next) {
        const u32 member = s->member_fn_list.data[at - 1].decl;
        if (definition_of(s, member, inst) == fn) return member;
    }
    return fn;
}

// Whether member function `fn` (in `inst`) is virtual.
static bool is_virtual_function(Sema* s, u32 fn, u32 inst) {
    const u32 declared = declared_in_class(s, fn, inst);
    const u32 owner = s->p->decls.data[declared].parent;
    bool unknown = false;
    return owner != 0 && s->p->decls.data[owner].kind == DeclKind::Class && (function_facts(s, declared, inst, &unknown) & kFactVirtual) != 0;
}

// A call of virtual function `*fn` (in `*inst`, of type `*fn_type`) on `*object`: the function of the object's own class that
// overrides it last, and the object as one of that class. False where that is not known.
static bool final_overrider(Eval* e, u32* fn, u32* inst, QualType* fn_type, Value* object) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u64 length = 0;
    if (opaque_variable_block(s, object->object) || block_slots(e, object->object, &length) == nullptr) return false;
    const u64 place = object->bits;
    Value whole = {};
    for (const Frame* frame = e->frame; frame != nullptr && whole.object == 0; frame = frame->caller) {
        if (frame->making.object != object->object) continue;
        if (place < frame->making.bits || place >= frame->making.bits + slot_count(s, frame->making.type, 0)) return false;
        whole = frame->making;
    }
    if (whole.object == 0) {
        whole = *object;
        whole.type = (object->object & kValuePersist) ? s->const_cells.data[(object->object & ~kValuePersist) - 1].type : e->cells->data[object->object - 1].type;
        whole.bits = 0;
    }
    u64 at = 0;
    whole.type = whole_object(s, whole.type, place - whole.bits, canonical(s, object->type) & ~kQualMask, &at);
    if (whole.type == 0) return false;
    whole.bits += at;
    const Type c = canonical_type(s, whole.type);
    const Entity called = {declared_in_class(s, *fn, *inst), *inst};
    Entity last = {};
    bool known = true;
    Temp temp = temp_begin(&s->scratch);
    Array<VTableAt> tables = {};
    tables.init(&s->scratch);
    known = sema_vtables(s, c.a, c.d, &tables);
    for (u32 i = 0; known && i < tables.count; ++i) {
        Array<VSlot> slots = {};
        slots.init(&s->scratch);
        known = sema_vtable_at(s, c.a, c.d, tables.data[i].offset, &slots);
        for (u32 k = 0; known && k < slots.count; ++k) {
            const VSlot& slot = slots.data[k];
            if (slot.kind != kSlotFunction || p->decls.data[slot.decl].name != p->decls.data[called.decl].name) continue;
            bool overrides = slot.decl == called.decl && slot.inst == called.inst;
            if (!overrides) {
                Array<Entity> over = {};
                over.init(&s->scratch);
                bool unknown = false;
                over.push(Entity{slot.decl, slot.inst});
                for (u32 o = 0; o < over.count && o < 64 && !overrides && !unknown; ++o) {
                    const Entity one = over.data[o];  // (each finds the nearest in each base, and those what they override)
                    overrides = one.decl == called.decl && one.inst == called.inst;
                    if (!overrides) find_overridden(s, p->decls.data[one.decl].parent, one.inst, one, &over, &unknown, 0);
                }
                known = overrides || !unknown;
            }
            if (!overrides) continue;
            known = known && (last.decl == 0 || (last.decl == slot.decl && last.inst == slot.inst));
            last = Entity{slot.decl, slot.inst};
        }
    }
    temp_end(temp);
    if (!known || last.decl == 0) return false;
    *object = whole;
    if (last.decl == called.decl && last.inst == called.inst) return p->decls.data[*fn].init != 0;
    *fn_type = decl_type(s, last.decl, last.inst);
    u32 body = last.decl;
    if (p->decls.data[body].init == 0) body = definition_of(s, body, last.inst);
    if (body == 0 || p->decls.data[body].init == 0 || *fn_type == 0 || is_unresolved(s, *fn_type) || !is_constexpr_function(s, body)) return false;
    *fn = body;
    *inst = last.inst;
    return true;
}

// Whether object `v` is a variable of static storage whose contents are not known, or an element of an array of them: of its own class,
// and no base's part of another.
static bool whole_unknown_object(const Sema* s, const Value& v) {
    if (!opaque_variable_block(s, v.object)) return false;
    QualType type = s->const_cells.data[(v.object & ~kValuePersist) - 1].type;
    while (!is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Array) type = canonical_type(s, type).a;
    return ((canonical(s, type) ^ canonical(s, v.type)) & ~kQualMask) == 0;
}

bool run_function(Eval* e, u32 chosen, u32 body_inst, QualType fn_type, Value* args, u32 argc, Value this_value, Value* out, u32 depth) {
    Sema* s = e->s;
    const bool by_name = e->by_name;
    e->by_name = false;
    if (is_record_value(s, this_value) && canonical_type(s, this_value.type).kind == TypeKind::Record && !by_name) {
        if (is_virtual_function(s, chosen, body_inst) && !whole_unknown_object(s, this_value) && !final_overrider(e, &chosen, &body_inst, &fn_type, &this_value)) {
            return fail(e, Why::Call);
        }
    }
    if (keeps_result(e, chosen, fn_type, argc, this_value)) {
        u64 key = function_inst_key(s, chosen, body_inst);
        if (kept_call_result(e, chosen, body_inst, key, out)) return true;
        Value result = {};
        if (!run_function_impl(e, chosen, body_inst, fn_type, args, argc, this_value, &result, depth)) return false;
        keep_call_result(e, chosen, body_inst, key, result);
        *out = result;
        return true;
    }
    return run_function_impl(e, chosen, body_inst, fn_type, args, argc, this_value, out, depth);
}

static bool run_function_impl(Eval* e, u32 chosen, u32 body_inst, QualType fn_type, Value* args, u32 argc, Value this_value, Value* out, u32 depth) {
    Sema* s = e->s;
    const u64 here = UC_STACK_HERE();
    if (s->eval_stack == 0) {
        s->eval_stack = here;
        bool ok = run_function_body(e, chosen, body_inst, fn_type, args, argc, this_value, out, depth);
        s->eval_stack = 0;
        return ok;
    }
    if (s->eval_stack - here > kEvalStackBytes) return fail(e, Why::Call);
    return run_function_body(e, chosen, body_inst, fn_type, args, argc, this_value, out, depth);
}

bool run_function_body(Eval* e, u32 chosen, u32 body_inst, QualType fn_type, Value* args, u32 argc, Value this_value, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Decl fd = p->decls.data[chosen];
    const Value* places = e->arg_places;
    e->arg_places = nullptr;
    // Arguments as the parameters' types hold them.
    const Type ft = canonical_type(s, fn_type);
    u32 converted_args = 0;  // which are objects made here
    for (u32 i = 0; i < argc && i < ft.c; ++i) {
        QualType pt = s->type_lists.data[ft.b + i];
        if (places != nullptr) as_evaluated(s, places[i], &args[i]);
        if (!is_unresolved(s, pt) && args[i].object != 0 && e->cells != nullptr && is_record_value(s, args[i])) {
            // An object of another class, "query(tracked_t())" for a parameter of class
            // outstanding_work_t: the parameter made from it, by its converting constructor.
            const Type ct = canonical_type(s, pt);
            QualType target = canonical(s, ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef ? ct.a : pt) & ~kQualMask;
            QualType given = canonical(s, args[i].type) & ~kQualMask;
            const Type tc = canonical_type(s, target);
            const Type gc = canonical_type(s, given);
            if (tc.kind == TypeKind::Record && gc.kind == TypeKind::Record && target != given) {
                bool derived = false;
                Why why = Why::None;
                if (!is_base_of(s, Entity{tc.a, tc.d}, Entity{gc.a, gc.d}, &derived, &why, 0)) return fail(e, why == Why::None ? Why::Call : why);
                if (!derived) {
                    Value from = args[i];
                    Expr typed = value_expr(s, from);
                    if (!construct(e, target, &from, &typed, 1, &args[i], depth + 1)) return fail(e, Why::Call);
                    if (i < 32) converted_args |= 1u << i;
                }
            }
            continue;
        }
        if (is_unresolved(s, pt) || args[i].object != 0 || args[i].width == 0) continue;
        if (args[i].width == kWidthUnknown) {
            // (A variable's number or pointer: for a reference to it alone.)
            if (places == nullptr || places[i].width != kWidthPlace) return fail(e, Why::Constant);
            continue;
        }
        const Type ct = canonical_type(s, pt);
        QualType target = ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef ? ct.a : pt;
        const TypeKind given_kind = args[i].type != 0 ? canonical_type(s, args[i].type).kind : TypeKind::Builtin;
        if (canonical_type(s, target).kind == TypeKind::Record && (given_kind == TypeKind::Builtin || given_kind == TypeKind::Enum)) {
            // A number for a parameter of a class, "x + 1" for "const _Base128&": the object
            // its converting constructor makes of it.
            if (e->cells == nullptr) return fail(e, Why::Call);
            Value from = args[i];
            Expr typed = value_expr(s, from);
            if (!construct(e, canonical(s, target) & ~kQualMask, &from, &typed, 1, &args[i], depth + 1)) return fail(e, Why::Call);
            continue;
        }
        if (given_kind == TypeKind::Closure) continue;  // (a lambda: its closure, which is all it holds)
        // (nullptr for a pointer stays the null pointer it is.)
        if (ct.kind == TypeKind::Pointer && args[i].type != 0 && canonical_type(s, args[i].type).kind == TypeKind::Builtin &&
            canonical_type(s, args[i].type).builtin == Builtin::NullPtr) {
            continue;
        }
        // (Nor does a null pointer of a pointer type: "(T*)nullptr" for "T*".)
        if (ct.kind == TypeKind::Pointer && args[i].object == 0 && args[i].bits == 0 && args[i].type != 0 && canonical_type(s, args[i].type).kind == TypeKind::Pointer) {
            continue;
        }
        Value converted = {};
        if (!scalar_value(e, args[i], kNodeUnknown, target, false, &converted, depth + 1)) return fail(e, Why::Call);
        args[i] = converted;
    }
    Temp temp = temp_begin(&s->scratch);
    Frame frame = {};
    frame.cap = 64;
    frame.decls = push_array<u32>(&s->scratch, frame.cap);
    frame.values = push_array<Value>(&s->scratch, frame.cap);
    frame.own = push_array_zero<u32>(&s->scratch, frame.cap);
    for (u32 c = fd.first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind != DeclKind::Param || foreign_param(p, c) || frame.count >= argc) continue;
        // (A parameter pack, the last: the rest of the arguments, an entry for each.)
        u32 taken = (p->decls.data[c].flags & kDeclPack) ? argc - frame.count : 1;
        for (u32 k = 0; k < taken && frame.count < frame.cap; ++k) {
            frame.decls[frame.count] = c;
            const u32 at = frame.count;
            frame.values[at] = at < ft.c ? as_named(s, s->type_lists.data[ft.b + at], args[at]) : args[at];
            if (places != nullptr && places[at].width == kWidthPlace) frame.values[at] = places[at];
            if (at < ft.c && holds_own_value(s, s->type_lists.data[ft.b + at])) frame.own[at] = c;
            ++frame.count;
        }
    }
    frame_enter(&frame, e->frame);
    // The local arrays: one store for the outermost call and those it makes, so that a pointer
    // into an array can be passed down.
    Cells own = {};
    Cells* cells = e->cells;
    if (cells == nullptr) {
        cells_make(&own, &s->scratch, eval_cells(s));
        cells = &own;
    }
    u32 cells_before = cells->count;
    const u32 living = cells->living_count;
    frame.living = e->cells != nullptr && e->frame != nullptr ? e->frame->living : 0;
    Eval inner = {s, Env{body_inst, chosen}, Why::None, &frame, e->calls + 1, cells, this_value};
    frame.returned_place = e->returned_place;
    e->returned_place = nullptr;
    bool owned = true;
    for (u32 i = 0; owned && i < frame.count && i < ft.c; ++i) {
        const bool as_given = places != nullptr && i < 32 && !(converted_args & (1u << i));
        owned = own_parameter(&inner, s->type_lists.data[ft.b + i], &frame.values[i], as_given ? category_given(places[i]) : u8{kPrvalue}, depth + 1);
    }
    if (!owned) {
        cells_cut(cells, cells_before);
        temp_end(temp);
        return fail(e, Why::Call);
    }
    frame.living = cells->living_count;
    Value result = {};
    // (The body's own depth counted from 0: how deep the calls go is the stack's to say.)
    (void)depth;
    Flow flow = exec(&inner, fd.init, &result, 0);
    // (A function that gives nothing may end without a return.)
    bool gives_void = !is_unresolved(s, ft.a) && canonical_type(s, ft.a).kind == TypeKind::Builtin && canonical_type(s, ft.a).builtin == Builtin::Void;
    if (flow == Flow::Next && gives_void) flow = Flow::Return;
    if (flow == Flow::Return && !end_objects(&inner, living, false, 0)) flow = Flow::Fail;
    for (u32 i = 0; flow == Flow::Return && i < argc && i < ft.c && i < frame.count; ++i) {
        if (writes_through(s, s->type_lists.data[ft.b + i]) && frame.values[i].width != kWidthPlace) args[i] = frame.values[i];
    }
    // This call's arrays are gone; an object it returns is moved down to where they started.
    bool kept = flow == Flow::Return && keep_result(&inner, &result, cells_before) && (e->cells != nullptr || all_deleted(&inner, result));
    if (!kept) cells_cut(cells, cells_before);
    temp_end(temp);
    if (flow != Flow::Return) return call_failed(e, inner);
    if (!kept || cells->spoiled) return fail(e, Why::Call);
    // As the return type holds it. (A reference returned, "const T& Max(const T&, const T&)",
    // is read: its value is what a constant needs of it.)
    if (result.object == 0 && result.width != kWidthUnknown && !is_unresolved(s, ft.a) && !gives_void) {
        const Type rc = canonical_type(s, ft.a);
        QualType held = rc.kind == TypeKind::LValueRef || rc.kind == TypeKind::RValueRef ? rc.a : ft.a;
        // ("return nullptr;" for a pointer, or the null pointer another call gave: zero.)
        bool null = canonical_type(s, held).kind == TypeKind::Pointer && result.bits == 0 &&
                    (result.type == 0 || canonical_type(s, result.type).kind == TypeKind::Pointer ||
                     (canonical_type(s, result.type).kind == TypeKind::Builtin && canonical_type(s, result.type).builtin == Builtin::NullPtr));
        bool ok = null;
        Value converted = null ? make_value(0, 64, true) : convert_to(s, result, held, &ok);
        if (!ok) return fail(e, Why::Call);
        result = converted;
    }
    if (result.object != 0 && result.type == 0 && !is_unresolved(s, ft.a)) {
        // (An array returned by reference, "T&& Forward(T& a)" of one, or a pointer into one:
        // of the type returned, which a constructor given it is chosen by.)
        const Type rc = canonical_type(s, ft.a);
        QualType held = rc.kind == TypeKind::LValueRef || rc.kind == TypeKind::RValueRef ? rc.a : ft.a;
        TypeKind kind = !is_unresolved(s, held) ? canonical_type(s, held).kind : TypeKind::None;
        if (kind == TypeKind::Array || kind == TypeKind::Pointer) result.type = canonical(s, held) & ~kQualMask;
    }
    if (result.object != 0) result = opaque_as(s, ft.a, result);
    *out = result;
    return true;
}

static bool assign_named(Eval* e, QualType cls, const Value& to, const Value& from, u32 node, u32 fn, u32 inst, u32 depth);

// Whether what is evaluated for `of` has no "this" to call a member function on: in a class's
// own arguments (a partial specialization's), outside every function, or in a function that is
// not a member or is a static one.
static bool no_this_here(Sema* s, u32 of) {
    const Parser* p = s->p;
    if (of == 0) return true;
    const Decl& d = p->decls.data[of];
    // (A concept's definition, "requires { typename C<T::size()>; }", has no object either.)
    if (d.kind == DeclKind::Class || d.kind == DeclKind::ClassTemplate || d.kind == DeclKind::Concept) return true;
    // (Nor have a variable's or an alias's template and what a specialization of it requires.)
    if (d.kind == DeclKind::VarTemplate || d.kind == DeclKind::AliasTemplate) return true;
    if (d.kind == DeclKind::Var) return !(d.flags & kDeclLocal);
    if (d.kind != DeclKind::Function) return false;
    if (p->scopes.data[d.scope].kind != ScopeKind::Class || (d.flags & kDeclFriend)) return p->scopes.data[d.scope].kind == ScopeKind::Namespace;
    return is_static_member(s, of);
}

// "__builtin_is_constant_evaluated()" (std::is_constant_evaluated, MSVC's
// _Is_constant_evaluated), which is true here. (These helpers keep eval_call_in's frame, which
// every call made in a constant's evaluation has on the stack, from growing.)
static bool is_constant_evaluated_call(const Sema* s, const Node& callee) {
    if (callee.kind != NodeKind::Name || callee.ref != 0 || (callee.extra != 0 && callee.extra != callee.tok)) return false;
    const PpToken& word = tok_at(s, callee.tok);
    Str text = word.kind == Tok::Identifier ? ident_text(s, word.ident) : Str{};
    return text.len == 31 && std::memcmp(text.data, "__builtin_is_constant_evaluated", 31) == 0;
}

bool string_of_text(Eval* e, Str text, Value* out);

// "__builtin_strlen(p)", "__builtin_wcslen(p)", "__builtin_u8strlen(p)" (std::char_traits'
// length() in MSVC's library, as it is constant evaluated): how many elements from p to the
// zero that ends them, of a string the evaluator holds. 1 if it is worked out, -1 if not, 0 for
// a call that is none of them.
static int string_length_call(Eval* e, const Node& callee, u32 first_arg, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (callee.kind != NodeKind::Name || callee.ref != 0 || (callee.extra != 0 && callee.extra != callee.tok)) return 0;
    const PpToken& word = tok_at(s, callee.tok);
    Str text = word.kind == Tok::Identifier ? ident_text(s, word.ident) : Str{};
    if (!str_eq(text, str_lit("__builtin_strlen")) && !str_eq(text, str_lit("__builtin_wcslen")) && !str_eq(text, str_lit("__builtin_u8strlen"))) return 0;
    if (first_arg == 0 || p->nodes.data[first_arg].next != 0) return -1;
    Value at = {};
    if (!eval(e, first_arg, &at, depth + 1) || at.object == 0) return -1;
    u64 length = 0;
    const Value* slots = block_slots(e, at.object, &length);
    if (slots == nullptr) return -1;
    for (u64 i = at.bits; i < length; ++i) {
        if (slots[i].object != 0) return -1;
        if (slots[i].bits == 0) {
            *out = make_value(i - at.bits, 64, true);
            out->type = type_builtin(s, Builtin::ULongLong);
            return 1;
        }
    }
    return -1;  // (no zero: past its end)
}

// "__builtin_memcpy(d, s, n)" and "__builtin_memmove(d, s, n)" (std::char_traits' copy() and
// move() in MSVC's library, as they are constant evaluated): n bytes of elements of scalar type
// from one array the evaluator holds to another, d as the result. 1 if done, -1 if not, 0 for a
// call that is neither.
static int copy_bytes_call(Eval* e, const Node& callee, u32 first_arg, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (callee.kind != NodeKind::Name || callee.ref != 0 || (callee.extra != 0 && callee.extra != callee.tok)) return 0;
    const PpToken& word = tok_at(s, callee.tok);
    Str text = word.kind == Tok::Identifier ? ident_text(s, word.ident) : Str{};
    if (!str_eq(text, str_lit("__builtin_memcpy")) && !str_eq(text, str_lit("__builtin_memmove"))) return 0;
    u32 from_node = first_arg != 0 ? p->nodes.data[first_arg].next : 0;
    u32 count_node = from_node != 0 ? p->nodes.data[from_node].next : 0;
    if (count_node == 0 || p->nodes.data[count_node].next != 0) return -1;
    Value to = {};
    Value from = {};
    Value bytes = {};
    if (!eval(e, first_arg, &to, depth + 1) || !eval(e, from_node, &from, depth + 1) || !eval(e, count_node, &bytes, depth + 1)) return -1;
    if (to.object == 0 || from.object == 0 || is_record_value(s, to) || is_record_value(s, from) || bytes.object != 0) return -1;
    // (Each slot an element, of the type the destination points to.)
    // (Or an array itself, "__builtin_memcpy(a, r, N)" of a member a[N].)
    QualType pointer = expression_type(e, first_arg, depth + 1);
    if (pointer == 0 || is_unresolved(s, pointer)) return -1;
    Type pointed = canonical_type(s, pointer);
    if (pointed.kind == TypeKind::LValueRef || pointed.kind == TypeKind::RValueRef) pointed = canonical_type(s, pointed.a);
    if (pointed.kind != TypeKind::Pointer && pointed.kind != TypeKind::Array) return -1;
    QualType element = canonical(s, pointed.a) & ~kQualMask;
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    if (!sema_size_align(s, element, &size, &align, &why) || size == 0 || bytes.bits % size != 0 || slot_count(s, element, 0) != 1) return -1;
    u64 count = bytes.bits / size;
    u64 to_length = 0;
    u64 from_length = 0;
    Value* target = block_slots(e, to.object, &to_length);
    const Value* source = block_slots(e, from.object, &from_length);
    if (target == nullptr || source == nullptr || to.bits + count > to_length || from.bits + count > from_length) return -1;
    if (count != 0 && is_persistent_slot(s, target)) return -1;  // (a constant's object)
    if (count > 0x100000) return -1;
    note_write(e, target);
    // (memmove's overlap: copied through scratch.)
    Temp temp = temp_begin(&s->scratch);
    Value* held = push_array<Value>(&s->scratch, count + 1);
    for (u64 i = 0; i < count; ++i) held[i] = source[from.bits + i];
    for (u64 i = 0; i < count; ++i) target[to.bits + i] = held[i];
    temp_end(temp);
    *out = to;
    return 1;
}

// "__builtin_expect(x, c)" and "__builtin_expect_with_probability(x, c, p)" (Unreal's
// LIKELY/UNLIKELY, in "check(expr)" of a constexpr constructor, TArrayView's): the value of x.
// 1 if it is worked out, -1 if not, 0 for a call that is neither.
static int expect_call(Eval* e, const Node& callee, u32 first_arg, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (callee.kind != NodeKind::Name || callee.ref != 0 || (callee.extra != 0 && callee.extra != callee.tok)) return 0;
    const PpToken& word = tok_at(s, callee.tok);
    Str text = word.kind == Tok::Identifier ? ident_text(s, word.ident) : Str{};
    if (!str_eq(text, str_lit("__builtin_expect")) && !str_eq(text, str_lit("__builtin_expect_with_probability"))) return 0;
    if (first_arg == 0 || p->nodes.data[first_arg].next == 0) return -1;
    Value hint = {};
    if (!eval(e, p->nodes.data[first_arg].next, &hint, depth + 1) || !eval(e, first_arg, out, depth + 1) || out->object != 0) return -1;
    // (Of type long, as declared: "long __builtin_expect(long, long)".)
    bool ok = false;
    *out = convert_to(s, *out, type_builtin(s, Builtin::Long), &ok);
    return ok ? 1 : -1;
}

// "__builtin_constant_p(x)": 1 where x is a constant the evaluator knows, else 0, as the code
// generator has it (a string literal is one; a variable that is not const is not, whatever it
// starts with). Not evaluated for its effects. 1 if it is worked out, -1 if not, 0 for a call
// that is not it.
static int constant_p_call(Eval* e, const Node& callee, u32 first_arg, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (callee.kind != NodeKind::Name || callee.ref != 0 || (callee.extra != 0 && callee.extra != callee.tok)) return 0;
    const PpToken& word = tok_at(s, callee.tok);
    if (word.kind != Tok::Identifier || !str_eq(ident_text(s, word.ident), str_lit("__builtin_constant_p"))) return 0;
    if (first_arg == 0 || p->nodes.data[first_arg].next != 0) return -1;
    u32 inner = first_arg;
    while (inner != 0 && p->nodes.data[inner].kind == NodeKind::Paren) inner = p->nodes.data[inner].first;
    bool known = inner != 0 && p->nodes.data[inner].kind == NodeKind::String;
    if (!known && !names_changing(s, first_arg, 0, e->frame != nullptr)) {
        Why before = e->why;
        u8 never = e->never;
        Value value = {};
        known = eval(e, first_arg, &value, depth + 1) && value.object == 0;
        e->why = before;
        e->never = never;
    }
    *out = int_value(known ? 1 : 0);
    return 1;
}

// "__atomic_always_lock_free(size, pointer)": whether an atomic of that many bytes there never takes a lock, as
// clang-cl answers for x64 without cx16: 1, 2, 4 or 8 bytes, at a null pointer (naturally aligned) or one whose
// type says it is aligned that far. The pointer is not evaluated. 1 if it is worked out, -1 if not, 0 for a call
// that is not it.
static int lock_free_call(Eval* e, const Node& callee, u32 first_arg, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (callee.kind != NodeKind::Name || callee.ref != 0 || (callee.extra != 0 && callee.extra != callee.tok)) return 0;
    const PpToken& word = tok_at(s, callee.tok);
    if (word.kind != Tok::Identifier || !str_eq(ident_text(s, word.ident), str_lit("__atomic_always_lock_free"))) return 0;
    const u32 pointer = first_arg != 0 ? p->nodes.data[first_arg].next : 0;
    if (pointer == 0 || p->nodes.data[pointer].next != 0) return -1;
    Value size = {};
    if (!eval(e, first_arg, &size, depth + 1)) return -1;
    bool free = size.bits == 1 || size.bits == 2 || size.bits == 4 || size.bits == 8;
    bool invalid = false;
    QualType of = unevaluated_type(s, pointer, e->env, &invalid);
    if (of == 0 || invalid || is_unresolved(s, of)) return -1;
    if (free && size.bits != 1) {
        Type c = canonical_type(s, of);
        if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) c = canonical_type(s, c.a);
        if (c.kind == TypeKind::Pointer || c.kind == TypeKind::Array) {
            u64 bytes = 0;
            u32 align = 0;
            Why why = Why::None;
            free = sema_size_align(s, c.a, &bytes, &align, &why) && align >= size.bits;
            if (!free && c.kind == TypeKind::Pointer) {  // ("(void*)4": the address says how far it is aligned)
                const Node& cast = p->nodes.data[pointer];
                const u32 address = (cast.kind == NodeKind::CStyleCast || cast.kind == NodeKind::NamedCast) ? cast.last : pointer;
                Value at = {};
                free = eval(e, address, &at, depth + 1) && at.object == 0 && (at.bits & (size.bits - 1)) == 0;
            }
        } else {
            Value at = {};  // (an integer or nullptr, which is null or says how far it is aligned)
            free = eval(e, pointer, &at, depth + 1) && at.object == 0 && (at.bits & (size.bits - 1)) == 0;
        }
    }
    *out = int_value(free ? 1 : 0);
    return 1;
}

// "__builtin_classify_type(x)": the class GCC gives x's type, as clang numbers them: 1 an integer
// (a char too, and in C an enum), 3 an enum of C++, 4 a bool, 5 a pointer (an array or a
// function decays to one), 8 a floating number, 9 a complex one, 12 a struct or class, 13 a
// union, 19 a vector. x is not evaluated. 1 if it is worked out, -1 if not, 0 for a call that is
// not it.
static int classify_type_call(Eval* e, const Node& callee, u32 first_arg, Value* out) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (callee.kind != NodeKind::Name || callee.ref != 0 || (callee.extra != 0 && callee.extra != callee.tok)) return 0;
    const PpToken& word = tok_at(s, callee.tok);
    if (word.kind != Tok::Identifier || !str_eq(ident_text(s, word.ident), str_lit("__builtin_classify_type"))) return 0;
    if (first_arg == 0 || p->nodes.data[first_arg].next != 0) return -1;
    bool invalid = false;
    QualType of = unevaluated_type(s, first_arg, e->env, &invalid);
    if (of == 0 || invalid || is_unresolved(s, of)) return -1;
    Type c = canonical_type(s, of);
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) c = canonical_type(s, c.a);
    i64 value = -1;
    switch (c.kind) {
        case TypeKind::Builtin:
            if (c.builtin == Builtin::Void) value = 0;
            else if (c.builtin == Builtin::Bool) value = 4;
            else if (c.builtin == Builtin::NullPtr) value = 5;
            else if (builtin_is_integer(c.builtin)) value = 1;
            else value = 8;
            break;
        case TypeKind::Enum: value = p->lang_c ? 1 : 3; break;
        case TypeKind::Pointer:
        case TypeKind::Array:
        case TypeKind::Function: value = 5; break;
        case TypeKind::MemberPointer: value = canonical_type(s, c.a).kind == TypeKind::Function ? 11 : 7; break;
        case TypeKind::Complex: value = 9; break;
        case TypeKind::Vector: value = 19; break;
        case TypeKind::Record: {
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
            if (layout == nullptr) return -1;
            value = (layout->flags & kLayoutUnion) ? 13 : 12;
            break;
        }
        default: return -1;
    }
    *out = int_value(value);
    return 1;
}

// Whether C takes types `a` and `b` (canonical) for compatible (C11 6.2.7): the same type, an enum
// and the integer type it is stored as, arrays of compatible elements one of which has no bound
// or both the same, or pointers to compatible types of the same qualifiers.
static bool types_compatible(Sema* s, QualType a, QualType b, u32 depth) {
    if (a == b) return true;
    if (depth > 16 || qt_quals(a) != qt_quals(b)) return false;
    const Type ca = canonical_type(s, a);
    const Type cb = canonical_type(s, b);
    if (ca.kind == TypeKind::Enum || cb.kind == TypeKind::Enum) {
        const Type& en = ca.kind == TypeKind::Enum ? ca : cb;
        const Type& other = ca.kind == TypeKind::Enum ? cb : ca;
        if (other.kind != TypeKind::Builtin) return false;
        u32 def = enum_definition_in(s, en.a, en.d);
        QualType under = expr_decl_type(s, def != 0 ? def : en.a, en.d);
        return under != 0 && !is_unresolved(s, under) && canonical_type(s, under).kind == TypeKind::Builtin && canonical_type(s, under).builtin == other.builtin;
    }
    if (ca.kind != cb.kind) return false;
    if (ca.kind == TypeKind::Pointer) return types_compatible(s, canonical(s, ca.a), canonical(s, cb.a), depth + 1);
    if (ca.kind == TypeKind::Array) {
        bool bounds = (ca.flags & kTypeIncomplete) || (cb.flags & kTypeIncomplete) || ca.b == cb.b;
        return bounds && types_compatible(s, canonical(s, ca.a), canonical(s, cb.a), depth + 1);
    }
    return false;
}

// The one member of a class that has no bases and one field, a number or an enum
// (std::strong_ordering's "signed char _Value"): its type. 0 for any other.
static QualType lone_number_field(Sema* s, QualType record) {
    const Type c = canonical_type(s, record);
    Why why = Why::None;
    const RecordLayout* layout = c.kind == TypeKind::Record ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || layout->base_count != 0 || layout->field_count != 1 || (layout->flags & kLayoutUnion)) return 0;
    u32 field = s->field_decls.data[layout->first_field];
    QualType type = s->p->decls.data[field].kind == DeclKind::Field ? decl_type(s, field, layout->inst) : 0;
    if (type == 0 || is_unresolved(s, type)) return 0;
    const TypeKind kind = canonical_type(s, type).kind;
    return kind == TypeKind::Builtin || kind == TypeKind::Enum ? type : 0;
}

// Whether no constant expression may read an object of type `type` as bytes, or make one of them: a union, a pointer,
// a reference or something volatile, or a class or array that holds one ([bit.cast]/3).
static bool no_constant_bytes(Sema* s, QualType type, u32 depth) {
    if (type == 0 || depth > 16 || is_unresolved(s, type)) return false;
    if (qt_quals(canonical(s, type)) & kQualVolatile) return true;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Pointer || c.kind == TypeKind::MemberPointer || c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) return true;
    if (c.kind == TypeKind::Array) return no_constant_bytes(s, c.a, depth + 1);
    if (c.kind != TypeKind::Record) return false;
    const Parser* p = s->p;
    if (p->decls.data[c.a].flags & kDeclUnion) return true;
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    if (layout == nullptr) return false;
    // (Copied: a layout asked for below may move the list.)
    const RecordLayout l = *layout;
    for (u32 i = 0; i < l.base_count; ++i) {
        if (no_constant_bytes(s, type_record(s, s->bases.data[l.first_base + i].decl, s->bases.data[l.first_base + i].inst), depth + 1)) return true;
    }
    for (u32 i = 0; i < l.field_count; ++i) {
        if (no_constant_bytes(s, decl_type(s, s->field_decls.data[l.first_field + i], l.inst), depth + 1)) return true;
    }
    return false;
}

// "__builtin_bit_cast(T, x)" (std::bit_cast; MSVC's _Bit_cast, which makes strong_ordering's
// constants of its enums): the bytes of x read as a T. Of numbers and enums, and of classes
// whose one member is such, of one size each side.
static bool eval_bit_cast(Eval* e, const Node& n, Value* out, u32 depth) {
    Sema* s = e->s;
    if (n.first == 0) return fail(e, Why::Constant);
    const Node& tn = s->p->nodes.data[n.first];
    QualType to = read_type_id(s, tn.tok, tn.extra, e->env);
    if (to == 0) return fail(e, Why::Constant);
    if (is_unresolved(s, to)) return fail(e, unresolved_why(s, to));
    to = canonical(s, to) & ~kQualMask;
    bool invalid = false;
    QualType from_type = tn.next != 0 ? unevaluated_type(s, tn.next, e->env, &invalid) : 0;
    if (from_type == 0 || invalid || is_unresolved(s, from_type)) return fail(e, Why::Constant);
    if (no_constant_bytes(s, to, 0) || no_constant_bytes(s, from_type, 0)) return not_constant(e);
    from_type = canonical(s, from_type) & ~kQualMask;
    u64 to_size = 0;
    u64 from_size = 0;
    u32 align = 0;
    Why why = Why::None;
    if (!sema_size_align(s, to, &to_size, &align, &why) || !sema_size_align(s, from_type, &from_size, &align, &why) || to_size != from_size || to_size > 8 || to_size == 0) {
        return fail(e, Why::Constant);
    }
    Value from = {};
    if (!eval(e, tn.next, &from, depth + 1)) return false;
    // The number x is, or holds as its one member, and that number's type.
    QualType number_type = from_type;
    if (canonical_type(s, from_type).kind == TypeKind::Record) {
        number_type = lone_number_field(s, from_type);
        u64 have = 0;
        const Value* cells = number_type != 0 && is_record_value(s, from) ? block_slots(e, from.object, &have) : nullptr;
        if (cells == nullptr || from.bits >= have) return fail(e, Why::Constant);
        from = cells[from.bits];
    }
    const Type nc = number_type != 0 ? canonical_type(s, number_type) : Type{};
    if (!(nc.kind == TypeKind::Enum || nc.kind == TypeKind::Builtin) || (from.object != 0)) return fail(e, Why::Constant);
    u64 bytes = from.bits;
    if (is_floating(s, from)) {
        double d = as_double(from);
        if (to_size == 4) {
            float f = static_cast<float>(d);
            u32 b32 = 0;
            std::memcpy(&b32, &f, sizeof(b32));
            bytes = b32;
        }
    }
    if (to_size < 8) bytes &= (u64{1} << (to_size * 8)) - 1;
    // Read as T: a number of T's type, or a class's one member.
    QualType target = to;
    bool record = canonical_type(s, to).kind == TypeKind::Record;
    if (record) target = lone_number_field(s, to);
    const Type tc = target != 0 ? canonical_type(s, target) : Type{};
    if (!(tc.kind == TypeKind::Enum || tc.kind == TypeKind::Builtin)) return fail(e, Why::Constant);
    Value made = {};
    if (is_floating_type(s, target)) {
        double d = 0;
        if (to_size == 4) {
            float f = 0;
            u32 b32 = static_cast<u32>(bytes);
            std::memcpy(&f, &b32, sizeof(f));
            d = static_cast<double>(f);
        } else {
            std::memcpy(&d, &bytes, sizeof(d));
        }
        made = floating_value(s, d, target);
    } else {
        bool ok = false;
        made = convert_to(s, make_value(bytes, 64, true), target, &ok);
        if (!ok) return fail(e, Why::Constant);
    }
    if (!record) {
        *out = made;
        return true;
    }
    u64 have = 0;
    Value* cells = new_block(e, to, 1, out) ? block_slots(e, out->object, &have) : nullptr;
    if (cells == nullptr || have == 0) return fail(e, Why::Call);
    cells[0] = made;
    return true;
}

// "__builtin_choose_expr(c, a, b)" at `node`: the operand its constant condition chooses.
static bool eval_chosen(Eval* e, u32 node, Value* out, u32 depth) {
    u32 chosen = chosen_operand(e->s, node, e->env);
    return chosen != 0 ? eval(e, chosen, out, depth + 1) : fail(e, Why::Constant);
}

// Whether GNU C takes `type` for one byte where its size is asked: void, or a function.
static bool unit_sized(Sema* s, QualType type) {
    const Type& c = canonical_type(s, type);
    return (c.kind == TypeKind::Builtin && c.builtin == Builtin::Void) || c.kind == TypeKind::Function;
}

// `type` without the qualifiers of an array's elements, which GNU C's comparison of types passes over with the type's own.
static QualType without_element_qualifiers(Sema* s, QualType type, u32 depth) {
    const QualType own = canonical(s, type) & ~kQualMask;
    const Type c = canonical_type(s, own);
    if (c.kind != TypeKind::Array || depth > 16) return own;
    return canonical(s, type_array(s, without_element_qualifiers(s, c.a, depth + 1), c.b, (c.flags & kTypeIncomplete) != 0));
}

// "__builtin_types_compatible_p(T, U)" whose types start at `first`: 1 if C takes the two
// types for compatible, their own qualifiers aside. (Apart from eval, whose frame every level
// of an evaluation keeps.)
static bool types_compatible_value(Eval* e, u32 first, Value* out) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 second = first != 0 ? p->nodes.data[first].next : 0;
    if (second == 0 || p->nodes.data[first].kind != NodeKind::Type || p->nodes.data[second].kind != NodeKind::Type) return fail(e, Why::Constant);
    QualType a = read_type_id(s, p->nodes.data[first].tok, p->nodes.data[first].extra, e->env);
    QualType b = read_type_id(s, p->nodes.data[second].tok, p->nodes.data[second].extra, e->env);
    if (a == 0 || b == 0 || is_unresolved(s, a) || is_unresolved(s, b)) return fail(e, Why::Constant);
    *out = int_value(types_compatible(s, without_element_qualifiers(s, a, 0), without_element_qualifiers(s, b, 0), 0) ? 1 : 0);
    return true;
}

// The alignment GNU's "__alignof__(x)" takes from the declarations of the variable or function x
// names, "__attribute__((aligned(256)))" (any of them may say so: "void f(void)
// __attribute__((aligned(256)));" before its definition), where its type's is `align`; that where x names none.
// Of a data member also no more than its place in the class gives it, 1 in a packed one.
static u32 declared_align_of(Eval* e, u32 operand, u32 align) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 inner = operand;
    while (inner != 0 && p->nodes.data[inner].kind == NodeKind::Paren) inner = p->nodes.data[inner].first;
    u32 inst = 0;
    if (const u32 field = inner != 0 ? unevaluated_member(s, inner, e->env, &inst) : 0; field != 0) {
        align = max_of(align, sema_decl_align(s, field, inst));
        const u32 owner = p->scopes.data[p->decls.data[field].scope].owner;
        Why why = Why::None;
        const RecordLayout* layout = owner != 0 ? sema_type_layout(s, type_record(s, tag_key(s, owner), inst), &why) : nullptr;
        for (u32 i = 0; layout != nullptr && i < layout->field_count; ++i) {
            if (s->field_decls.data[layout->first_field + i] != field) continue;
            const u64 at = s->field_offsets.data[layout->first_field + i] / 8;
            u64 place = layout->align;
            if (at != 0 && (at & (~at + 1)) < place) place = at & (~at + 1);
            return min_of(align, static_cast<u32>(place));
        }
        return align;
    }
    u32 named = inner != 0 && p->nodes.data[inner].kind == NodeKind::Name ? p->nodes.data[inner].ref : 0;
    if (named == 0 || (p->decls.data[named].kind != DeclKind::Var && p->decls.data[named].kind != DeclKind::Function)) return align;
    u32 all[16] = {};
    u32 count = sema_redeclarations(s, named, all, 16);
    align = max_of(align, sema_decl_align(s, named, e->env.inst));
    for (u32 i = 0; i < count; ++i) align = max_of(align, sema_decl_align(s, all[i], e->env.inst));
    return align;
}

}  // namespace

// Whether expression `node` names a variable or parameter that is not const, or calls,
// assigns or increments: what __builtin_constant_p does not take for a constant. (`in_call`:
// in a call being evaluated, whose parameters and variables have values.)
bool names_changing(Sema* s, u32 node, u32 depth, bool in_call) {
    const Parser* p = s->p;
    if (node == 0) return false;
    if (depth > 64) return true;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Assign || n.kind == NodeKind::Postfix) return true;
    if (n.kind == NodeKind::Call) {
        // (One of a constexpr function by its name has a value where its arguments do.)
        const Node& callee = p->nodes.data[n.first];
        u32 named = callee.kind == NodeKind::Name ? callee.ref : 0;
        for (u32 steps = 0; named != 0 && steps < 4 && p->decls.data[named].kind == DeclKind::UsingDecl; ++steps) named = p->decls.data[named].target;
        const DeclKind kind = named != 0 ? p->decls.data[named].kind : DeclKind::None;
        const u32 fn = kind == DeclKind::Function ? named : kind == DeclKind::FunctionTemplate ? p->decls.data[named].target : 0;
        if (fn == 0 || !is_constexpr_function(s, fn)) return true;
    }
    if (n.kind == NodeKind::Unary && (tok_at(s, n.tok).kind == Tok::PlusPlus || tok_at(s, n.tok).kind == Tok::MinusMinus)) return true;
    if (n.kind == NodeKind::Name && n.ref != 0 && !in_call) {
        const Decl& d = p->decls.data[n.ref];
        if (d.kind == DeclKind::Param) return true;
        if (d.kind == DeclKind::Var) {
            QualType type = decl_type(s, n.ref, 0);
            if (type == 0 || !(qt_quals(canonical(s, type)) & kQualConst)) return true;
        }
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (names_changing(s, child, depth + 1, in_call)) return true;
    }
    return false;
}

u32 generic_association(Sema* s, u32 node, QualType control, Env env) {
    const Parser* p = s->p;
    u32 first = p->nodes.data[node].first;
    if (first != 0 && p->nodes.data[first].kind == NodeKind::Type) {
        // (clang's "_Generic(const int, ...)": the type as it is written.)
        control = read_type_id(s, p->nodes.data[first].tok, p->nodes.data[first].extra, env);
        if (is_unresolved(s, control)) return 0;
    }
    if (control == 0 || first == 0) return 0;
    control = canonical(s, control);
    u32 fallback = 0;
    for (u32 a = p->nodes.data[first].next; a != 0;) {
        const Node& association = p->nodes.data[a];
        u32 value = association.next;
        if (value == 0) return 0;
        if (association.kind == NodeKind::None) {
            fallback = value;
        } else if (association.kind == NodeKind::Type) {
            QualType type = read_type_id(s, association.tok, association.extra, env);
            if (type != 0 && !is_unresolved(s, type) && types_compatible(s, control, canonical(s, type), 0)) return value;
        }
        a = p->nodes.data[value].next;
    }
    return fallback;
}

u32 chosen_operand(Sema* s, u32 node, Env env) {
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (kw_at(s, n.tok) == Kw::generic_) return n.first != 0 ? generic_association(s, node, p->nodes.data[n.first].kind == NodeKind::Type ? 0 : generic_control_type(s, n.first, env), env) : 0;
    u32 condition = n.first;
    u32 yes = condition != 0 ? p->nodes.data[condition].next : 0;
    u32 no = yes != 0 ? p->nodes.data[yes].next : 0;
    if (no == 0 || p->nodes.data[no].next != 0) return 0;
    Value v = {};
    Why why = Why::None;
    if (!eval_node(s, condition, env, &v, &why) || v.object != 0) return 0;
    return v.bits != 0 ? yes : no;
}

bool nan_payload(Str quoted, bool f32, u64* payload) {
    if (quoted.len < 2 || quoted.data[0] != '"' || quoted.data[quoted.len - 1] != '"') return false;
    const char* c = quoted.data + 1;
    u64 len = quoted.len - 2;
    u64 base = 10;
    u64 i = 0;
    if (len >= 2 && c[0] == '0' && (c[1] == 'x' || c[1] == 'X')) {
        base = 16;
        i = 2;
        if (len == 2) return false;
    } else if (len >= 1 && c[0] == '0') {
        base = 8;
    }
    u64 value = 0;
    for (; i < len; ++i) {
        char ch = c[i];
        u64 digit = ch >= '0' && ch <= '9' ? static_cast<u64>(ch - '0') : ch >= 'a' && ch <= 'f' ? static_cast<u64>(ch - 'a' + 10) : ch >= 'A' && ch <= 'F' ? static_cast<u64>(ch - 'A' + 10) : 99;
        if (digit >= base) return false;
        value = value * base + digit;
        if (value >= (1ull << 51)) return false;
    }
    if (f32 && value >= (1ull << 22)) return false;
    *payload = value;
    return true;
}

bool quiet_nan_bits(Str quoted, bool f32, u64* bits) {
    u64 payload = 0;
    if (!nan_payload(quoted, f32, &payload)) return false;
    *bits = 0x7FF8000000000000ull | (f32 ? payload << 29 : payload);
    return true;
}

namespace {

// "__builtin_isnan(x)", "__builtin_signbit(x)", "__builtin_fpclassify(...)", "__builtin_isless(a, b)"
// and "__builtin_abs(n)", which clang folds. 1, -1 and 0 as floating_builtin_call says.
static int number_test_builtin_call(Eval* e, Str text, u32 first_arg, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    enum Test : u32 { None, IsNan, IsInf, IsFinite, IsNormal, SignBit, Classify, Greater, GreaterEqual, Less, LessEqual, LessGreater, Unordered, Abs };
    struct Named {
        const char* name;
        Test test;
        u32 count;
    };
    static constexpr Named kNamed[] = {
        {"__builtin_isnan", IsNan, 1},          {"__builtin_isinf", IsInf, 1},                 {"__builtin_isfinite", IsFinite, 1},
        {"__builtin_isnormal", IsNormal, 1},    {"__builtin_signbit", SignBit, 1},             {"__builtin_signbitf", SignBit, 1},
        {"__builtin_signbitl", SignBit, 1},     {"__builtin_fpclassify", Classify, 6},         {"__builtin_isgreater", Greater, 2},
        {"__builtin_isgreaterequal", GreaterEqual, 2}, {"__builtin_isless", Less, 2},          {"__builtin_islessequal", LessEqual, 2},
        {"__builtin_islessgreater", LessGreater, 2},   {"__builtin_isunordered", Unordered, 2}, {"__builtin_abs", Abs, 1},
        {"__builtin_labs", Abs, 1},             {"__builtin_llabs", Abs, 1},
    };
    static constexpr auto kLengths = name_lengths(kNamed);
    Named named = {};
    for (u32 i = 0; i < sizeof(kNamed) / sizeof(kNamed[0]) && named.test == None; ++i) {
        if (str_eq(text, Str{kNamed[i].name, kLengths.of[i]})) named = kNamed[i];
    }
    if (named.test == None) return 0;
    Value given[6] = {};
    u32 count = 0;
    for (u32 arg = first_arg; arg != 0; arg = p->nodes.data[arg].next) {
        if (count == named.count || !eval(e, arg, &given[count], depth + 1) || given[count].object != 0) return -1;
        ++count;
    }
    if (count != named.count) return -1;
    if (named.test == Abs) {
        const u32 width = str_eq(text, str_lit("__builtin_llabs")) ? 64 : 32;
        if (is_floating(s, given[0])) return -1;
        i64 n = given[0].width == 64 ? static_cast<i64>(given[0].bits) : static_cast<i64>(value_signed(given[0]));
        if (width == 32) n = static_cast<i32>(n);
        // (The least of its type has no positive one: not a constant.)
        if (static_cast<u64>(n) == (width == 32 ? 0xffffffff80000000ull : 0x8000000000000000ull)) return -1;
        *out = make_value(static_cast<u64>(n < 0 ? -n : n), static_cast<u8>(width), false);
        return 1;
    }
    const Value& v = given[named.test == Classify ? 5 : 0];
    if (named.count != 2 && !is_floating(s, v)) return -1;
    const double x = number_double(s, v);
    const double y = named.count == 2 ? number_double(s, given[1]) : 0;
    u64 bits = 0;
    std::memcpy(&bits, &x, sizeof(bits));
    const u64 size = bits & ~(u64{1} << 63);
    constexpr u64 kInfinity = 0x7ff0000000000000ull;
    // (The least normal number of its own type: 2^-126 of a float, 2^-1022 of a double.)
    const bool small_type = named.count != 2 && canonical_type(s, v.type).builtin == Builtin::Float;
    const bool normal = size < kInfinity && size >= (small_type ? 0x3810000000000000ull : 0x0010000000000000ull);
    u64 result = 0;
    switch (named.test) {
        case IsNan: result = x != x; break;
        case IsInf: result = size == kInfinity; break;
        case IsFinite: result = size < kInfinity; break;
        case IsNormal: result = normal; break;
        case SignBit: result = bits >> 63; break;
        // (The five it is given: of no number, infinity, a normal, a subnormal and zero.)
        case Classify: {
            const Value& chosen = given[x != x ? 0 : size == kInfinity ? 1 : size == 0 ? 4 : normal ? 2 : 3];
            if (is_floating(s, chosen)) return -1;
            result = chosen.bits;
            break;
        }
        case Greater: result = x > y; break;
        case GreaterEqual: result = x >= y; break;
        case Less: result = x < y; break;
        case LessEqual: result = x <= y; break;
        case LessGreater: result = x < y || x > y; break;
        case Unordered: result = x != x || y != y; break;
        default: return -1;
    }
    *out = make_value(result & 0xffffffffu, 32, false);
    return 1;
}

// "__builtin_popcount(n)", "__builtin_clz(n)", "__builtin_bswap32(n)" and the rest that count or move bits, which clang folds.
// 1, -1 and 0 as floating_builtin_call says. (A count of the zeros of 0 is no constant.)
static int bit_builtin_call(Eval* e, Str text, u32 first_arg, Value* out, u32 depth) {
    Sema* s = e->s;
    enum Op : u8 { Ones, Leading, Trailing, FirstSet, SignBits, Parity, Bytes, Bits, Left, Right };
    struct Named {
        const char* name;
        Op op;
        u8 width;
    };
    static constexpr Named kNamed[] = {
        {"popcount", Ones, 32},       {"popcountl", Ones, 32},       {"popcountll", Ones, 64},     {"clz", Leading, 32},
        {"clzl", Leading, 32},        {"clzll", Leading, 64},        {"ctz", Trailing, 32},        {"ctzl", Trailing, 32},
        {"ctzll", Trailing, 64},      {"ffs", FirstSet, 32},         {"ffsl", FirstSet, 32},       {"ffsll", FirstSet, 64},
        {"clrsb", SignBits, 32},      {"clrsbl", SignBits, 32},      {"clrsbll", SignBits, 64},    {"parity", Parity, 32},
        {"parityl", Parity, 32},      {"parityll", Parity, 64},      {"bswap16", Bytes, 16},       {"bswap32", Bytes, 32},
        {"bswap64", Bytes, 64},       {"bitreverse8", Bits, 8},      {"bitreverse16", Bits, 16},   {"bitreverse32", Bits, 32},
        {"bitreverse64", Bits, 64},   {"rotateleft8", Left, 8},      {"rotateleft16", Left, 16},   {"rotateleft32", Left, 32},
        {"rotateleft64", Left, 64},   {"rotateright8", Right, 8},    {"rotateright16", Right, 16}, {"rotateright32", Right, 32},
        {"rotateright64", Right, 64},
    };
    const Str stem = {text.data + 10, text.len - 10};
    const Named* named = nullptr;
    static constexpr auto kLengths = name_lengths(kNamed);
    for (u32 i = 0; i < sizeof(kNamed) / sizeof(kNamed[0]); ++i) {
        if (str_eq(stem, Str{kNamed[i].name, kLengths.of[i]})) named = &kNamed[i];
    }
    if (named == nullptr) return 0;
    const u32 width = named->width;
    const u64 mask = ~u64{0} >> (64 - width);
    const u32 wanted = named->op == Left || named->op == Right ? 2 : 1;
    u64 given[2] = {};
    u32 count = 0;
    for (u32 arg = first_arg; arg != 0; arg = s->p->nodes.data[arg].next) {
        Value v = {};
        if (count == wanted || !eval(e, arg, &v, depth + 1) || v.object != 0 || is_floating(s, v)) return -1;
        given[count++] = (v.width == 64 ? v.bits : static_cast<u64>(static_cast<i64>(value_signed(v)))) & mask;
    }
    if (count != wanted) return -1;
    u64 x = given[0];
    if (named->op == SignBits && ((x >> (width - 1)) & 1)) x = ~x & mask;
    u32 ones = 0;
    u32 top = 0;     // (one past the highest bit set)
    u32 bottom = 0;  // (one past the lowest, 0 for none)
    u64 turned = 0;
    for (u32 i = 0; i < width; ++i) {
        if (!((x >> i) & 1)) continue;
        ++ones;
        top = i + 1;
        if (bottom == 0) bottom = i + 1;
        turned |= u64{1} << (named->op == Bytes ? width - 8 - (i & ~7u) + (i & 7u) : width - 1 - i);
    }
    const u32 by = static_cast<u32>(given[1] % width);
    const u32 left = named->op == Left ? by : (width - by) % width;
    switch (named->op) {
        case Ones: *out = make_value(ones, 32, false); return 1;
        case Parity: *out = make_value(ones & 1, 32, false); return 1;
        case FirstSet: *out = make_value(bottom, 32, false); return 1;
        case SignBits: *out = make_value(width - top - 1, 32, false); return 1;
        case Leading: *out = make_value(width - top, 32, false); return top != 0 ? 1 : -1;
        case Trailing: *out = make_value(bottom - 1, 32, false); return top != 0 ? 1 : -1;
        case Bytes: case Bits: *out = make_value(turned, static_cast<u8>(width), true); return 1;
        case Left: case Right:
            *out = make_value((left == 0 ? x : (x << left) | (x >> (width - left))) & mask, static_cast<u8>(width), true);
            return 1;
    }
    return -1;
}

// "__builtin_huge_val()", "__builtin_inf()", "__builtin_nan("")" and their float forms
// (std::numeric_limits<double>::infinity() and quiet_NaN() in MSVC's library): infinity and the
// quiet NaN, as clang folds them. 1 if it is worked out, -1 if not, 0 for a call that is none of
// them. (A NaN with a payload, "__builtin_nan("0x1")", has it in its low bits, as GCC has it.)
// Also "__builtin_fabs(x)", "__builtin_copysign(x, y)", "__builtin_fmin(x, y)" and "__builtin_fmax(x, y)".
static int floating_builtin_call(Eval* e, const Node& callee, u32 first_arg, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    // (Some are declared as the C library's functions are, "fabs" for "__builtin_fabs": what is
    // written says which it is.)
    if (callee.kind != NodeKind::Name || (callee.extra != 0 && callee.extra != callee.tok)) return 0;
    const PpToken& word = tok_at(s, callee.tok);
    Str text = word.kind == Tok::Identifier ? ident_text(s, word.ident) : Str{};
    if (text.len <= 10 || std::memcmp(text.data, "__builtin_", 10) != 0) return 0;
    const int tested = number_test_builtin_call(e, text, first_arg, out, depth);
    if (tested != 0) return tested;
    const int counted = bit_builtin_call(e, text, first_arg, out, depth);
    if (counted != 0) return counted;
    // ("__builtin_inf" itself ends in 'f': a double's.)
    bool is_float = text.len != 0 && text.data[text.len - 1] == 'f' && !str_eq(text, str_lit("__builtin_inf"));
    // (A long double is a double here: "__builtin_infl()", "__builtin_huge_vall()". Not
    // "__builtin_huge_val" itself.)
    bool is_long = text.len != 0 && text.data[text.len - 1] == 'l' && !str_eq(text, str_lit("__builtin_huge_val"));
    Str stem = is_float || is_long ? Str{text.data, text.len - 1} : text;
    bool infinite = str_eq(stem, str_lit("__builtin_huge_val")) || str_eq(stem, str_lit("__builtin_inf"));
    bool nan = str_eq(stem, str_lit("__builtin_nan"));
    // (The ones of <cmath> that clang folds. It does not fold "__builtin_floor", "__builtin_sqrt" and the like.)
    const bool absolute = str_eq(stem, str_lit("__builtin_fabs"));
    const bool sign_of = str_eq(stem, str_lit("__builtin_copysign"));
    const bool lesser = str_eq(stem, str_lit("__builtin_fmin")) || str_eq(stem, str_lit("__builtin_fminimum_num"));
    const bool greater = str_eq(stem, str_lit("__builtin_fmax")) || str_eq(stem, str_lit("__builtin_fmaximum_num"));
    if (!infinite && !nan && !absolute && !sign_of && !lesser && !greater) return 0;
    QualType type = type_builtin(s, is_float ? Builtin::Float : is_long ? Builtin::LongDouble : Builtin::Double);
    if (absolute || sign_of || lesser || greater) {
        const u32 wanted = absolute ? 1 : 2;
        double given[2] = {};
        u32 count = 0;
        for (u32 arg = first_arg; arg != 0; arg = p->nodes.data[arg].next) {
            Value v = {};
            if (count == wanted || !eval(e, arg, &v, depth + 1) || v.object != 0) return -1;
            given[count++] = number_in(s, v, type);
        }
        if (count != wanted) return -1;
        constexpr u64 kSign = u64{1} << 63;
        u64 a = 0;
        u64 b = 0;
        std::memcpy(&a, &given[0], sizeof(a));
        std::memcpy(&b, &given[1], sizeof(b));
        u64 bits = a & ~kSign;
        if (sign_of) bits |= b & kSign;
        if (lesser || greater) {
            // The other where one is no number; of two zeros, -0.0 is the lesser.
            const double x = given[0];
            const double y = given[1];
            const bool zeros = x == 0 && y == 0;
            const bool second = x != x || (lesser ? y < x || (zeros && (b & kSign) != 0) : y > x || (zeros && (a & kSign) != 0));
            bits = second ? b : a;
            // ("fminimum_num" of two that are no numbers gives a quiet one.)
            if (x != x && y != y && stem.len > str_lit("__builtin_fmin").len) bits |= u64{1} << 51;
        }
        double made = 0;
        std::memcpy(&made, &bits, sizeof(made));
        *out = floating_value(s, made, type);
        return 1;
    }
    if (infinite) {
        if (first_arg != 0) return -1;
        u64 bits = 0x7FF0000000000000ull;
        double infinity = 0;
        std::memcpy(&infinity, &bits, sizeof(bits));
        *out = floating_value(s, infinity, type);
        return 1;
    }
    // (The payload is a string: "" or "0" is none.)
    if (first_arg == 0 || p->nodes.data[first_arg].next != 0 || p->nodes.data[first_arg].kind != NodeKind::String) return -1;
    const PpToken& literal = tok_at(s, p->nodes.data[first_arg].tok);
    if (literal.kind != Tok::StringLiteral || p->nodes.data[first_arg].extra != p->nodes.data[first_arg].tok + 1) return -1;
    Temp temp = temp_begin(&s->scratch);
    Str quoted = pp_spelling(p->pp, &s->scratch, literal);
    u64 bits = 0;
    bool made = quiet_nan_bits(quoted, is_float, &bits);
    temp_end(temp);
    if (!made) return -1;
    double quiet = 0;
    std::memcpy(&quiet, &bits, sizeof(bits));
    *out = floating_value(s, quiet, type);
    return 1;
}

static int source_location_call(Eval* e, const Node& callee, Value* out) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const u32 site = site_of(e);
    const QualType impl = std_source_location_impl(s);
    if (site == kNoSite || impl == 0) return -1;
    const u32 tok = site != 0 ? site_token(s, site) : callee.tok;
    // (Only in a template header, outside every function's body: looked for back to the declaration or body before it.)
    u32 back = tok;
    for (; back > 1 && kw_at(s, back) != Kw::template_ && !tok_is(s, back, Tok::Semi) && !tok_is(s, back, Tok::LBrace) && !tok_is(s, back, Tok::RBrace); --back) {}
    if (kw_at(s, back) != Kw::template_) return -1;
    const u32 at = parse_token_use_end(p, tok);
    Str name = {};
    u32 number = 0;
    u32 column = 0;
    Why why = Why::None;
    const RecordLayout* found = sema_type_layout(s, canonical(s, impl) & ~kQualMask, &why);
    if (!pp_presumed(p->pp, at, &name, &number) || !pp_column(p->pp, at, &column) || found == nullptr || found->base_count != 0 || found->field_count != 4) return -1;
    const RecordLayout layout = *found;
    const Str names[4] = {str_lit("_M_file_name"), str_lit("_M_function_name"), str_lit("_M_line"), str_lit("_M_column")};
    Value slots[4] = {};
    for (u32 i = 0; i < 4; ++i) {
        const u32 field = p->decls.data[s->field_decls.data[layout.first_field + i]].name;
        const Str spelled = field != 0 && field < kNameSpecial ? ident_text(s, field) : str_lit("");
        u32 which = 0;
        while (which < 4 && !str_eq(spelled, names[which])) ++which;
        if (which == 4) return -1;
        if (which >= 2) {
            slots[i] = make_value(which == 2 ? number : column, 32, false);
        } else {
            // (Kept among the constants' objects: the block they are in outlives this evaluation's.)
            Cells* own = e->cells;
            e->cells = nullptr;
            const bool made = string_of_text(e, which == 0 ? name : str_lit(""), &slots[i]);
            e->cells = own;
            if (!made) return -1;
        }
    }
    const u32 block = persist_block(s, canonical(s, impl) & ~kQualMask, slots, 4);
    if (block == 0) return -1;
    *out = make_value(0, 64, true);
    out->object = block;
    out->type = type_pointer(s, canonical(s, impl) | kQualConst);
    return 1;
}

// "__builtin_FILE()", "__builtin_LINE()", "__builtin_COLUMN()" written where they are called
// (UE's ensure records, "static constexpr FStaticEnsureRecord ENSURE_Static(..., __builtin_FILE(),
// __builtin_LINE(), ...)"): where the call is written, as the code generator has it. 1 if it is
// worked out, -1 if not, 0 for a call that is none of them. (In a default argument or default member initializer: at
// Eval::call_site.)
static int place_call(Eval* e, const Node& callee, Value* out) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (callee.kind != NodeKind::Name || callee.ref != 0 || (callee.extra != 0 && callee.extra != callee.tok)) return false;
    const PpToken& word = tok_at(s, callee.tok);
    Str text = word.kind == Tok::Identifier ? ident_text(s, word.ident) : Str{};
    bool file = str_eq(text, str_lit("__builtin_FILE"));
    bool line = str_eq(text, str_lit("__builtin_LINE"));
    bool column = str_eq(text, str_lit("__builtin_COLUMN"));
    const bool file_name = str_eq(text, str_lit("__builtin_FILE_NAME"));
    file = file || file_name;
    // "__builtin_source_location()" in a default template argument, where the function's name is empty: a constant
    // std::source_location::__impl of the place. (Elsewhere it is left to be made as the code runs.)
    const bool all = str_eq(text, str_lit("__builtin_source_location"));
    if (all) return source_location_call(e, callee, out);
    if (!file && !line && !column) return 0;
    const u32 site = site_of(e);
    if (site == kNoSite) return fail(e, Why::Constant) ? 1 : -1;
    const u32 at = parse_token_use_end(p, site != 0 ? site_token(s, site) : callee.tok);
    Str name = {};
    u32 number = 0;
    if (!pp_presumed(p->pp, at, &name, &number)) return fail(e, Why::Constant) ? 1 : -1;
    if (column && !pp_column(p->pp, at, &number)) return fail(e, Why::Constant) ? 1 : -1;
    if (!file) {
        *out = make_value(number, 32, true);
        return 1;
    }
    if (file_name) {
        u64 from = name.len;
        while (from != 0 && name.data[from - 1] != '/' && name.data[from - 1] != '\\') --from;
        name = Str{name.data + from, name.len - from};
    }
    return string_of_text(e, name, out) || fail(e, Why::Constant) ? 1 : -1;
}

// The class of the object a local holds, for one declared "auto y = x;"; no Record if it holds
// none.
static Type held_class(Eval* e, u32 node, u32 depth) {
    Eval probe = *e;
    Value held = {};
    if (eval(&probe, node, &held, depth + 1) && is_record_value(e->s, held)) return canonical_type(e->s, held.type);
    return Type{};
}


// "_Base128::operator=(_That)" in a member of a derived class, with no user-declared one: the
// base's assignment, its members copied into this object's part of that class. 1 if done, 0 if
// it fails, -1 if the call is no such one (a user-declared one is run as any member function is).
static int base_assign_call(Eval* e, const Node& callee, u32 first_arg, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (callee.extra == 0 || callee.extra == callee.tok || expr_operator_name(s, callee.tok) != kNameOperatorTok + static_cast<u32>(Tok::Equal) ||
        first_arg == 0 || p->nodes.data[first_arg].next != 0 || !is_record_value(s, e->this_value)) {
        return -1;
    }
    Why saved_why = e->why;
    u8 never = e->never;
    u32 named = 0;
    u32 named_inst = 0;
    bool user = resolve_name(e, callee, &named, &named_inst) && named != 0 && p->decls.data[named].kind == DeclKind::Function && p->decls.data[named].init != 0;
    e->why = saved_why;
    e->never = never;
    if (user) return -1;
    Value given = {};
    if (!eval(e, first_arg, &given, depth + 1)) return 0;
    if (!is_record_value(s, given) || !assign_named(e, canonical(s, given.type) & ~kQualMask, e->this_value, given, first_arg, 0, 0, depth)) return fail(e, Why::Call) ? 1 : 0;
    *out = e->this_value;
    return 1;
}

// The type of a local array named at `node`, 0 if it is none.
// Braces of numbers or enumerators of one type as a call's argument, "f({A, B})" for
// "const T (&)[N]": an array of that type, as many as there are, among the call's objects, and
// *out a pointer to its first element, as a local array is passed. Its type, until the function
// is chosen, is the array's.
// The element type of a parameter that is a std::initializer_list, by value or by const
// reference; 0 for any other.
static QualType list_element(Sema* s, QualType param) {
    const Parser* p = s->p;
    if (param == 0 || is_unresolved(s, param)) return 0;
    Type pt = canonical_type(s, param);
    if (pt.kind == TypeKind::LValueRef && (qt_quals(canonical(s, pt.a)) & kQualConst)) pt = canonical_type(s, pt.a);
    if (pt.kind != TypeKind::Record || pt.d == 0) return 0;
    const Inst& li = s->insts.data[pt.d];
    const Decl& ld = p->decls.data[li.tmpl];
    if (li.tmpl == 0 || ld.name == 0 || ld.name >= kNameSpecial || !str_eq(ident_text(s, ld.name), str_lit("initializer_list"))) return 0;
    const Scope& scope = p->scopes.data[ld.scope];
    const Decl& ns = p->decls.data[scope.owner];
    bool in_std = scope.kind == ScopeKind::Namespace && scope.owner != 0 && ns.name != 0 && ns.name < kNameSpecial && str_eq(ident_text(s, ns.name), str_lit("std"));
    if (!in_std || li.arg_count != 1 || s->targs.data[li.first_arg].kind != ArgKind::Type) return 0;
    QualType element = s->targs.data[li.first_arg].type;
    return element != 0 && !is_unresolved(s, element) ? canonical(s, element) & ~kQualMask : 0;
}

// A std::initializer_list<E> of the array list_array made (`array`, a pointer to its first),
// its elements converted to E: the pointer to the first, then the pointer past the last or
// how many there are, as the library declares its two members.
static bool list_object(Eval* e, QualType param, Value array, Value* out) {
    Sema* s = e->s;
    Cells* cells = e->cells;
    QualType element = list_element(s, param);
    Type pt = canonical_type(s, param);
    if (pt.kind == TypeKind::LValueRef) pt = canonical_type(s, pt.a);
    QualType list = type_record(s, pt.a, pt.d);
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, pt.a, pt.d, &why);
    if (element == 0 || cells == nullptr || array.object == 0 || layout == nullptr || layout->field_count != 2 || layout->base_count != 0) return fail(e, Why::Call);
    u32 count = static_cast<u32>(cells->data[array.object - 1].bits);
    // (Elements that are lists themselves are objects already, of two slots each.)
    const u32 stride = list_element(s, element) != 0 ? 2 : 1;
    for (u32 i = 0; stride == 1 && i < count; ++i) {
        bool ok = false;
        Value& v = cells->data[array.object + i];
        v = convert_to(s, v, element, &ok);
        if (!ok) return fail(e, Why::Call);
    }
    QualType second = member_type(s, layout, s->field_decls.data[layout->first_field + 1]);
    if (second == 0 || is_unresolved(s, second) || slot_count(s, list, 0) != 2 || !new_block(e, list, 2, out)) return fail(e, Why::Call);
    Value first = make_value(0, 64, true);
    first.object = array.object;
    Value rest = first;
    if (canonical_type(s, second).kind == TypeKind::Pointer) {
        rest.bits = count;
    } else {
        rest = make_value(count / stride, 64, true);
        rest.type = canonical(s, second) & ~kQualMask;
    }
    cells->data[out->object] = first;
    cells->data[out->object + 1] = rest;
    return true;
}

// Whether `type` is a class or a reference to one.
static bool of_class(const Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::LValueRef && c.kind != TypeKind::RValueRef) return c.kind == TypeKind::Record;
    return !is_unresolved(s, c.a) && canonical_type(s, c.a).kind == TypeKind::Record;
}

// Braces of numbers of one type, "{a, b}" or "{Ts::value...}", as the array they make.
static bool list_array(Eval* e, u32 node, Value* out, u32 depth);

// The array that braces, node `list`, make for a parameter that refers to one of type `array`: a pointer to its first element, as such an
// argument is passed. (One of no known bound: as many elements as are written.)
static bool listed_array(Eval* e, QualType array, u32 list, Value* out, u32 depth) {
    Sema* s = e->s;
    const Type c = canonical_type(s, array);
    if (e->cells == nullptr) return fail(e, Why::Call);
    const bool made = c.b == 0 || (c.flags & kTypeIncomplete) ? list_array(e, list, out, depth) : aggregate_object(e, array, list, s->p->nodes.data[list].first, out, depth + 1);
    out->type = 0;
    return made || fail(e, Why::Call);
}

static bool list_array(Eval* e, u32 node, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Cells* cells = e->cells;
    // (Each pack expanded first, into a buffer of its own: how many elements there are says how
    // many cells the array takes, and the other items are read straight into theirs.)
    Value packed[64];  // plain-data-ok: filled below up to `expanded`
    u32 ends[8] = {};  // where each pack's elements end in `packed`
    u32 expanded = 0;
    u32 packs = 0;
    u32 plain = 0;
    for (u32 item = p->nodes.data[node].first; item != 0; item = p->nodes.data[item].next) {
        if (p->nodes.data[item].kind != NodeKind::Pack) {
            ++plain;
            continue;
        }
        if (packs == 8 || !expanded_args(e, item, packed, nullptr, &expanded, 64, depth)) return fail(e, Why::Call);
        ends[packs++] = expanded;
    }
    u32 count = plain + expanded;
    if (cells == nullptr || count > cells->cap - cells->count - 1) return fail(e, Why::Call);
    u32 base = cells->count;
    cells->data[base] = make_value(count, 64, true);
    cells->count += 1 + count;
    QualType element = 0;
    u32 i = 0;
    u32 from = 0;
    u32 pack = 0;
    for (u32 item = p->nodes.data[node].first; item != 0; item = p->nodes.data[item].next) {
        bool is_pack = p->nodes.data[item].kind == NodeKind::Pack;
        u32 here = is_pack ? ends[pack++] - from : 1;
        for (u32 k = 0; k < here; ++k, ++i) {
            Value v = {};
            if (is_pack) {
                v = packed[from++];
            } else if (!eval(e, item, &v, depth + 1)) {
                return false;
            }
            if (v.object != 0 || v.width == 0) return fail(e, Why::Call);
            QualType type = v.type != 0 ? canonical(s, v.type) & ~kQualMask
                                        : type_builtin(s, v.width == 64 ? (v.is_unsigned ? Builtin::ULongLong : Builtin::LongLong) : (v.is_unsigned ? Builtin::UInt : Builtin::Int));
            TypeKind kind = type_of(s, type).kind;
            if ((kind != TypeKind::Builtin && kind != TypeKind::Enum) || (element != 0 && type != element)) return fail(e, Why::Call);
            element = type;
            cells->data[base + 1 + i] = v;
        }
    }
    *out = make_value(0, 64, true);
    out->object = base + 1;
    out->type = type_array(s, element, count, false);
    return true;
}

static QualType array_type_of(Eval* e, u32 node, u32 depth) {
    const Parser* p = e->s->p;
    QualType held = expression_type(e, node, depth + 1);
    if (held != 0 && !is_unresolved(e->s, held) && canonical_type(e->s, held).kind == TypeKind::Array) return held;
    // (An array cast to a reference to its own type, "(T&&)Container" of Unreal's GetDataHelper,
    // or a parameter that refers to one: the array's type.)
    u32 operand = node;
    for (u32 steps = 0; operand != 0 && steps < 8 && p->nodes.data[operand].kind == NodeKind::Paren; ++steps) operand = p->nodes.data[operand].first;
    if (operand != 0 && (p->nodes.data[operand].kind == NodeKind::CStyleCast || p->nodes.data[operand].kind == NodeKind::NamedCast)) operand = p->nodes.data[operand].last;
    if (operand == 0 || p->nodes.data[operand].kind != NodeKind::Name) return 0;
    held = expression_type(e, operand, depth + 1);
    if (held == 0 || is_unresolved(e->s, held)) return 0;
    if (canonical_type(e->s, held).kind == TypeKind::LValueRef || canonical_type(e->s, held).kind == TypeKind::RValueRef) held = canonical_type(e->s, held).a;
    return !is_unresolved(e->s, held) && canonical_type(e->s, held).kind == TypeKind::Array ? held : 0;
}

// Whether integer `v` is of type `b`: by its type, or with none, by its width and sign.
static bool of_builtin(const Sema* s, const Value& v, Builtin b) {
    const Type at = v.type != 0 ? canonical_type(s, v.type) : Type{};
    if (at.kind == TypeKind::Builtin) return at.builtin == b;
    if (b == Builtin::Long || b == Builtin::ULong) return false;  // (it is an int's or a long long's)
    return v.type == 0 && v.width == builtin_size(b) * 8 && v.is_unsigned == !builtin_is_signed(b);
}

// Whether expression `node` is an lvalue by its form: a variable, parameter or member named, an
// element, or what a pointer points to. (0, an argument from a default argument: no.)
static bool names_lvalue(const Parser* p, u32 node) {
    for (u32 steps = 0; node != 0 && steps < 8 && p->nodes.data[node].kind == NodeKind::Paren; ++steps) node = p->nodes.data[node].first;
    if (node == 0) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Name) {
        DeclKind kind = n.ref != 0 ? p->decls.data[n.ref].kind : DeclKind::None;
        return kind == DeclKind::Var || kind == DeclKind::Param || kind == DeclKind::Field;
    }
    return n.kind == NodeKind::Subscript || n.kind == NodeKind::Member;
}

// Argument `arg`, of value `v`, as the call of a generic lambda takes it: with the type and the
// category the expression has.
static Expr lambda_arg(Eval* e, u32 arg, const Value& v, u32 depth) {
    bool invalid = false;
    const Expr x = unevaluated_expr(e->s, arg, e->env, &invalid);
    return x.type != 0 && !invalid ? x : constructor_arg(e, arg, v, depth);
}

// A call of a lambda's closure held in `closure`, on the arguments from `first_arg` on (a pack
// expansion among them gives one for each element).
static bool call_closure_value(Eval* e, const Value& closure, u32 first_arg, Value* out, u32 depth) {
    const Parser* p = e->s->p;
    const Type ct = canonical_type(e->s, closure.type);
    const bool generic = ct.kind == TypeKind::Closure && lambda_generic(e->s, ct.a, ct.d) != 0;
    // (The template arguments written for this call: not those of one among its arguments.)
    TArg written[kMaxExplicitOwn] = {};
    const u32 written_count = e->s->explicit_own_count;
    for (u32 i = 0; i < written_count; ++i) written[i] = e->s->explicit_own[i];
    e->s->explicit_own_count = 0;
    if (generic) note_lambda_site(e->s, ct.a, e->env);
    Value** wanted = e->returned_place;
    e->returned_place = nullptr;
    Value places[16] = {};
    QualType place_types[16] = {};
    Value args[16] = {};
    Expr typed[16] = {};
    u32 argc = 0;
    // (Braces with items that write are made in their turn, objects of the class the parameter is of.)
    u32 param = ct.kind == TypeKind::Closure && list_in_turn(e, first_arg) ? p->nodes.data[ct.a].ref : 0;
    for (u32 arg = first_arg; arg != 0; arg = p->nodes.data[arg].next) {
        if (p->nodes.data[arg].kind == NodeKind::Pack) {
            if (!expanded_args(e, arg, args, typed, &argc, 16, depth, places, place_types)) return fail(e, Why::Call);
            continue;
        }
        if (argc >= 16) return fail(e, Why::Call);
        const QualType cls = param != 0 && !(p->decls.data[param].flags & kDeclPack) && p->nodes.data[arg].kind == NodeKind::InitList ? class_of_parameter(e->s, expr_decl_type(e->s, param, ct.d)) : 0;
        if (param != 0) param = p->decls.data[param].next;
        if (cls != 0) {
            if (e->cells == nullptr || !local_object(e, cls, arg, &args[argc], depth + 1)) return fail(e, Why::Call);
            typed[argc].type = cls;
            typed[argc].category = kPrvalue;
            ++argc;
            continue;
        }
        if (!eval_argument(e, arg, &args[argc], &places[argc], &place_types[argc], depth)) return false;
        if (places[argc].width == 0) {
            places[argc] = argument_place(e, arg, args[argc], depth);
            if (places[argc].width == kWidthPlace) place_types[argc] = scalar_lvalue_type(e, arg);
        }
        if (generic) typed[argc] = lambda_arg(e, arg, args[argc], depth);
        ++argc;
    }
    for (u32 i = 0; i < written_count; ++i) e->s->explicit_own[i] = written[i];
    e->s->explicit_own_count = written_count;
    e->returned_place = wanted;
    const bool done = call_lambda(e, closure.type, closure.object, args, generic ? typed : nullptr, places, place_types, argc, out, depth);
    e->returned_place = nullptr;
    e->s->explicit_own_count = 0;
    return done;
}

// "((F&&)Func)(args)", a call of an object that is not named (Invoke's): of a lambda's closure,
// its body run (1 done, 0 failed); of an object of a class, its operator() to be chosen as for
// any call (-1, with *found, *inst and *this_value set). `wanted` is Eval::returned_place of the
// call. `name` is the operator's: operator(),
// or operator[] of "m[i, j]". `probe` has read the object, `read` if `known`.
static int object_operator_call(Eval* e, const Eval& probe, bool known, const Value& read, u32 callee_node, u32 first_arg, u32 name, u32* found, u32* inst, Value* this_value, Value** wanted, Value* out, u32 depth) {
    Sema* s = e->s;
    Value object = read;
    if (!known) {
        // (A variable whose contents are not known, "if constexpr (IsLoad())" of a parameter: an operator() that reads none of it, as a
        // member function called on it by name.)
        const QualType held = s->p->nodes.data[callee_node].kind == NodeKind::Name ? expression_type(e, callee_node, depth + 1) : 0;
        Type hc = held != 0 && !is_unresolved(s, held) ? canonical_type(s, held) : Type{};
        const QualType whole = hc.kind == TypeKind::LValueRef || hc.kind == TypeKind::RValueRef ? canonical(s, hc.a) : held;
        if (whole != held) hc = canonical_type(s, whole);
        Why why = Why::None;
        if (hc.kind != TypeKind::Record || lookup_in_class(s, hc.a, hc.d, name, found, inst, &why, 0) != Found::Yes) {
            *e = probe;
            return 0;
        }
        Eval quiet = *e;
        if (variable_address(&quiet, callee_node, &object)) {
            *this_value = object;
            this_value->type = canonical(s, type_record(s, hc.a, hc.d));
        }
        return -1;
    }
    *e = probe;
    if (is_closure_value(s, object) && name == kNameOperatorCall) {
        e->returned_place = wanted;
        return call_closure_value(e, object, first_arg, out, depth) ? 1 : 0;
    }
    const Type oc = is_record_value(s, object) ? canonical_type(s, object.type) : Type{};
    Why why = Why::None;
    if (oc.kind != TypeKind::Record || lookup_in_class(s, oc.a, oc.d, name, found, inst, &why, 0) != Found::Yes) {
        fail(e, Why::Call);
        return 0;
    }
    *this_value = object;
    return -1;
}

// Whether `decl`, what a callee names, is a variable or a data member and no function.
static bool names_variable(Sema* s, u32 decl) {
    const DeclKind kind = s->p->decls.data[value_decl(s, decl)].kind;
    return kind == DeclKind::Var || kind == DeclKind::VarTemplate || kind == DeclKind::Field;
}

// A call of what the variable or the data member at `callee_node` holds: a lambda (1 done, 0 failed), or a pointer to a function
// (*by_address) or an object of a class, the function in *found and *inst then and -1.
static int call_value(Eval* e, u32 callee_node, u32 first_arg, Value** wanted, u32* found, u32* inst, Value* this_value, bool* by_address, Value* out, u32 depth) {
    Value held = {};
    if (!eval(e, callee_node, &held, depth + 1)) return 0;
    if (function_address_value(e->s, held)) {
        *found = static_cast<u32>(held.bits);
        *inst = static_cast<u32>(held.bits >> 32);
        *by_address = *found != 0 && *found < e->s->p->decls.count && e->s->p->decls.data[*found].kind == DeclKind::Function;
        return *by_address ? -1 : fail(e, Why::Call);
    }
    return object_operator_call(e, *e, true, held, callee_node, first_arg, u32{kNameOperatorCall}, found, inst, this_value, wanted, out, depth);
}

// The type of argument `node`, a string literal or a pointer, as a converting constructor takes it:
// the literal's array (an lvalue), else what the expression's type holds. Type 0 if not known.
static Expr pointer_arg_expr(Eval* e, u32 node, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Expr x = {};
    x.category = kLvalue;
    for (u32 steps = 0; node != 0 && steps < 8 && p->nodes.data[node].kind == NodeKind::Paren; ++steps) node = p->nodes.data[node].first;
    if (node == 0) return x;
    if (p->nodes.data[node].kind == NodeKind::String) {
        x.type = string_literal_type(s, node);
        return x;
    }
    QualType type = expression_type(e, node, depth + 1);
    if (type == 0 || is_unresolved(s, type)) return x;
    const Type c = canonical_type(s, type);
    x.type = c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef ? c.a : type;
    return x;
}

// "a.operator T()", `callee` the member named: that conversion function, run on the object.
static bool named_conversion_call(Eval* e, const Node& callee, Value* out, u32 depth) {
    Sema* s = e->s;
    Value** wanted = e->returned_place;
    e->returned_place = nullptr;
    Value object = {};
    bool invalid = false;
    const Expr of = unevaluated_expr(s, callee.first, e->env, &invalid);
    if (invalid || of.type == 0 || is_unresolved(s, of.type) || canonical_type(s, of.type).kind != TypeKind::Record) return fail(e, Why::Call);
    if (!eval(e, callee.first, &object, depth + 1) || !is_record_value(s, object)) return fail(e, Why::Call);
    const Type c = canonical_type(s, of.type);
    u32 fn = 0;
    u32 inst = 0;
    if (!conversion_written(s, e->env, callee.tok, Entity{c.a, c.d}, &fn, &inst)) return fail(e, Why::Call);
    fn = conversion_named(s, fn, inst, qt_quals(canonical(s, of.type)), of.category != kLvalue);
    const QualType fn_type = decl_type(s, fn, inst);
    const u32 defined = definition_of(s, fn, inst);
    if (defined != 0 && s->p->decls.data[defined].init != 0) fn = defined;
    if (fn_type == 0 || is_unresolved(s, fn_type) || s->p->decls.data[fn].init == 0 || !is_constexpr_function(s, fn)) return fail(e, Why::Call);
    e->returned_place = wanted;
    return run_function(e, fn, inst, fn_type, nullptr, 0, object, out, depth + 1);
}

// Whether argument `index` of the call at `call` is for a parameter that is a number or a pointer of its own, so that a variable is read there.
static bool takes_value(Eval* e, u32 call, u32 index) {
    Sema* s = e->s;
    u32 fn = 0;
    u32 inst = 0;
    if (call == 0 || s->p->nodes.data[call].kind != NodeKind::Call || !operator_function(s, call, e->env, &fn, &inst, nullptr) || fn == 0) return false;
    const QualType type = decl_type(s, fn, inst);
    if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Function) return false;
    const Type f = canonical_type(s, type);
    const QualType param = index < f.c ? s->type_lists.data[f.b + index] : 0;
    if (param == 0 || is_unresolved(s, param)) return false;
    const TypeKind kind = canonical_type(s, param).kind;
    return kind == TypeKind::Pointer || kind == TypeKind::Enum || kind == TypeKind::Builtin;
}

// Whether `callee` is the name "__builtin_addressof", which std::addressof calls.
static bool is_address_builtin(Sema* s, const Node& callee) {
    if (callee.kind != NodeKind::Name || callee.ref != 0 || callee.extra != callee.tok) return false;
    const PpToken& word = tok_at(s, callee.tok);
    return word.kind == Tok::Identifier && str_eq(ident_text(s, word.ident), str_lit("__builtin_addressof"));
}

bool eval_call_in(Eval* e, const Node& n, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 call_node = e->call_node != 0 && p->nodes.data[e->call_node].first == n.first ? e->call_node : 0;
    e->call_node = 0;
    if (n.first == 0 || e->calls >= 1024) return fail(e, Why::Call);
    Value** wanted = e->returned_place;  // (of this call: not of those its arguments make)
    e->returned_place = nullptr;
    // ("(std::max)(a, b)": the name in parentheses, as macros keep max from being one.)
    u32 first_arg = p->nodes.data[n.first].next;
    u32 callee_node = n.first;
    for (u32 steps = 0; steps < 4 && p->nodes.data[callee_node].kind == NodeKind::Paren && p->nodes.data[callee_node].first != 0; ++steps) {
        callee_node = p->nodes.data[callee_node].first;
    }
    const Node callee = p->nodes.data[callee_node];
    if (callee.kind == NodeKind::Lambda) {
        // A lambda called where it is written, "[]() { return x; }()" (Unreal's CHARTEXT).
        Value closure = {};
        if (!lambda_value(e, callee_node, &closure)) return false;
        e->returned_place = wanted;
        return call_closure_value(e, closure, first_arg, out, depth);
    }
    if (callee.kind == NodeKind::Member && callee.first != 0 && callee.tok > 0 && first_arg == 0 && tok_is(s, callee.tok - 1, Tok::Tilde)) return destructor_call(e, callee, out, depth);
    u32 found = 0;
    u32 inst = 0;
    Value this_value = {};
    // (Whether the object a member function is called on is const: of member functions that
    // differ only in that, "_Getal()" and "_Getal() const" of MSVC's basic_string, the one for it.)
    bool const_object = false;
    // ("m[i, j]" (C++23): the object's operator[], called as its operator() would be.)
    bool subscript = n.kind == NodeKind::Subscript;
    bool object_call = subscript || (callee.kind != NodeKind::Name && callee.kind != NodeKind::Member);
    // (Named through a using-declaration, "using ranges::size;" then "size(a)": the variable.)
    u32 callee_var = !subscript && callee.kind == NodeKind::Name ? callee.ref : 0;
    for (u32 steps = 0; callee_var != 0 && steps < 4 && p->decls.data[callee_var].kind == DeclKind::UsingDecl; ++steps) callee_var = p->decls.data[callee_var].target;
    if (callee_var != 0 && (p->decls.data[callee_var].kind == DeclKind::Var || p->decls.data[callee_var].kind == DeclKind::Param)) {
        // (A variable of a class called, "ranges::size(a)" of the object std::ranges::size:
        // its operator().)
        QualType held = decl_type(s, callee_var, callee_var == callee.ref ? e->env.inst : 0);
        // (A lambda's "auto" parameter: what this call of the lambda has it be.)
        if (p->decls.data[callee_var].kind == DeclKind::Param && held != 0 && is_unresolved(s, held)) held = expression_type(e, callee_node, depth + 1);
        const Type hc = held != 0 && !is_unresolved(s, held) ? canonical_type(s, held) : Type{};
        const Type object_type = hc.kind == TypeKind::LValueRef || hc.kind == TypeKind::RValueRef ? canonical_type(s, hc.a) : hc;
        object_call = object_type.kind == TypeKind::Record;
    }
    // (A function called through a pointer or a reference to it, "f(x)" of a parameter "F&& f"
    // given "sq", or "static_cast<F&&>(f)(x)" in std::invoke: the function its value is.)
    bool by_address = false;
    const DeclKind named_kind = callee.kind == NodeKind::Name && callee.ref != 0 ? p->decls.data[callee_var != 0 ? callee_var : callee.ref].kind : DeclKind::None;
    Eval read = *e;
    bool known = false;
    Value callee_value = {};
    if (object_call && names_pointed_member(callee)) {
        // "(o.*f)(a)" and "(p->*f)(a)": the member function f is, on that object.
        if (!pointed_member(e, callee, &this_value, &callee_value, depth) || data_member_value(s, callee_value)) return fail(e, Why::Call);
        found = static_cast<u32>(callee_value.bits);
        inst = static_cast<u32>(callee_value.bits >> 32);
        by_address = found != 0 && found < p->decls.count && p->decls.data[found].kind == DeclKind::Function;
        if (!by_address) return fail(e, Why::Call);
        object_call = false;
    } else if (object_call || named_kind == DeclKind::Var || named_kind == DeclKind::Param || named_kind == DeclKind::TemplateValueParam || named_kind == DeclKind::VarTemplate) {
        known = eval(&read, callee_node, &callee_value, depth + 1);
        if (known && function_address_value(s, callee_value)) {
            found = static_cast<u32>(callee_value.bits);
            inst = static_cast<u32>(callee_value.bits >> 32);
            by_address = found != 0 && found < p->decls.count && p->decls.data[found].kind == DeclKind::Function;
            object_call = object_call && !by_address;
        }
        // (A lambda, also one that a function gave, "constexpr auto add5 = adder(5);"; or what a variable template's instance holds.)
        if (known && (is_closure_value(s, callee_value) || is_record_value(s, callee_value))) object_call = true;
    }
    if (object_call) {
        int done = object_operator_call(e, read, known, callee_value, callee_node, first_arg, subscript ? u32{kNameOperatorSubscript} : u32{kNameOperatorCall}, &found, &inst, &this_value, wanted, out, depth);
        if (done >= 0) return done == 1;
    }
    if (first_arg == 0 && !object_call && is_constant_evaluated_call(s, callee)) {
        *out = bool_value(s, true);
        return true;
    }
    if (first_arg == 0 && !object_call) {
        int placed = place_call(e, callee, out);
        if (placed != 0) return placed > 0;
    }
    if (first_arg != 0 && !object_call && is_address_builtin(s, callee) && p->nodes.data[first_arg].next == 0) {
        // ("&x", whatever operator& x's class has.)
        u32 of = first_arg;
        while (p->nodes.data[of].kind == NodeKind::Paren && p->nodes.data[of].first != 0) of = p->nodes.data[of].first;
        e->addressed = of;
        if (element_address(e, of, out, depth)) return true;
        if (e->why != Why::None) return false;
        return referred_place(e, of, out) || scalar_address(e, of, out, depth) || object_address(e, of, out, depth) || variable_address(e, of, out) || fail(e, Why::Call);
    }
    if (!object_call) {
        int folded = floating_builtin_call(e, callee, first_arg, out, depth);
        if (folded != 0) return folded > 0 || fail(e, Why::Constant);
        int counted = string_length_call(e, callee, first_arg, out, depth);
        if (counted != 0) return counted > 0 || fail(e, Why::Constant);
        int copied = copy_bytes_call(e, callee, first_arg, out, depth);
        if (copied != 0) return copied > 0 || fail(e, Why::Constant);
        int expected = expect_call(e, callee, first_arg, out, depth);
        if (expected == 0) expected = constant_p_call(e, callee, first_arg, out, depth);
        if (expected == 0) expected = classify_type_call(e, callee, first_arg, out);
        if (expected == 0) expected = lock_free_call(e, callee, first_arg, out, depth);
        if (expected != 0) return expected > 0 || fail(e, Why::Constant);
    }
    u32 captured = 0;
    if (QualType closure = !object_call ? callee_closure(e, callee, &captured) : 0; closure != 0) {
        Value held = make_value(0, 64, true);
        held.type = closure;
        held.object = captured;
        e->returned_place = wanted;
        return call_closure_value(e, held, first_arg, out, depth);
    }
    u32 typed_choice = 0;  // (the function the call's typing chose, a template's with its arguments in `inst`)
    u32 named_object = 0;  // (the variable the object is, "Vertex_class_data_.base()", where held here)
    if (object_call || by_address) {
        // (Found above.)
    } else if (callee.kind == NodeKind::Member) {
        // "object.f(args)" where the object is a variable of a class: the class's function of
        // that name, run with the object as "this" where the object is held here.
        const PpToken& name = tok_at(s, callee.tok);
        const Node object = callee.first != 0 ? p->nodes.data[callee.first] : Node{};
        const bool arrow = callee.op == static_cast<u16>(Tok::Arrow);
        if (callee.first != 0 && !arrow && operator_name_at(s, callee.tok) == kNameOperatorCall) {
            // "f.operator()(args)", "f.template operator()<T>(args)" of a lambda's closure.
            Value closure = {};
            Eval probe = *e;
            if (eval(&probe, callee.first, &closure, depth + 1) && is_closure_value(s, closure)) {
                *e = probe;
                if (!unevaluated_explicit_args(s, callee_node, e->env)) return fail(e, Why::Call);
                e->returned_place = wanted;
                return call_closure_value(e, closure, first_arg, out, depth);
            }
            // (Or a class's own "operator()", as any member function.)
        }
        // (An operator function called by its name too, "a.operator+(b)".)
        const u32 member_name = name.kind == Tok::Identifier && name.reserved == 0 ? name.ident : operator_name_at(s, callee.tok);
        if (member_name == 0 && kw_at(s, callee.tok) == Kw::operator_ && callee.first != 0 && !arrow && first_arg == 0) {
            e->returned_place = wanted;
            return named_conversion_call(e, callee, out, depth);
        }
        // (Not one given template arguments, "f.template operator()<T>(x)": they are not read here.)
        const u32 symbols = member_name == kNameOperatorCall || member_name == kNameOperatorSubscript ? 2 : 1;
        if (member_name >= kNameSpecial && !tok_is(s, callee.tok + 1 + symbols, Tok::LParen)) return fail(e, Why::Call);
        if (callee.first == 0 || member_name == 0) return fail(e, Why::Call);
        // An object that is no variable, "S{p, n}.f()" or "g().f()": made here, then its
        // function run on it.
        Value made = {};
        QualType pointed_to = 0;
        if (arrow) {
            // (By the class's own operator->, "owner->f()".)
            const int through = object_through_arrow(e, callee.first, &made, &pointed_to, depth);
            if (through == 0) return false;
            if (through < 0) {
                // "p->f()" of a pointer to an object held here: run on that object. (Which function a virtual
                // one's call runs, run_function has the object say.)
                QualType element = 0;
                TypeKind as = TypeKind::None;
                const u64 stride = class_stride(e, callee.first, &element, &as, depth);
                Value pointer = {};
                if (stride == 0 || as != TypeKind::Pointer) return fail(e, Why::Call);
                Why layout_why = Why::None;
                const Type ec = canonical_type(s, element);
                const RecordLayout* layout = layout_of(s, ec.a, ec.d, &layout_why);
                if (layout == nullptr || !eval(e, callee.first, &pointer, depth + 1) || (!is_record_value(s, pointer) && !object_at(e, pointer, element, stride, &made) && !opaque_variable_block(s, pointer.object))) {
                    return fail(e, Why::Call);
                }
                if (is_record_value(s, pointer) || made.object == 0) made = pointer;
                if (!is_record_value(s, made)) made.type = canonical(s, element) & ~kQualMask;  // (an object of a variable whose contents are not known)
                const QualType held = expression_type(e, callee.first, depth + 1);
                const Type hc = held != 0 && !is_unresolved(s, held) ? canonical_type(s, held) : Type{};
                pointed_to = hc.kind == TypeKind::Pointer && (qt_quals(canonical(s, hc.a)) & kQualConst) ? element | kQualConst : element;
            }
        } else if (object.kind != NodeKind::Name) {
            if (!eval_referent(e, callee.first, &made, depth + 1)) {
                if (e->why == Why::Constant) e->why = Why::Call;
                return false;
            }
            if (!is_record_value(s, made)) return fail(e, Why::Call);
        }
        QualType object_type = arrow ? pointed_to : object.kind == NodeKind::Name ? expression_type(e, callee.first, depth + 1) : made.type;
        Type oc = object_type != 0 && !is_unresolved(s, object_type) ? canonical_type(s, object_type) : Type{};
        const_object = object_type != 0 && !is_unresolved(s, object_type) && (qt_quals(canonical(s, object_type)) & kQualConst);
        if (oc.kind == TypeKind::LValueRef || oc.kind == TypeKind::RValueRef) {
            const_object = (qt_quals(canonical(s, oc.a)) & kQualConst) != 0;
            oc = canonical_type(s, oc.a);
        }
        if (oc.kind != TypeKind::Record && object.kind == NodeKind::Name && !arrow) oc = held_class(e, callee.first, depth);
        Why why = Why::None;
        // ("x.Base::f()": looked for in that class, and run on that part of the object.)
        QualType qualifier = 0;
        if (tok_is(s, callee.tok - 1, Tok::ColonColon)) {
            qualifier = oc.kind == TypeKind::Record ? named_class(e, callee, type_record(s, oc.a, oc.d)) : 0;
            if (qualifier == 0) return fail(e, Why::Call);
            oc = canonical_type(s, qualifier);
        }
        if (oc.kind != TypeKind::Record || lookup_in_class(s, oc.a, oc.d, member_name, &found, &inst, &why, 0) != Found::Yes) return fail(e, Why::Call);
        // The object, where it is one held here (a constant's, or a local's): what the
        // function's body reads of "this".
        Eval probe = *e;
        Value object_value = {};
        if (names_variable(s, found)) {
            // ("x.Twice(3)" of a member that is a lambda, an object of a class or a pointer to a function.)
            const int called = call_value(e, callee_node, first_arg, wanted, &found, &inst, &this_value, &by_address, out, depth);
            if (called >= 0) return called == 1;
            object_call = !by_address;
            qualifier = 0;
        } else if (object.kind != NodeKind::Name || arrow) {
            this_value = made;
        } else if (eval(&probe, callee.first, &object_value, depth + 1) && is_record_value(s, object_value)) {
            this_value = object_value;
            named_object = callee.first;
        } else if (Eval quiet = *e; oc.kind == TypeKind::Record && variable_address(&quiet, callee.first, &object_value)) {
            // (A variable whose contents are not known, "Vertex_class_data_.base()": a function
            // that reads none of it, returning its address, "return this;".)
            this_value = object_value;
            this_value.type = canonical(s, object_type) & ~kQualMask;
        }
        part_of_base(s, qualifier, &this_value);
    } else {
        if (int done = base_assign_call(e, callee, first_arg, out, depth); done >= 0) return done == 1;
        Why saved = e->why;
        u8 never = e->never;
        u32 found_by_arguments = 0;
        u32 found_inst = 0;
        if (!resolve_name(e, callee, &found, &inst)) {
            // (A name ordinary lookup does not find, found in the arguments' namespaces,
            // "to_bool(IsCommon)" of an enumeration in another namespace: the function the
            // call's typing chose.)
            // (Or an operator function called by its name, "ns::operator*(a, 2)", which is not looked for here.)
            if ((callee.extra == 0 || callee.extra == callee.tok || kw_at(s, callee.tok) == Kw::operator_) && call_node != 0 && operator_function(s, call_node, e->env, &found_by_arguments, &found_inst, nullptr)) {
                e->why = saved;
                e->never = never;
                found = found_by_arguments;
                inst = found_inst;
                typed_choice = found;
            } else {
                // Which function is meant is not known: that is a call this stage cannot make.
                if (e->why == Why::Constant) e->why = saved == Why::None ? Why::Call : saved;
                return false;
            }
        }
        // (A function that the arguments' namespaces, an inline namespace or a using-directive adds is the one the call's typing chose.)
        u32 chosen = 0;
        u32 chosen_inst = 0;
        if (found != 0 && call_node != 0 && p->scopes.data[p->decls.data[found].scope].kind == ScopeKind::Namespace &&
            operator_function(s, call_node, e->env, &chosen, &chosen_inst, nullptr) && chosen != 0 &&
            (p->decls.data[found].kind == DeclKind::UsingDecl || p->decls.data[chosen].scope != p->decls.data[found].scope ||
             ((p->decls.data[chosen].flags & kDeclFriend) && chosen > found))) {
            typed_choice = chosen;
            found = chosen;
            inst = chosen_inst;
        }
        if (found != 0 && callee_var == 0 && names_variable(s, found)) {
            // ("T::Twice(3)" of a static member that is a lambda.)
            const int called = call_value(e, callee_node, first_arg, wanted, &found, &inst, &this_value, &by_address, out, depth);
            if (called >= 0) return called == 1;
            object_call = !by_address;
        }
        // ("f()" naming a member function, in another of the same object's: that object.)
        if (found != 0 && !object_call && !by_address && p->scopes.data[p->decls.data[found].scope].kind == ScopeKind::Class && is_record_value(s, e->this_value)) {
            this_value = e->this_value;
            part_of_base(s, named_class(e, callee, this_value.type), &this_value);
            // (Its object is that function's, const in a const member function.)
            u32 of = e->env.of;
            if (of != 0 && p->decls.data[of].kind == DeclKind::Function) {
                QualType of_type = decl_type(s, of, e->env.inst);
                const_object = of_type != 0 && !is_unresolved(s, of_type) && (canonical_type(s, of_type).flags & kTypeConst);
            }
        }
        if (found != 0 && callee.extra != 0 && callee.extra != callee.tok && p->scopes.data[p->decls.data[found].scope].kind == ScopeKind::Class &&
            !(p->decls.data[found].flags & kDeclFriend) && no_this_here(s, e->env.of)) {
            // "Q::value()" of member functions none of which is static, from where there is no
            // object at all (a partial specialization's arguments): no call, as substitution
            // fails ([expr.prim.id]/3).
            bool any_static = false;
            bool any_function = false;
            u32 scope = p->decls.data[found].scope;
            for (u32 x = found, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
                const Decl& xd = p->decls.data[x];
                if (xd.scope != scope || xd.name != p->decls.data[found].name) continue;
                u32 fn = xd.kind == DeclKind::FunctionTemplate ? xd.target : x;
                if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function) {
                    any_static = true;  // (something else of that name: not judged here)
                    continue;
                }
                any_function = true;
                if (is_static_member(s, fn)) any_static = true;
            }
            if (any_function && !any_static) return fail(e, Why::Substitution);
        }
    }
    // The arguments' values.
    Value args[16];  // plain-data-ok: filled below up to `argc`
    u32 arg_nodes[16];  // plain-data-ok: filled below up to `argc`
    Value places[16];  // plain-data-ok: filled below up to `argc`
    QualType place_types[16];  // plain-data-ok: filled below up to `argc`, of those with a place
    u32 argc = 0;
    u32 expanded = 0;  // which are a pack's elements
    u32 list_args = 0;  // which are braces made an array (list_array)
    u32 unread_args = 0;  // which are arrays of static storage, only referred to (not read)
    u32 empty_args = 0;  // which are "{}", or braces of no one type: what they make is known once the function is
    u32 one_args = 0;  // which are "{x}"
    u32 placed = 0;  // whose place eval_argument gave
    Attempt lists_wrote = {};  // whether an argument in braces, or one after it, wrote something
    QualType only_type = 0;    // of the one function of the name, for braces made in their turn
    if (list_in_turn(e, first_arg) && p->decls.data[found].kind == DeclKind::Function) {
        const u32 before = p->decls.data[found].prev_named;
        if (before == 0 || p->decls.data[before].scope != p->decls.data[found].scope) only_type = decl_type(s, found, inst);
    }
    u32 named_by_types = 0;  // the function the arguments' types choose, where braces are made in their turn by its parameters
    if (only_type == 0 && list_in_turn(e, first_arg)) {
        // (What the function is called on, with its const and whether it is a temporary.)
        Expr on = {};
        on.category = kLvalue;
        const bool member = is_record_value(s, this_value);
        if (member) {
            on.type = const_object ? this_value.type | kQualConst : this_value.type;
            if (callee.kind == NodeKind::Member) {
                bool invalid = false;
                Expr told = unevaluated_expr(s, callee.first, e->env, &invalid);
                if (!invalid && told.type != 0 && !is_unresolved(s, told.type) && static_cast<Tok>(callee.op) == Tok::Arrow) {
                    // ("p->": what the pointer points to, an lvalue. "this->" in a const member function: a const one.)
                    Type pointer = canonical_type(s, told.type);
                    if (pointer.kind == TypeKind::LValueRef || pointer.kind == TypeKind::RValueRef) pointer = canonical_type(s, pointer.a);
                    told.type = pointer.kind == TypeKind::Pointer ? pointer.a : 0;
                    told.category = kLvalue;
                }
                if (!invalid && told.type != 0 && !is_unresolved(s, told.type)) on = told;
            }
        }
        only_type = function_by_types(e, found, inst, member ? &on : nullptr, callee.tok, first_arg, &named_by_types);
    }
    const Type only_fn = only_type != 0 && !is_unresolved(s, only_type) ? canonical_type(s, only_type) : Type{};
    for (u32 arg = first_arg; arg != 0; arg = p->nodes.data[arg].next) {
        if (p->nodes.data[arg].kind == NodeKind::Pack) {
            // "f(Args...)": an argument for each of the pack's elements.
            u32 before = argc;
            for (u32 k = before; k < 16; ++k) places[k] = {};
            if (!expanded_args(e, arg, args, nullptr, &argc, 16, depth, places, place_types)) return fail(e, Why::Call);
            for (u32 k = before; k < argc; ++k) {
                arg_nodes[k] = p->nodes.data[arg].first;
                expanded |= 1u << k;
            }
            continue;
        }
        if (argc >= 16) return fail(e, Why::Call);
        arg_nodes[argc] = arg;
        if (const Node an = p->nodes.data[arg]; an.kind == NodeKind::Unary && static_cast<Tok>(an.op) == Tok::Amp) {
            QualType held = expression_type(e, arg, depth + 1);
            if (held != 0 && !is_unresolved(s, held) && canonical_type(s, held).kind == TypeKind::MemberPointer &&
                canonical_type(s, canonical_type(s, held).a).kind == TypeKind::Function) {
                args[argc] = {};
                args[argc].type = canonical(s, held) & ~kQualMask;
                ++argc;
                continue;
            }
        }
        const QualType cls = argc < only_fn.c && only_fn.kind == TypeKind::Function && p->nodes.data[arg].kind == NodeKind::InitList ? class_of_parameter(s, s->type_lists.data[only_fn.b + argc]) : 0;
        if (cls != 0) {
            if (e->cells == nullptr || !local_object(e, cls, arg, &args[argc], depth + 1)) return fail(e, Why::Call);
            places[argc] = {};
            ++argc;
            continue;
        }
        if (e->frame != nullptr && read_last(p, arg)) {
            // (One whose items write is evaluated once, for the parameter.)
            args[argc] = {};
            empty_args |= 1u << argc;
            ++argc;
            continue;
        }
        if (p->nodes.data[arg].kind == NodeKind::InitList && (p->nodes.data[arg].first != p->nodes.data[arg].last ||
                                                             (p->nodes.data[arg].first != 0 && p->nodes.data[p->nodes.data[arg].first].kind == NodeKind::Pack))) {
            const Why why = e->why;
            const u8 never = e->never;
            Attempt attempt = {};
            attempt_begin(e, &attempt);
            const bool listed = list_array(e, arg, &args[argc], depth);
            attempt_end(e, &attempt);
            if (listed) lists_wrote.wrote = lists_wrote.wrote || attempt.wrote;
            if (listed) lists_wrote.made = lists_wrote.made || attempt.made;
            else attempt_again(e, attempt);
            if (listed) {
                list_args |= 1u << argc;
                ++argc;
                continue;
            }
            e->why = why;
            e->never = never;
            args[argc] = {};
            empty_args |= 1u << argc;
            ++argc;
            continue;
        }
        if (p->nodes.data[arg].kind == NodeKind::InitList && p->nodes.data[arg].first == 0) {
            args[argc] = {};
            empty_args |= 1u << argc;
            ++argc;
            continue;
        }
        u8 never = e->never;
        Attempt attempt = {};
        attempt_begin(e, &attempt);
        const bool worked_out = eval_argument(e, arg, &args[argc], &places[argc], &place_types[argc], depth);
        attempt_end(e, &attempt);
        const bool with_lists = p->nodes.data[arg].kind == NodeKind::InitList || (empty_args | list_args | one_args) != 0;
        lists_wrote.wrote = lists_wrote.wrote || (attempt.wrote && with_lists);
        lists_wrote.made = lists_wrote.made || (attempt.made && with_lists);
        if (!worked_out && p->nodes.data[arg].kind == NodeKind::InitList && p->nodes.data[p->nodes.data[arg].first].kind == NodeKind::InitList) {
            // ("{{}}", no value by itself: made once the function is known.)
            attempt_again(e, attempt);
            e->why = Why::None;
            e->never = never;
            args[argc] = {};
            empty_args |= 1u << argc;
            ++argc;
            continue;
        }
        if (!worked_out) {
            // A pointer to member ("&S::m", "P{}"): its type alone, for a function that does
            // not read it (Unreal's TIsMemberPointerToFunction). Reading it fails.
            QualType held = expression_type(e, arg, depth + 1);
            if (held != 0 && !is_unresolved(s, held) && canonical_type(s, held).kind == TypeKind::MemberPointer) {
                e->why = Why::None;
                e->never = never;
                args[argc] = {};
                args[argc].type = canonical(s, held) & ~kQualMask;
                ++argc;
                continue;
            }
            // An array that is not a constant ("static const int T[] = {...}", or a block's own),
            // for a reference to an array, "std::size(T)": its type alone, for a function that
            // only counts it, as a reference to an object not known is, [expr.const]/10 (P2280).
            // (Reading it fails; for any other parameter the call fails, below.)
            u32 named = arg;
            for (u32 steps = 0; named != 0 && steps < 8 && p->nodes.data[named].kind == NodeKind::Paren; ++steps) named = p->nodes.data[named].first;
            const Type ht = held != 0 && !is_unresolved(s, held) ? canonical_type(s, held) : Type{};
            QualType array = ht.kind == TypeKind::LValueRef ? canonical(s, ht.a) : (ht.kind == TypeKind::Array ? canonical(s, held) : 0);
            if (array != 0 && canonical_type(s, array).kind == TypeKind::Array && !(canonical_type(s, array).flags & kTypeIncomplete) && named != 0 &&
                p->nodes.data[named].kind == NodeKind::Name && p->nodes.data[named].ref != 0 && p->decls.data[p->nodes.data[named].ref].kind == DeclKind::Var) {
                e->why = Why::None;
                e->never = never;
                args[argc] = {};
                args[argc].type = array & ~kQualMask;
                unread_args |= 1u << argc;
                ++argc;
                continue;
            }
            if (takes_value(e, call_node, argc)) note_read(e, arg);
            if (e->why == Why::Constant) e->why = Why::Call;
            return false;
        }
        // (A slot of an object no one has written, "B x{}; f(x.w[1])": zero, of the type the
        // argument has.)
        if (args[argc].width == 0 && args[argc].object == 0 && args[argc].type == 0) unset_as_zero(e, arg, &args[argc], depth);
        if (places[argc].width != 0) placed |= 1u << argc;
        if (p->nodes.data[arg].kind == NodeKind::InitList) one_args |= 1u << argc;
        ++argc;
    }
    // The template arguments written in the call, if any.
    Temp args_temp = temp_begin(&s->scratch);
    Array<TArg> written = {};
    written.init(&s->scratch, 8);
    {
        u32 less = callee.tok + 1;
        Why why = Why::None;
        bool ok = true;
        if (tok_is(s, less, Tok::Less) && skip_template_args(s, less) != 0) ok = read_template_args(s, less, e->env, &written, &why);
        for (u32 i = 0; ok && i < written.count; ++i) {
            if (written.data[i].kind == ArgKind::Type) written.data[i].type = canonical(s, written.data[i].type);
            if (arg_is_dependent(s, written.data[i])) ok = false;
        }
        if (!ok) {
            temp_end(args_temp);
            return fail(e, why == Why::None ? Why::Call : why);
        }
    }
    // The candidates: the functions of that name declared in the same scope that take this many
    // arguments, each of an integer type or of a type the call's arguments decide. Overload
    // resolution proper needs the arguments' types; here there must be just one candidate.
    u32 chosen = 0;
    u32 body_inst = 0;
    QualType fn_type = 0;
    bool ambiguous = false;
    u32 best_exact = 0;
    bool chosen_by_ellipsis = false;
    bool chosen_by_pack = false;
    bool chosen_is_template = false;
    bool chosen_const = false;
    u32 chosen_template = 0;
    // (A using-declaration in a class, "using _Primary_char_traits::copy;" of MSVC's
    // _Narrow_char_traits: the base's functions of that name, in the base's instance.)
    if (p->decls.data[found].kind == DeclKind::UsingDecl && p->scopes.data[p->decls.data[found].scope].kind == ScopeKind::Class) {
        u32 named = found;
        u32 named_inst = inst;
        if (using_base_function(s, &named, &named_inst)) {
            found = named;
            inst = named_inst;
        }
    }
    // ("using test::to_bool;" in a namespace: the functions of that name where they are declared.)
    for (u32 hops = 0; hops < 4 && p->decls.data[found].kind == DeclKind::UsingDecl && p->decls.data[found].target != 0 &&
                       p->scopes.data[p->decls.data[found].scope].kind != ScopeKind::Class;
         ++hops) {
        found = p->decls.data[found].target;
    }
    // (The one the types chose alone is the candidate: the values, objects made of braces, would not choose it again.)
    if (named_by_types != 0) found = named_by_types;
    u32 scope = p->decls.data[found].scope;
    u32 steps = 0;
    // (Each candidate there is taken away by substitution failing, in its deduction or its
    // type: no call, as an answer, "EnIf<IsSer<T>(), A&>::Type" of an IsSer that is not there
    // for T.)
    u32 candidates = 0;
    u32 substitution_failed = 0;
    // Those that take the arguments. Of more than one overload resolution proper says which is called, below, or
    // where that one converts a number from or to a floating type, "Rad(90)" of "Rad(float)".
    u32 takes[16];  // plain-data-ok: filled below up to `take_count`
    u32 take_count = 0;
    bool converts = false;  // the one chosen does
    // (One takes an argument by a class's conversion function, or braces, which are not weighed here.)
    bool unweighed = (empty_args | one_args) != 0;
    bool undecided = false;  // a template whose arguments could not all be told
    bool zero_to_pointer = false;  // one of them takes a number of value 0 as a pointer
    // (Called by its address: that function alone, not others of its name.)
    for (u32 x = found; x != 0 && steps < 256; x = by_address || named_by_types != 0 ? 0 : p->decls.data[x].prev_named, ++steps) {
        const Decl d = p->decls.data[x];
        if (d.scope != scope || (d.kind != DeclKind::Function && d.kind != DeclKind::FunctionTemplate)) continue;
        u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : x;
        if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function) continue;
        if (d.kind != DeclKind::FunctionTemplate && written.count != 0 && fn != typed_choice) continue;
        ++candidates;
        u32 params = 0;
        bool pack = false;
        bool defaulted = true;  // each parameter past the arguments has a default argument
        for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
            if (p->decls.data[c].kind != DeclKind::Param) continue;
            // (A requires-expression's or a lambda's parameters in the body are not the function's.)
            if (foreign_param(p, c)) continue;
            if (params >= argc && p->decls.data[c].init == 0) defaulted = false;
            ++params;
            if (p->decls.data[c].flags & kDeclPack) pack = true;
        }
        // The counts must agree, but for default arguments, taken by a function that is no
        // template. (A C variadic function, "Test(...)", takes any more there are: what it is
        // given there it cannot read.)
        // (A parameter pack, the last: any number of arguments past the others. A function that is no
        // template has the types its class's pack gives, "add(sz, size_type<Ts>... counts)": their
        // number is checked with its type below.)
        if (pack && argc + 1 < params) continue;
        if (!pack && argc < params && !defaulted) continue;
        // The instance the body is read in: for a template, one that holds the arguments
        // written in the call. A template parameter that is deduced has none there, and a
        // function parameter declared with it keeps the value it is given.
        u32 candidate_inst = inst;
        if (d.kind == DeclKind::FunctionTemplate) {
            // Its other parameters deduced from the arguments, as far as a value says what type
            // it has: that is where a template's constraint takes it away ("Max(T, U)" with
            // T and U required to differ). If that is not decided, the written ones alone.
            // (Not on the stack: this function's frame is there once for each call inside a call.)
            Temp typed_temp = temp_begin(&s->scratch);
            Expr* typed = push_array_zero<Expr>(&s->scratch, argc);
            bool all_typed = true;
            for (u32 i = 0; i < argc; ++i) {
                const Value& v = args[i];
                if (unread_args & (1u << i)) {
                    // (An array only referred to: of its type, an lvalue.)
                    typed[i].type = array_type_of(e, arg_nodes[i], depth);
                    if (typed[i].type == 0) typed[i].type = v.type;
                    typed[i].category = kLvalue;
                    continue;
                }
                // (An object of a class: of its type, as a temporary is, "query(tracked_t())"
                // deducing P of "P&&".)
                if (v.object != 0 && !is_record_value(s, v) && !is_closure_value(s, v)) {
                    // (A local array, "f(w)" for "unsigned (&)[M]": of the array's type.)
                    if (list_args & (1u << i)) {
                        // (A list in braces: its elements, all of one type, for a
                        // std::initializer_list or a reference to an array to deduce from.)
                        const Type lt = canonical_type(s, v.type);
                        typed[i].type = lt.a;
                        typed[i].category = kLvalue;
                        typed[i].is_list = true;
                        typed[i].list_uniform = true;
                        typed[i].list_count = static_cast<u8>(lt.b < 255 ? lt.b : 255);
                        typed[i].list_category = kPrvalue;
                        continue;
                    }
                    typed[i].type = array_type_of(e, arg_nodes[i], depth);
                    typed[i].category = kLvalue;
                    // (Or one a call returned a reference to, "Get(Forward<R>(Other))": of the
                    // type it was returned as.)
                    if (typed[i].type == 0 && v.type != 0 && !is_unresolved(s, v.type) && canonical_type(s, v.type).kind == TypeKind::Array) typed[i].type = v.type;
                    if (typed[i].type != 0) continue;
                    // (A pointer into one, "_Get_unwrapped_n(_Dest, _Count)" given a char*: of the
                    // pointer's type, an lvalue if it is named. Or a reference to one, a parameter
                    // "const char (&InName)[N]" given to "copy_n(_InIt, ...)": what it refers to.)
                    QualType held = !(list_args & (1u << i)) ? expression_type(e, arg_nodes[i], depth + 1) : 0;
                    // (Of a reference to an lvalue, "(T&&)Container" with T "const A(&)[N]" in
                    // Unreal's GetDataHelper: an lvalue.)
                    if (held == 0 && !(list_args & (1u << i))) {
                        // (Any other expression, "l.begin()": as the function it is in types it.)
                        bool invalid = false;
                        held = unevaluated_type(s, arg_nodes[i], e->env, &invalid);
                    }
                    bool lvalue_ref = held != 0 && !is_unresolved(s, held) && canonical_type(s, held).kind == TypeKind::LValueRef;
                    if (lvalue_ref) held = canonical_type(s, held).a;
                    if (held != 0 && !is_unresolved(s, held) && (canonical_type(s, held).kind == TypeKind::Pointer || canonical_type(s, held).kind == TypeKind::Array)) {
                        typed[i].type = held;
                        typed[i].category = lvalue_ref || names_lvalue(p, arg_nodes[i]) ? kLvalue : kPrvalue;
                        continue;
                    }
                    all_typed = false;
                }
                typed[i].type = v.type != 0 ? v.type : type_builtin(s, v.width == 64 ? (v.is_unsigned ? Builtin::ULongLong : Builtin::LongLong) : (v.is_unsigned ? Builtin::UInt : Builtin::Int));
                // (A variable of a class: an lvalue of its type, const as it is declared,
                // "ranges::begin(a)" deducing "_Ty&&" as "const array<...>&". Or a name in a
                // template the parser could not look up, "E::_Static_extents": the variable.)
                bool named = is_record_value(s, v) && names_lvalue(p, arg_nodes[i]);
                QualType held = named ? expression_type(e, arg_nodes[i], depth + 1) : 0;
                if (is_record_value(s, v) && (held == 0 || is_unresolved(s, held)) && p->nodes.data[arg_nodes[i]].kind == NodeKind::Name) {
                    Eval quiet = *e;
                    u32 decl = 0;
                    u32 decl_inst = 0;
                    if (resolve_name(&quiet, p->nodes.data[arg_nodes[i]], &decl, &decl_inst) && decl != 0 && p->decls.data[decl].kind == DeclKind::Var) {
                        named = true;
                        held = decl_type(s, decl, decl_inst);
                    }
                }
                if (named) {
                    // (Named, a reference of either kind is an lvalue.)
                    if (held != 0 && !is_unresolved(s, held) &&
                        (canonical_type(s, held).kind == TypeKind::LValueRef || canonical_type(s, held).kind == TypeKind::RValueRef)) {
                        held = canonical_type(s, held).a;
                    }
                    if (held != 0 && !is_unresolved(s, held) && canonical_type(s, held).kind == TypeKind::Record) {
                        typed[i].type = held;
                        typed[i].category = kLvalue;
                    }
                }
            }
            u32 made = 0;
            int deduced = all_typed ? deduce_call(s, x, inst, written.data, written.count, typed, argc, &made) : -1;
            temp_end(typed_temp);
            if (deduced == 0) {
                ++substitution_failed;
                continue;
            }
            // (Not told, "template <class T, int N = sizeof(Traits<T>)>" with Traits<T> not defined: overload resolution proper says, below.)
            undecided = undecided || (all_typed && deduced < 0);
            candidate_inst = deduced == 1 ? made : function_template_inst(s, x, inst, written.data, written.count);
        }
        QualType type = decl_type(s, fn, candidate_inst);
        if (type != 0 && is_unresolved(s, type) && unresolved_why(s, type) == Why::Substitution) {
            ++substitution_failed;
            continue;
        }
        const Type ft = type != 0 ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || ft.c != (pack ? argc : params) || (ft.c < argc && !(ft.flags & kTypeVariadic))) continue;
        bool viable = true;
        bool by_conversion = false;
        u32 exact = 0;  // arguments of a floating type that are the parameter's own
        for (u32 i = 0; i < ft.c && i < argc && viable; ++i) {
            QualType pt = canonical(s, s->type_lists.data[ft.b + i]);
            Type ct = type_of(s, pt);
            // (A reference of the argument's kind is the better: "Forward(T&)" over
            // "Forward(T&&)" for a variable, [over.ics.rank]/3.2.3.)
            if (ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef) exact += (ct.kind == TypeKind::LValueRef) == names_lvalue(p, arg_nodes[i]) ? 1 : 0;
            if (empty_args & (1u << i)) {
                viable = false;
                unweighed = true;
                continue;
            }
            // ("{x}" for a class or a std::initializer_list, and a lambda for a pointer or a bool, neither weighed here.)
            if ((list_args & (1u << i)) && list_element(s, pt) == 0 && of_class(s, pt)) unweighed = true;
            if ((one_args & (1u << i)) && ct.kind != TypeKind::Builtin && ct.kind != TypeKind::Enum && ct.kind != TypeKind::Pointer) unweighed = true;
            if (is_closure_value(s, args[i]) && (ct.kind == TypeKind::Builtin || ct.kind == TypeKind::Enum || ct.kind == TypeKind::Pointer)) {
                viable = false;
                unweighed = true;
                continue;
            }
            if (unread_args & (1u << i)) {
                // (An array only referred to, for a reference to an array of its type.)
                const Type written_as = type_of(s, pt);
                const Type given = canonical_type(s, args[i].type);
                const Type referred = written_as.kind == TypeKind::LValueRef || written_as.kind == TypeKind::RValueRef ? canonical_type(s, written_as.a) : Type{};
                viable = referred.kind == TypeKind::Array && referred.b == given.b && (canonical(s, referred.a) & ~kQualMask) == (canonical(s, given.a) & ~kQualMask);
                continue;
            }
            if (list_args & (1u << i)) {
                // (Braces made an array: for a std::initializer_list of numbers, each converted
                // to its element type.)
                const Type element = list_element(s, pt) != 0 ? canonical_type(s, list_element(s, pt)) : Type{};
                if (element.kind == TypeKind::Builtin || element.kind == TypeKind::Enum) {
                    viable = element.kind == canonical_type(s, canonical_type(s, args[i].type).a).kind;
                    continue;
                }
            }
            if (ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef) ct = canonical_type(s, ct.a);
            if (is_record_value(s, args[i]) || ct.kind == TypeKind::Record || ct.kind == TypeKind::Vector) {
                // (An object of the parameter's class, or a vector of its vector type.)
                if (ct.kind == TypeKind::Record && !is_record_value(s, args[i]) && args[i].object != 0 && e->cells != nullptr) {
                    // (A string or a pointer, for a parameter of a class that converts from it by
                    // a constructor, "Count(TEXT("ab"))" for "FStringView": made from it as the
                    // function is run.)
                    Expr given = pointer_arg_expr(e, arg_nodes[i], depth);
                    viable = given.type != 0 && expr_converts(s, given, type_record(s, ct.a, ct.d)) == 1;
                    continue;
                }
                if (ct.kind == TypeKind::Record) {
                    viable = is_record_value(s, args[i]) && ct.kind == TypeKind::Record && ct.a == canonical_type(s, args[i].type).a && ct.d == canonical_type(s, args[i].type).d;
                    if (!viable && is_record_value(s, args[i]) && (e->cells != nullptr) && canonical_type(s, args[i].type).kind == TypeKind::Record) {
                        // (An object of another class the parameter's converts from, by a
                        // constructor: made from it as the function is run.)
                        Expr given = value_expr(s, args[i]);
                        given.category = kPrvalue;
                        viable = expr_converts(s, given, type_record(s, ct.a, ct.d)) == 1;
                    }
                    const TypeKind given_kind = args[i].type != 0 ? canonical_type(s, args[i].type).kind : TypeKind::Builtin;
                    if (!viable && !is_record_value(s, args[i]) && args[i].width != 0 && e->cells != nullptr &&
                        (given_kind == TypeKind::Builtin || given_kind == TypeKind::Enum)) {
                        // (A number, for a parameter of a class that converts from it by a
                        // constructor, "wide(5)" for "wide(const _Base128&)": made from it as the
                        // function is run.)
                        Expr given = value_expr(s, args[i]);
                        given.category = kPrvalue;
                        viable = expr_converts(s, given, type_record(s, ct.a, ct.d)) == 1;
                    }
                } else {
                    QualType held = canonical(s, pt) & ~kQualMask;
                    if (type_of(s, held).kind == TypeKind::LValueRef || type_of(s, held).kind == TypeKind::RValueRef) held = canonical(s, type_of(s, held).a) & ~kQualMask;
                    viable = is_record_value(s, args[i]) && (canonical(s, args[i].type) & ~kQualMask) == held;
                    unweighed = unweighed || (!viable && (ct.kind == TypeKind::Builtin || ct.kind == TypeKind::Enum || ct.kind == TypeKind::Pointer));
                }
                continue;
            }
            if (ct.kind == TypeKind::Pointer && args[i].object == 0 && args[i].type != 0 && canonical_type(s, args[i].type).kind == TypeKind::Builtin &&
                canonical_type(s, args[i].type).builtin == Builtin::NullPtr) {
                continue;  // (nullptr, for a pointer: "TestHasDefaultConfig<T>(nullptr)")
            }
            if (ct.kind == TypeKind::Pointer && args[i].object == 0 && args[i].bits == 0 && args[i].type != 0 && canonical_type(s, args[i].type).kind == TypeKind::Pointer) {
                // (A null pointer of a pointer type, for a parameter of that type or "void*":
                // "IsCompositePropertyTraits((PropertyTraits*)nullptr)".)
                QualType given = canonical(s, args[i].type) & ~kQualMask;
                const Type pointee = canonical_type(s, ct.a);
                viable = given == (pt & ~kQualMask) || (pointee.kind == TypeKind::Builtin && pointee.builtin == Builtin::Void) || expr_converts(s, value_expr(s, args[i]), pt) == 1;
                continue;
            }
            if (ct.kind == TypeKind::Function && function_address_value(s, args[i])) {
                // (A function, for a parameter that is a reference to a function of its type.)
                const Type pt_type = canonical_type(s, pt);
                QualType target = pt_type.kind == TypeKind::LValueRef || pt_type.kind == TypeKind::RValueRef ? pt_type.a : pt;
                viable = (canonical(s, canonical_type(s, args[i].type).a) & ~kQualMask) == (canonical(s, target) & ~kQualMask);
                continue;
            }
            if (ct.kind == TypeKind::Pointer && function_address_value(s, args[i])) {
                // (A function's address, for a parameter that is a pointer to a function of its type.)
                const Type pt_type = type_of(s, pt);
                QualType target = pt_type.kind == TypeKind::LValueRef || pt_type.kind == TypeKind::RValueRef ? canonical(s, pt_type.a) : pt;
                viable = (canonical(s, args[i].type) & ~kQualMask) == (target & ~kQualMask);
                continue;
            }
            if (ct.kind == TypeKind::Closure) {
                // (A lambda, for a parameter of its closure's type, "filter(X, [](L v) {...})".)
                viable = is_closure_value(s, args[i]) && canonical_type(s, args[i].type).a == ct.a && canonical_type(s, args[i].type).d == ct.d;
                continue;
            }
            if (list_args & (1u << i)) {
                // (Braces made an array: for a reference to an array of their type and length.)
                const Type lt = canonical_type(s, args[i].type);
                viable = ct.kind == TypeKind::Array && ct.b == lt.b && (canonical(s, ct.a) & ~kQualMask) == lt.a;
                // (Of another, "{1, 2}" for three objects of a class: overload resolution proper says, below.)
                if (!viable && ct.kind == TypeKind::Array) unweighed = true;
                continue;
            }
            if (args[i].width == kWidthUnknown) {
                // (A variable's number or pointer, whose value is not known: overload resolution proper says, below.)
                viable = ct.kind != TypeKind::Array;
                unweighed = true;
                continue;
            }
            if (args[i].object != 0 || ct.kind == TypeKind::Pointer || ct.kind == TypeKind::Array) {
                // A pointer into a local array, for a parameter that is a pointer.
                viable = args[i].object != 0 && (ct.kind == TypeKind::Pointer || ct.kind == TypeKind::Array);
                // (Or a number of value 0, which may be a null pointer constant, "f(0)": overload resolution proper says, below.)
                if (ct.kind == TypeKind::Pointer && args[i].object == 0 && args[i].bits == 0 && args[i].width != 0 && !is_floating(s, args[i]) &&
                    (args[i].type == 0 || canonical_type(s, args[i].type).kind == TypeKind::Builtin)) {
                    viable = true;
                    zero_to_pointer = true;
                }
                // (Or a pointer that is not null, for a bool: true.)
                if (args[i].object != 0 && ct.kind == TypeKind::Builtin && ct.builtin == Builtin::Bool) viable = by_conversion = unweighed = true;
                continue;
            }
            if (args[i].width == 0) {
                viable = ct.kind == TypeKind::MemberPointer || ct.kind == TypeKind::Param;
                continue;
            }
            if (ct.kind == TypeKind::MemberPointer && null_constant(s, args[i])) continue;
            if (args[i].type != 0 && !is_unresolved(s, args[i].type) && canonical_type(s, args[i].type).kind == TypeKind::MemberPointer) {
                const bool same = ct.kind == TypeKind::MemberPointer && (canonical(s, pt) & ~kQualMask) == (canonical(s, args[i].type) & ~kQualMask);
                viable = same || ct.kind == TypeKind::Param || (ct.kind == TypeKind::Builtin && ct.builtin == Builtin::Bool);
                if (same) ++exact;
                continue;
            }
            // (An integer for a parameter of an integer type, a floating value for one of a
            // floating type: so that "f(int)" and "f(float)" are not both chosen.)
            bool floating = ct.kind == TypeKind::Builtin && (ct.builtin == Builtin::Float || ct.builtin == Builtin::Double || ct.builtin == Builtin::LongDouble);
            if (is_floating(s, args[i])) {
                by_conversion = by_conversion || (ct.kind == TypeKind::Builtin && builtin_is_integer(ct.builtin));
                viable = floating || by_conversion || ct.kind == TypeKind::Param;
                // (One of the argument's own floating type is the better: "f(float)" over
                // "f(double)" for a float.)
                if (floating && ct.builtin == canonical_type(s, args[i].type).builtin) ++exact;
                continue;
            }
            // (A nullptr_t converts to no integer, nor to an enum: only to a pointer, handled above, or itself.)
            if (args[i].type != 0 && !is_unresolved(s, args[i].type) && canonical_type(s, args[i].type).kind == TypeKind::Builtin && canonical_type(s, args[i].type).builtin == Builtin::NullPtr) {
                viable = ct.kind == TypeKind::Param || (ct.kind == TypeKind::Builtin && ct.builtin == Builtin::NullPtr);
                continue;
            }
            by_conversion = by_conversion || floating;
            viable = floating || ct.kind == TypeKind::Param || ct.kind == TypeKind::Enum || (ct.kind == TypeKind::Builtin && builtin_is_integer(ct.builtin));
            // (A pointer, null here, converts to no integer or enumeration but a bool: "f(unsigned long long)" is not
            // a candidate for "static_cast<int*>(nullptr)".)
            if (viable && args[i].type != 0 && !is_unresolved(s, args[i].type) && canonical_type(s, args[i].type).kind == TypeKind::Pointer &&
                ct.kind != TypeKind::Param && !(ct.kind == TypeKind::Builtin && ct.builtin == Builtin::Bool)) {
                viable = false;
            }
            // (Likewise an integer of the parameter's own type: "f(unsigned)" over
            // "f(unsigned long long)" for 4u.)
            if (viable && ct.kind == TypeKind::Builtin && of_builtin(s, args[i], ct.builtin)) ++exact;
        }
        if (!viable) continue;
        if (p->decls.data[fn].init != 0 && candidate_inst != 0 && p->decls.data[fn].parent != 0 &&
            p->decls.data[p->decls.data[fn].parent].kind == DeclKind::FunctionTemplate) {
            // An instance the program specializes itself, "template <> constexpr bool
            // Supported<double>() { return true; }" in the class after the call (GameplayCameras'
            // IsSupportedBlendableParameterType): that specialization's body, not the template's.
            u32 special = definition_of(s, fn, candidate_inst);
            if (special != 0 && special != fn && p->decls.data[special].init != 0) fn = special;
        }
        if (p->decls.data[fn].init == 0) {
            // Declared here and defined after, "template <class... A> template <EFlags F>
            // constexpr int32 TInfo<A...>::First() {...}" for a static member's initializer an
            // instance reads later: that definition. (Defined nowhere: not followed.)
            // (Or a pure virtual one, which the object's class overrides: run_function finds what does.)
            u32 defined = definition_of(s, fn, candidate_inst);
            const bool found_body = defined != 0 && defined != fn && p->decls.data[defined].init != 0;
            if (!found_body && !(is_record_value(s, this_value) && is_virtual_function(s, fn, candidate_inst))) continue;
            if (found_body) fn = defined;
            // (The same function as one chosen already, found again by its definition: not
            // another candidate.)
            if (fn == chosen) continue;
        } else if (fn == chosen) {
            // (Its definition, after a declaration of it was chosen, "constexpr int h(int);
            // constexpr int h(int a) {...}": the one, read in its own instance.)
            body_inst = candidate_inst;
            fn_type = type;
            continue;
        }
        if (take_count < 16) takes[take_count] = fn;
        ++take_count;
        // (One that takes every number as it is, or as another of its kind, before one that does not.)
        if (chosen != 0 && by_conversion && !converts) continue;
        if (chosen != 0 && !by_conversion && converts) {
            chosen = 0;
            ambiguous = false;
        }
        converts = by_conversion;
        // (A match by "..." is worse than any other, [over.ics.rank]/2.)
        bool by_ellipsis = ft.c != argc;
        if (chosen != 0 && by_ellipsis && !chosen_by_ellipsis) continue;
        if (chosen != 0 && !by_ellipsis && chosen_by_ellipsis) chosen = 0;
        chosen_by_ellipsis = by_ellipsis;
        // (Of two templates, one without a parameter pack is the more specialized:
        // "Max(T, T)" over "Max(T, A...)", [temp.deduct.partial]/11.)
        if (d.kind != DeclKind::FunctionTemplate) pack = false;
        if (chosen != 0 && !by_ellipsis && pack && !chosen_by_pack) continue;
        if (chosen != 0 && !by_ellipsis && !pack && chosen_by_pack) chosen = 0;
        chosen_by_pack = pack;
        if (chosen != 0 && exact < best_exact) continue;
        // (Of two as good, one that is no template's is the better, [over.match.best]/2.4:
        // "First(TH<void>)" over "template <class O, class... Os> First(TH<O, Os...>)".)
        bool is_template = d.kind == DeclKind::FunctionTemplate;
        if (chosen != 0 && exact == best_exact && is_template && !chosen_is_template) continue;
        bool replaces = chosen != 0 && exact == best_exact && !is_template && chosen_is_template;
        bool is_const = (ft.flags & kTypeConst) != 0;
        if (chosen != 0 && exact == best_exact && is_template == chosen_is_template && is_const != chosen_const && is_record_value(s, this_value)) {
            // (Member functions that differ in "const" alone: the one for the object's.)
            if (is_const != const_object) continue;
            replaces = true;
        }
        if (chosen != 0 && exact == best_exact && is_template && chosen_is_template && !ambiguous) {
            // (Of two templates, the more specialized, [temp.func.order]: "Second<O>(TH<void>)"
            // over "Second<O, I, Is...>(TH<I, Is...>)".)
            int order = function_template_order(s, x, chosen_template, argc);
            if (order > 0) continue;
            replaces = order < 0;
        }
        ambiguous = chosen != 0 && exact == best_exact && !replaces;
        chosen_is_template = is_template;
        chosen_const = is_const;
        chosen_template = is_template ? x : 0;
        best_exact = exact;
        chosen = fn;
        body_inst = candidate_inst;
        fn_type = type;
    }
    temp_end(args_temp);
    undecided = undecided && candidates > 1;
    if (chosen == 0 && !by_address && call_node != 0) {
        // (One that is not among those looked at, of a base that a using-declaration names, or found by its arguments alone: as the call was typed.)
        u32 fn = 0;
        u32 fn_inst = 0;
        if (operator_function(s, call_node, e->env, &fn, &fn_inst, nullptr) && p->decls.data[fn].scope != scope) {
            const u32 defined = definition_of(s, fn, fn_inst);
            chosen = defined != 0 ? defined : fn;
            body_inst = fn_inst;
            fn_type = decl_type(s, chosen, fn_inst);
            ambiguous = fn_type == 0 || is_unresolved(s, fn_type) || canonical_type(s, fn_type).kind != TypeKind::Function;
            unweighed = true;
        }
    }
    if ((converts || zero_to_pointer || unweighed || undecided || take_count > 1) && !by_address) {
        u32 fn = 0;
        u32 fn_inst = 0;
        if (take_count <= 16 && call_node != 0 && operator_function(s, call_node, e->env, &fn, &fn_inst, nullptr)) {
            const u32 defined = definition_of(s, fn, fn_inst);
            if (defined != 0) fn = defined;
            bool taken = unweighed || undecided;
            for (u32 i = 0; i < take_count; ++i) taken = taken || takes[i] == fn;
            // (One that a using-declaration brings in is not among those looked at.)
            taken = taken || p->decls.data[fn].scope != scope;
            if (!taken) return fail(e, Why::Call);
            if (fn != chosen || ambiguous) {
                chosen = fn;
                body_inst = fn_inst;
                fn_type = decl_type(s, fn, fn_inst);
                ambiguous = fn_type == 0 || is_unresolved(s, fn_type) || canonical_type(s, fn_type).kind != TypeKind::Function;
            }
        } else if ((converts && take_count > 1) || zero_to_pointer) {
            return fail(e, Why::Call);
        } else if (take_count > 1 || undecided) {
            s->unsure = true;  // (chosen by the values alone)
        }
    }
    if (chosen == 0 && candidates != 0 && substitution_failed == candidates) return fail(e, Why::Substitution);
    if (chosen != 0 && !ambiguous && !is_constexpr_function(s, chosen)) {
        const Decl& f = p->decls.data[chosen];
        if (body_inst == 0 && f.init != 0 && !(f.flags & (kDeclTemplated | kDeclSpecialization)) && !decl_is_dependent(s, chosen)) return not_constant(e);
    }
    if (chosen == 0 && candidates == 1 && call_node != 0 && runtime_alone(s, call_node, e->env)) return not_constant(e);
    if (chosen == 0 || ambiguous || !is_constexpr_function(s, chosen)) return fail(e, Why::Call);
    // The default arguments of the parameters past those given, each in the function's own
    // instance.
    for (u32 c = p->decls.data[chosen].first_child, i = 0; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind != DeclKind::Param || foreign_param(p, c)) continue;
        if (i++ < argc) continue;
        // (A parameter pack given nothing, "invoke(f, x)" of "invoke(F&&, T1&&, T2&&...)": empty.)
        if (p->decls.data[c].flags & kDeclPack) continue;
        if (argc >= 16 || p->decls.data[c].init == 0) return fail(e, Why::Call);
        if (!default_argument(e, c, Env{body_inst, chosen}, 0, call_begins(p, n.first), &args[argc], depth)) return false;
        arg_nodes[argc] = 0;
        ++argc;
    }
    const Type ft = canonical_type(s, fn_type);
    for (u32 i = 0; i < argc; ++i) {
        if (!(list_args & (1u << i))) continue;
        QualType param = i < ft.c ? s->type_lists.data[ft.b + i] : 0;
        if (list_element(s, param) != 0) {
            if (!list_object(e, param, args[i], &args[i])) return false;
        } else if (of_class(s, param)) {
            unweighed = true;  // (made below)
        } else {
            // (An array of another length or other elements than the list's: made below. This one is right as it is: a pointer to its first.)
            const Type held = canonical_type(s, args[i].type);
            const Type pc = is_unresolved(s, param) ? Type{} : canonical_type(s, param);
            const Type wanted_array = pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef ? type_of(s, canonical(s, pc.a)) : Type{};
            if (wanted_array.kind == TypeKind::Array && wanted_array.b != 0 && (wanted_array.b != held.b || ((canonical(s, wanted_array.a) ^ canonical(s, held.a)) & ~kQualMask) != 0)) unweighed = true;
            else args[i].type = 0;
        }
    }
    for (u32 i = 0; i < argc && i < ft.c; ++i) {
        // (A string or a pointer for a parameter of a class: the object its converting
        // constructor makes of it, as viable above.)
        if (is_record_value(s, args[i]) || args[i].object == 0 || e->cells == nullptr || is_unresolved(s, s->type_lists.data[ft.b + i])) continue;
        Type pc = canonical_type(s, s->type_lists.data[ft.b + i]);
        if (pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef) pc = canonical_type(s, pc.a);
        if (pc.kind != TypeKind::Record || ((list_args | one_args) & (1u << i))) continue;
        Value from = args[i];
        Expr typed_from = pointer_arg_expr(e, arg_nodes[i], depth);
        if (typed_from.type == 0 || !construct(e, type_record(s, pc.a, pc.d), &from, &typed_from, 1, &args[i], depth + 1)) return fail(e, Why::Call);
    }
    for (u32 i = 0; i < argc && i < ft.c && unweighed; ++i) {
        QualType param = s->type_lists.data[ft.b + i];
        if (is_unresolved(s, param)) return fail(e, Why::Call);
        if (const Type pc = canonical_type(s, param); pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef) param = pc.a;
        param = canonical(s, param) & ~kQualMask;
        if (is_unresolved(s, param)) return fail(e, Why::Call);
        const TypeKind kind = canonical_type(s, param).kind;
        const bool number = kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Pointer;
        if (empty_args & (1u << i)) {
            if (p->nodes.data[arg_nodes[i]].first != 0) attempt_again(e, lists_wrote);
            // ("{}": zero, or an object of the class made from nothing.)
            bool ok = false;
            const u32 only = p->nodes.data[arg_nodes[i]].first;
            if (number && only != 0 && p->nodes.data[only].next == 0) {
                Value v = {};
                if (!eval(e, only, &v, depth + 1) || !scalar_value(e, v, only, param, false, &args[i], depth + 1)) return fail(e, Why::Call);
                continue;
            }
            if (kind == TypeKind::Array) {
                if (!listed_array(e, param, arg_nodes[i], &args[i], depth)) return false;
                continue;
            }
            if (number) args[i] = p->nodes.data[arg_nodes[i]].first == 0 ? convert_to(s, int_value(0), param, &ok) : Value{};
            else ok = kind == TypeKind::Record && e->cells != nullptr && local_object(e, param, arg_nodes[i], &args[i], depth + 1);
            if (!ok) return fail(e, Why::Call);
        } else if (((one_args | list_args) & (1u << i)) && kind == TypeKind::Record && !is_record_value(s, args[i])) {
            attempt_again(e, lists_wrote);
            if (list_element(s, param) != 0) {
                if (!list_of_items(e, param, p->nodes.data[arg_nodes[i]].first, &args[i], depth)) return fail(e, Why::Call);
            } else if (e->cells == nullptr || !local_object(e, param, arg_nodes[i], &args[i], depth + 1)) {
                return fail(e, Why::Call);
            }
        } else if (((one_args | list_args) & (1u << i)) && kind == TypeKind::Array) {
            attempt_again(e, lists_wrote);
            if (!listed_array(e, param, arg_nodes[i], &args[i], depth)) return false;
        } else if (number && (is_closure_value(s, args[i]) || (args[i].object != 0 && kind == TypeKind::Builtin && !is_record_value(s, args[i])))) {
            // (A pointer that is not null; or a lambda that captures nothing, by its conversion to a pointer to its function.)
            if (canonical_type(s, param).kind != TypeKind::Builtin || canonical_type(s, param).builtin != Builtin::Bool) return fail(e, Why::Call);
            args[i] = bool_value(s, true);
        } else if (number && is_record_value(s, args[i])) {
            const Value object = args[i];
            if (!scalar_value(e, object, arg_nodes[i], param, false, &args[i], depth + 1)) return fail(e, Why::Call);
            places[i] = {};
            placed &= ~(1u << i);
        } else if (kind == TypeKind::Pointer && !move_for_void(e, arg_nodes[i], param, &args[i], depth)) {
            return fail(e, Why::Call);
        }
    }
    Value given[16];  // plain-data-ok: copied below up to `argc`
    for (u32 i = 0; i < argc; ++i) given[i] = args[i];
    // Where the numbers and pointers are that the function's parameters refer to. (Not for a call
    // that may be made twice, below.)
    bool any_place = false;
    const bool may_run_twice = named_object != 0 && (is_unresolved(s, ft.a) || canonical_type(s, ft.a).kind == TypeKind::Pointer);
    for (u32 i = 0; i < argc; ++i) {
        const Type pt = i < ft.c && !is_unresolved(s, s->type_lists.data[ft.b + i]) ? canonical_type(s, s->type_lists.data[ft.b + i]) : Type{};
        const bool is_reference = pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef;
        if (placed & (1u << i)) {
            if (i >= ft.c) places[i] = {};
            if (!place_for(s, i < ft.c ? s->type_lists.data[ft.b + i] : 0, place_types[i], &places[i])) return fail(e, Why::Call);
            if (may_run_twice && places[i].width == kWidthPlace && writes_through(s, s->type_lists.data[ft.b + i])) return fail(e, Why::Call);
        } else if ((pt.kind == TypeKind::Record || pt.kind == TypeKind::Closure) && (is_record_value(s, args[i]) || is_closure_value(s, args[i])) && arg_nodes[i] != 0) {
            if (!(expanded & (1u << i))) places[i] = parameter_place(e, s->type_lists.data[ft.b + i], arg_nodes[i], args[i], depth);
        } else if (!is_reference || may_run_twice || (list_args & (1u << i)) || args[i].width <= kWidthPlace || arg_nodes[i] == 0) {
            places[i] = {};
        } else if (!(expanded & (1u << i))) {
            places[i] = parameter_place(e, s->type_lists.data[ft.b + i], arg_nodes[i], args[i], depth);
        } else if (places[i].width == kWidthPlace && !binds_directly(s, s->type_lists.data[ft.b + i], place_types[i])) {
            places[i] = {};
        }
        any_place = any_place || places[i].width != 0;
    }
    e->arg_places = any_place ? places : nullptr;
    e->returned_place = wanted;
    e->by_name = !object_call && !by_address && ((callee.kind == NodeKind::Name && callee.extra != 0 && callee.extra != callee.tok) || (callee.kind == NodeKind::Member && tok_is(s, callee.tok - 1, Tok::ColonColon)));
    const bool ran = run_function(e, chosen, body_inst, fn_type, args, argc, this_value, out, depth);
    e->arg_places = nullptr;
    e->returned_place = nullptr;
    if (!ran) return false;
    if (named_object != 0 && is_record_value(s, *out) && !is_unresolved(s, ft.a) && canonical_type(s, ft.a).kind == TypeKind::Pointer) {
        // ("return this;" of a variable of static storage, "ClassDataFull::base()": that
        // variable's address, as variable_address has it, not the object held here.)
        Value address = {};
        Eval quiet = *e;
        if (!variable_address(&quiet, named_object, &address)) return fail(e, Why::Call);
        address.type = this_value.type;
        Value again[16];  // plain-data-ok: copied below up to `argc`
        for (u32 i = 0; i < argc; ++i) again[i] = given[i];
        if (!run_function(e, chosen, body_inst, fn_type, again, argc, address, out, depth)) return false;
    }
    // What the function wrote through a reference, into the argument's place.
    for (u32 i = 0; i < argc && i < ft.c; ++i) {
        if (!writes_through(s, s->type_lists.data[ft.b + i]) || is_record_value(s, given[i]) || (list_args & (1u << i))) continue;
        const Value& now = args[i];
        if (now.bits == given[i].bits && now.width == given[i].width && now.object == given[i].object) continue;
        Value* place = arg_nodes[i] != 0 && !((expanded | placed) & (1u << i)) && plain_place(p, arg_nodes[i], 0) ? place_of(e, arg_nodes[i], depth + 1) : nullptr;
        if (place == nullptr || is_persistent_slot(s, place)) return fail(e, Why::Call);
        note_write(e, place);
        *place = now.object != 0 ? now : stored_as(*place, now);
    }
    return true;
}

// A string literal of plain characters, as an argument of a constexpr call: an array of its
// characters with the zero that ends them, among the call's arrays, and a pointer to the first
// (what "__FILE__" is to a function that hashes it).
// A string's characters, put in the cells at `base` (its length first): kept among the
// constants' objects, as a string lives as long as the program (a pointer to it outlives the
// call that named it), and *out a pointer to its first.
static bool string_out(Eval* e, u32 base, Value* out, Builtin element = Builtin::Char) {
    Sema* s = e->s;
    Cells* cells = e->cells;
    u32 length = static_cast<u32>(cells->data[base].bits);
    QualType array = type_array(s, type_builtin(s, element) | kQualConst, length, false);
    u32 kept = persist_block(s, array, cells->data + base + 1, length);
    cells->count = base;
    if (kept == 0) return fail(e, Why::Constant);
    *out = make_value(0, 64, true);
    out->object = kept;
    return true;
}

// A string of `text`'s characters, as a string literal is.
bool string_of_text(Eval* e, Str text, Value* out) {
    Sema* s = e->s;
    Cells* cells = e->cells;
    if (cells == nullptr) {
        Temp temp = temp_begin(&s->scratch);
        Cells own = {};
        cells_make(&own, &s->scratch, eval_cells(s));
        e->cells = &own;
        bool ok = string_of_text(e, text, out);
        if (ok && (is_record_value(s, *out) || own.allocated != 0) && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
        e->cells = nullptr;
        temp_end(temp);
        return ok;
    }
    if (cells->count + text.len + 2 > cells->cap) return fail(e, Why::Constant);
    QualType char_type = type_builtin(s, Builtin::Char);
    u32 base = cells->count;
    cells->data[cells->count++] = make_value(text.len + 1, 64, true);  // (with the zero that ends it)
    for (u64 i = 0; i <= text.len; ++i) {
        Value v = make_value(i < text.len ? static_cast<u64>(static_cast<i64>(static_cast<i8>(text.data[i]))) : 0, 32, false);
        v.type = char_type;
        cells->data[cells->count++] = v;
    }
    return string_out(e, base, out);
}

static bool run_literal(Eval* e, const LiteralCall& call, Value* args, u32 argc, Value* out, u32 depth);
bool eval_string(Eval* e, const Node& n, Value* out, u32 depth) {
    Sema* s = e->s;
    Cells* cells = e->cells;
    if (cells == nullptr) {
        // (Outside a call, "constexpr auto Name = TEXT(\"x.dll\");": its characters are put in
        // cells of their own first. They are kept as a string's always are.)
        Temp temp = temp_begin(&s->scratch);
        Cells own = {};
        cells_make(&own, &s->scratch, eval_cells(s));
        e->cells = &own;
        bool ok = eval_string(e, n, out, depth);
        if (ok && (is_record_value(s, *out) || own.allocated != 0) && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
        e->cells = nullptr;
        temp_end(temp);
        return ok;
    }
    if (cells->count >= cells->cap) return fail(e, Why::Constant);
    QualType char_type = type_builtin(s, Builtin::Char);
    if (n.extra == n.tok + 1 && kw_at(s, n.tok) == Kw::func_name) {
        // "__PRETTY_FUNCTION__" in the function being run: its name, as clang has it. ("__func__" too.)
        Temp temp = temp_begin(&s->scratch);
        Str text = evaluated_function_text(s, n, e->env, &s->scratch);
        bool fits = text.len != 0 && cells->count + text.len + 2 <= cells->cap;
        u32 base = cells->count;
        if (fits) {
            cells->data[cells->count++] = make_value(text.len + 1, 64, true);  // (with the zero that ends it)
            for (u64 i = 0; i <= text.len; ++i) {
                Value v = make_value(i < text.len ? static_cast<u64>(static_cast<i64>(static_cast<i8>(text.data[i]))) : 0, 32, false);
                v.type = char_type;
                cells->data[cells->count++] = v;
            }
        }
        temp_end(temp);
        if (!fits) return fail(e, Why::Constant);
        return string_out(e, base, out);
    }
    // (A wide string, L"x.dll", if any of its pieces is one: UTF-16 units, as wchar_t is on
    // Windows.)
    // (Or u8"x", of char8_t, its UTF-8 bytes as they are; u"x" of char16_t, UTF-16 units as L"x";
    // U"x" of char32_t, a unit for each code point.)
    bool wide = false;
    Builtin element = Builtin::Char;
    for (u32 t = n.tok; t < n.extra; ++t) {
        switch (tok_at(s, t).kind) {
            case Tok::WideStringLiteral: element = Builtin::WChar; break;
            case Tok::Utf8StringLiteral: element = Builtin::Char8; break;
            case Tok::Utf16StringLiteral: element = Builtin::Char16; break;
            case Tok::Utf32StringLiteral: element = Builtin::Char32; break;
            default: break;
        }
    }
    wide = element == Builtin::WChar || element == Builtin::Char16 || element == Builtin::Char32;
    bool whole_points = element == Builtin::Char32;
    bool bytes_as_they_are = element == Builtin::Char8;
    if (element != Builtin::Char) char_type = type_builtin(s, element);
    u32 base = cells->count++;
    u64 length = 0;
    auto push = [&](u64 unit) -> bool {
        if (cells->count >= cells->cap) return false;
        Value v = make_value(wide || bytes_as_they_are ? unit : static_cast<u64>(static_cast<i64>(static_cast<i8>(unit))), 32, false);
        v.type = char_type;
        cells->data[cells->count++] = v;
        ++length;
        return true;
    };
    bool ok = true;
    u32 suffixed = 0;
    for (u32 t = n.tok; t < n.extra && ok; ++t) {
        const PpToken& tok = tok_at(s, t);
        bool literal = tok.kind == Tok::StringLiteral || tok.kind == Tok::WideStringLiteral || tok.kind == Tok::Utf8StringLiteral ||
                       tok.kind == Tok::Utf16StringLiteral || tok.kind == Tok::Utf32StringLiteral;
        if (!literal || ((tok.flags & kTokHasUdSuffix) && suffixed != 0)) {
            ok = false;
            break;
        }
        Temp temp = temp_begin(&s->scratch);
        Str text = pp_spelling(s->p->pp, &s->scratch, tok);
        // (Its prefix, "L", "u8", "u" or "U", then "R" for a raw one, left off.)
        bool raw = false;
        for (u32 k = 0; k < 3 && text.len != 0 && text.data[0] != '"'; ++k) {
            raw = text.data[0] == 'R';
            ++text.data;
            --text.len;
        }
        if (tok.flags & kTokHasUdSuffix) {
            // ("abc"_x: the characters before the suffix.)
            suffixed = t;
            while (text.len != 0 && text.data[text.len - 1] != '"') --text.len;
        }
        ok = text.len >= 2 && text.data[0] == '"' && text.data[text.len - 1] == '"';
        if (ok && raw) {
            // R"delim( ... )delim": from the "(" to the ")", as the quotes of one that is not raw.
            u64 open = 1;
            while (open + 1 < text.len && text.data[open] != '(') ++open;
            ok = text.len >= 2 * open + 2;
            if (ok) text = Str{text.data + open, text.len - 2 * open};
        }
        for (u64 at = 1; ok && at + 1 < text.len;) {
            u8 c = static_cast<u8>(text.data[at++]);
            if (c != '\\' && wide && c >= 0x80) {
                // (A character the source spells in UTF-8: its code point, in one or two units.)
                u32 extra = c >= 0xF0 ? 3 : c >= 0xE0 ? 2 : c >= 0xC0 ? 1 : 0;
                u32 point = c & (0x3F >> extra);
                for (u32 k = 0; k < extra && at + 1 < text.len; ++k) point = (point << 6) | (static_cast<u8>(text.data[at++]) & 0x3F);
                if (extra == 0) {
                    ok = false;
                } else if (point >= 0x10000 && !whole_points) {
                    ok = push(0xD800 + ((point - 0x10000) >> 10)) && push(0xDC00 + ((point - 0x10000) & 0x3FF));
                } else {
                    ok = push(point);
                }
                continue;
            }
            if (raw && c == '\r' && text.data[at] == '\n') continue;  // (A line's end is '\n', however the file ends its lines.)
            if (c != '\\' || raw) {
                ok = (!wide || c < 0x80) && push(c);
                continue;
            }
            if (at + 1 >= text.len) {
                ok = false;
                break;
            }
            char escape = text.data[at++];
            u64 value = 0;
            const bool in_braces = text.data[at] == '{' && (escape == 'x' || escape == 'u' || escape == 'o');
            if (in_braces) {
                u32 braced = 0;
                ok = read_braced_escape(escape, text.data, text.len - 1, &at, &braced);
                value = braced;
                if (!ok) break;
            }
            switch (in_braces && escape != 'u' ? 0 : escape) {
                case 0: break;
                case 'n': value = 10; break;
                case 't': value = 9; break;
                case 'r': value = 13; break;
                case 'a': value = 7; break;
                case 'b': value = 8; break;
                case 'f': value = 12; break;
                case 'v': value = 11; break;
                case '\\': case '\'': case '"': case '?': value = static_cast<u8>(escape); break;
                case 'x':
                    for (; at + 1 < text.len; ++at) {
                        char h = text.data[at];
                        u32 digit = h >= '0' && h <= '9' ? static_cast<u32>(h - '0') : h >= 'a' && h <= 'f' ? static_cast<u32>(h - 'a' + 10)
                                    : h >= 'A' && h <= 'F' ? static_cast<u32>(h - 'A' + 10) : 99u;
                        if (digit == 99) break;
                        value = value * 16 + digit;
                    }
                    break;
                case 'u':
                case 'U':
                    // (A universal character name in a wide string: its code point, in one or
                    // two units.)
                    for (u32 k = 0; ok && !in_braces && k < (escape == 'u' ? 4u : 8u); ++k, ++at) {
                        char h = at + 1 < text.len ? text.data[at] : 'g';
                        u32 digit = h >= '0' && h <= '9' ? static_cast<u32>(h - '0') : h >= 'a' && h <= 'f' ? static_cast<u32>(h - 'a' + 10)
                                    : h >= 'A' && h <= 'F' ? static_cast<u32>(h - 'A' + 10) : 99u;
                        ok = digit != 99;
                        value = value * 16 + digit;
                    }
                    if (ok && bytes_as_they_are && value <= 0x10FFFF) {
                        // (In u8"...": its UTF-8 bytes, the last pushed below.)
                        u32 extra = value >= 0x10000 ? 3 : value >= 0x800 ? 2 : value >= 0x80 ? 1 : 0;
                        if (extra != 0) {
                            const u32 lead[4] = {0, 0xC0, 0xE0, 0xF0};
                            ok = push(lead[extra] | (value >> (6 * extra)));
                            for (u32 k = extra - 1; ok && k > 0; --k) ok = push(0x80 | ((value >> (6 * k)) & 0x3F));
                            value = 0x80 | (value & 0x3F);
                        }
                        break;
                    }
                    if (ok && wide && !whole_points && value >= 0x10000 && value <= 0x10FFFF) {
                        ok = push(0xD800 + ((value - 0x10000) >> 10));
                        value = 0xDC00 + ((value - 0x10000) & 0x3FF);
                    }
                    ok = ok && wide;
                    break;
                default:
                    if (escape >= '0' && escape <= '7') {
                        value = static_cast<u64>(escape - '0');
                        for (u32 k = 1; k < 3 && at + 1 < text.len && text.data[at] >= '0' && text.data[at] <= '7'; ++k) value = value * 8 + static_cast<u64>(text.data[at++] - '0');
                    } else {
                        ok = false;  // a universal character name, or an escape not read here
                    }
                    break;
            }
            ok = ok && value <= (whole_points ? 0x10FFFFu : wide ? 0xFFFFu : 255u) && push(value);
        }
        temp_end(temp);
    }
    ok = ok && push(0);
    if (!ok) {
        cells->count = base;
        return fail(e, Why::Constant);
    }
    cells->data[base] = make_value(length, 64, true);
    if (suffixed == 0 || e->without_suffix) return string_out(e, base, out, element);
    // "abc"_PrivateASV: what the literal operator returns for the first character and the
    // number of characters, without the zero that ends them.
    Value args[2] = {};
    if (!string_out(e, base, &args[0], element)) return false;
    args[0].type = type_pointer(s, char_type | kQualConst);
    args[1] = make_value(length - 1, 64, true);
    args[1].type = type_builtin(s, Builtin::ULongLong);
    const LiteralCall call = string_literal_call(s, e->env.of, n, suffixed, char_type);
    return call.form == LiteralForm::Arguments ? run_literal(e, call, nullptr, 0, out, depth) : run_literal(e, call, args, 2, out, depth);
}

// "a[i]" of an array of arrays held flat in an object's slots, as a member is
// The operator[] a class declares, `found` among them, in instance `inst`: the only one, or of
// a const one and one that is not, the const one to read an element and the other to write
// one (both give the same element in a constant).
static bool subscript_operator(Sema* s, u32 found, u32 inst, bool reading, u32* chosen, QualType* fn_type) {
    const Parser* p = s->p;
    u32 scope = p->decls.data[found].scope;
    u32 count = 0;
    *chosen = 0;
    for (u32 x = found, steps = 0; x != 0 && steps < 16; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.name != kNameOperatorSubscript) continue;
        if (d.kind != DeclKind::Function || d.init == 0) return false;
        QualType type = decl_type(s, x, inst);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || ft.c != 1 || ++count > 2) return false;
        bool is_const = (ft.flags & kTypeConst) != 0;
        if (*chosen != 0) {
            const Type other = canonical_type(s, *fn_type);
            if (((other.flags & kTypeConst) != 0) == is_const) return false;
            if (is_const != reading) continue;
        }
        *chosen = x;
        *fn_type = type;
    }
    return *chosen != 0 && is_constexpr_function(s, *chosen);
}

// ("bool Values[N][N]"): the row, a pointer to its first element. False, with nothing failed,
// for any other subscript.
static bool subscript_row(Eval* e, const Node& n, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 index_node = n.first != 0 ? p->nodes.data[n.first].next : 0;
    if (index_node == 0 || p->nodes.data[index_node].next != 0) return false;
    QualType base_type = expression_type(e, n.first, depth + 1);
    Type bc = base_type != 0 && !is_unresolved(s, base_type) ? canonical_type(s, base_type) : Type{};
    if (bc.kind == TypeKind::LValueRef || bc.kind == TypeKind::RValueRef) bc = canonical_type(s, bc.a);
    if (bc.kind != TypeKind::Array) return false;
    const Type row = canonical_type(s, bc.a);
    // (An element that is an object of a class, "arr[1]": the object, where it is.)
    const bool object = row.kind == TypeKind::Record;
    if (row.kind != TypeKind::Array && !object) return false;
    QualType element = object ? bc.a : row.a;
    while (canonical_type(s, element).kind == TypeKind::Array) element = canonical_type(s, element).a;
    TypeKind ek = canonical_type(s, element).kind;
    if (ek != TypeKind::Builtin && ek != TypeKind::Enum && ek != TypeKind::Pointer && ek != TypeKind::Record) return false;
    Eval probe = *e;
    Value base = {};
    Value index = {};
    if (!eval(&probe, n.first, &base, depth + 1) || !eval(&probe, index_node, &index, depth + 1) || base.object == 0 || index.object != 0) return false;
    u64 length = 0;
    Value* slots = block_slots(&probe, base.object, &length);
    u64 i = index.is_unsigned || index.width == 64 ? index.bits : static_cast<u64>(value_signed(index));
    if (slots == nullptr || base.bits + i >= length) return false;
    u64 stride = slot_count(s, bc.a, 0);
    if (i >= bc.b && !(bc.flags & (kTypeIncomplete | kTypeVariable)) && bc.b != 0) return not_constant(e);
    if (stride == 0 || i >= bc.b || base.bits + (i + 1) * stride > length) return fail(e, Why::Constant);
    *out = make_value(base.bits + i * stride, 64, true);
    out->object = base.object;
    if (object) out->type = canonical(s, bc.a) & ~kQualMask;
    return true;
}


// The object `*v`, the value of the expression at `node`, made the pointer its class's conversion function gives for a built-in operator.
static bool pointer_of_object(Eval* e, u32 node, Value* v, u32 depth) {
    Sema* s = e->s;
    bool invalid = false;
    const Expr of = unevaluated_expr(s, node, e->env, &invalid);
    if (invalid || of.type == 0 || is_unresolved(s, of.type) || canonical_type(s, of.type).kind != TypeKind::Record) return fail(e, Why::Constant);
    u32 inst = 0;
    const u32 fn = class_pointer_function(s, type_reference(s, of.type, of.category != kLvalue), &inst);
    const QualType fn_type = fn != 0 ? decl_type(s, fn, inst) : 0;
    if (fn_type == 0 || is_unresolved(s, fn_type) || s->p->decls.data[fn].init == 0 || !is_constexpr_function(s, fn)) return fail(e, Why::Constant);
    Value given = {};
    if (!run_function(e, fn, inst, fn_type, nullptr, 0, *v, &given, depth + 1)) return false;
    to_contents(s, &given);
    if (given.object == 0 || is_record_value(s, given)) return fail(e, Why::Constant);
    given.type = conversion_target(s, fn, inst);
    *v = given;
    return true;
}

// The number or pointer that pointer `v`, of the type it has, points to in an array held here.
static bool read_pointed(Eval* e, const Value& v, Value* out) {
    Sema* s = e->s;
    const Type pointer = v.type != 0 && !is_unresolved(s, v.type) ? canonical_type(s, v.type) : Type{};
    if (pointer.kind != TypeKind::Pointer || is_unresolved(s, pointer.a) || canonical_type(s, pointer.a).kind == TypeKind::Record || slot_count(s, pointer.a, 0) != 1) return fail(e, Why::Constant);
    u64 length = 0;
    const Value* slots = block_slots(e, v.object, &length);
    if (slots == nullptr) return fail(e, Why::Constant);
    if (v.bits >= length) return fail(e, Why::Call);
    if (slots[v.bits].width == kWidthUnknown || (slots[v.bits].width == 0 && slots[v.bits].object == 0)) return fail(e, Why::Constant);
    *out = slots[v.bits];
    return true;
}

// "o[i]" of an object held here whose class has one constexpr operator[] of one parameter
// ("constexpr const bool* operator[](int i) const"): that function, run on it. False, with
// nothing failed, where the object is no class.
static bool subscript_call(Eval* e, const Node& n, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (e->cells == nullptr) {
        // Outside any call: cells for the objects made on the way (an object a call gives may
        // point into a string it was given), gone with them after.
        Temp temp = temp_begin(&s->scratch);
        Cells own = {};
        cells_make(&own, &s->scratch, eval_cells(s));
        e->cells = &own;
        bool ok = subscript_call(e, n, out, depth);
        if (ok && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
        e->cells = nullptr;
        temp_end(temp);
        return ok;
    }
    u32 index_node = n.first != 0 ? p->nodes.data[n.first].next : 0;
    if (index_node == 0 || p->nodes.data[index_node].next != 0) return false;
    QualType base_type = expression_type(e, n.first, depth + 1);
    Type bc = base_type != 0 && !is_unresolved(s, base_type) ? canonical_type(s, base_type) : Type{};
    if (bc.kind == TypeKind::LValueRef || bc.kind == TypeKind::RValueRef) bc = canonical_type(s, bc.a);
    // (An object a call gives, "Get<T>()[i]": made here, its class what it is.)
    Value made = {};
    NodeKind base_kind = p->nodes.data[n.first].kind;
    const bool instance = base_kind == NodeKind::Name && base_type == 0 && p->nodes.data[n.first].ref != 0 && p->decls.data[p->nodes.data[n.first].ref].kind == DeclKind::VarTemplate;
    if (bc.kind != TypeKind::Record && (base_kind == NodeKind::Call || instance)) {
        Eval probe = *e;
        if (!eval(&probe, n.first, &made, depth + 1) || !is_record_value(s, made)) return false;
        bc = canonical_type(s, made.type);
    }
    if (bc.kind != TypeKind::Record) return false;
    u32 found = 0;
    u32 inst = 0;
    Why why = Why::None;
    const Found own = lookup_in_class(s, bc.a, bc.d, kNameOperatorSubscript, &found, &inst, &why, 0);
    if (own == Found::No) {
        // (None: the built-in one, of the pointer the object converts to.)
        Value pointer = is_record_value(s, made) ? made : Value{};
        Value index = {};
        if (!is_record_value(s, pointer) && (!eval(e, n.first, &pointer, depth + 1) || !is_record_value(s, pointer))) return fail(e, Why::Call);
        if (!pointer_of_object(e, n.first, &pointer, depth) || !eval_operand(e, index_node, Tok::None, &index, depth + 1)) return false;
        if (index.object != 0) return fail(e, Why::Constant);
        pointer.bits += index.is_unsigned || index.width == 64 ? index.bits : static_cast<u64>(value_signed(index));
        return read_pointed(e, pointer, out);
    }
    if (own != Found::Yes) return fail(e, Why::Call);
    u32 chosen = 0;
    QualType fn_type = 0;
    if (!subscript_operator(s, found, inst, true, &chosen, &fn_type)) return fail(e, Why::Call);
    Value object = made;
    Value args[1] = {};
    if (!is_record_value(s, object) && (!eval(e, n.first, &object, depth + 1) || !is_record_value(s, object))) return fail(e, Why::Call);
    if (!eval(e, index_node, &args[0], depth + 1)) return false;
    // (The index as the parameter holds it.)
    QualType pt = s->type_lists.data[canonical_type(s, fn_type).b];
    if (!is_unresolved(s, pt) && args[0].object == 0) {
        const Type ct = canonical_type(s, pt);
        bool ok = false;
        Value converted = convert_to(s, args[0], ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef ? ct.a : pt, &ok);
        if (!ok) return fail(e, Why::Call);
        args[0] = converted;
    }
    return run_operator_at(e, chosen, inst, fn_type, args, &index_node, 1, object, out, depth);
}

// An operand of a built-in operator that is an object of a class with one constexpr
// conversion function and no operator `op` of its own ("Idx < Start" of an
// std::integral_constant): what that function gives for it. An object of an empty class that
// is not held here, a parameter "const auto Idx", is any object of it: the function reads none
// of it. Otherwise the operand's own value.
static bool param_or_variable(const Parser* p, const Node& n) {
    if (n.kind != NodeKind::Name || n.ref == 0) return false;
    DeclKind kind = p->decls.data[n.ref].kind;
    return kind == DeclKind::Param || kind == DeclKind::Var;
}

// `have`: the object `node` gave, where it was evaluated already; it is not evaluated twice, "V{i++} + 1".
static bool convert_operand(Eval* e, u32 node, const Value* have, Tok op, Value* out, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    QualType type = have != nullptr ? have->type : expression_type(e, node, depth);
    if (type != 0 && is_unresolved(s, type)) type = 0;
    const Node& named = p->nodes.data[node];
    bool param = named.kind == NodeKind::Name && named.ref != 0 && p->decls.data[named.ref].kind == DeclKind::Param;
    // (A parameter "const auto Idx" of a generic lambda's instance, or a variable "constexpr
    // auto Idx = ...": its own type, or the type of what it holds.)
    if (type == 0 && param) type = decl_type(s, named.ref, e->env.inst);
    if (type != 0 && is_unresolved(s, type)) type = 0;
    Value object = have != nullptr ? *have : Value{};
    bool held = have != nullptr;
    if (type == 0 && e->cells != nullptr) {
        Eval probe = *e;
        held = eval(&probe, node, &object, depth);
        if (held && !is_record_value(s, object)) {
            *out = object;
            return true;
        }
        if (held) type = object.type;
    }
    Type c = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) c = canonical_type(s, c.a);
    if (type == 0 && param) {
        // (The type a lambda's "auto" parameter has in the instance being generated.)
        for (u32 i = s->pack_subs.count; i-- > 0;) {
            const PackSub& sub = s->pack_subs.data[i];
            if (sub.param != named.ref || sub.arg.kind != ArgKind::Type) continue;
            type = sub.arg.type;
            c = canonical_type(s, type);
            if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) c = canonical_type(s, c.a);
            break;
        }
    }
    if (c.kind != TypeKind::Record && (type != 0 || e->cells != nullptr || !param_or_variable(p, named))) return eval(e, node, out, depth);
    if (e->cells == nullptr) {
        // (Cells for an object made on the way, as subscript_call has.)
        Temp temp = temp_begin(&s->scratch);
        Cells own = {};
        cells_make(&own, &s->scratch, eval_cells(s));
        e->cells = &own;
        bool ok = convert_operand(e, node, have, op, out, depth);
        if (ok && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
        e->cells = nullptr;
        temp_end(temp);
        return ok;
    }
    u32 found = 0;
    u32 inst = 0;
    Why why = Why::None;
    if (op != Tok::None && lookup_in_class(s, c.a, c.d, kNameOperatorTok + static_cast<u32>(op), &found, &inst, &why, 0) != Found::No) return fail(e, Why::Constant);
    why = Why::None;
    if (lookup_in_class(s, c.a, c.d, kNameConversion, &found, &inst, &why, 0) != Found::Yes) return fail(e, Why::Constant);
    u32 chosen = 0;
    QualType fn_type = 0;
    u32 scope = p->decls.data[found].scope;
    for (u32 x = found, steps = 0; x != 0 && steps < 16; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.name != kNameConversion) continue;
        if (chosen != 0) {
            // (Of several, the one typing converts by.)
            bool invalid = false;
            const Expr object_expr = unevaluated_expr(s, node, e->env, &invalid);
            const QualType object_type = !invalid ? object_expr.type : 0;
            if (object_type == 0 || is_unresolved(s, object_type) || canonical_type(s, object_type).kind != TypeKind::Record) return fail(e, Why::Constant);
            chosen = class_scalar_function(s, type_reference(s, object_type, object_expr.category != kLvalue), op == Tok::Question, &inst);
            fn_type = chosen != 0 ? decl_type(s, chosen, inst) : 0;
            if (fn_type == 0 || is_unresolved(s, fn_type) || p->decls.data[chosen].init == 0) return fail(e, Why::Constant);
            break;
        }
        if (d.kind != DeclKind::Function || d.init == 0) return fail(e, Why::Constant);
        const DeclSyntax* sx = syntax_or_null(s, x);
        for (u32 t = sx != nullptr ? sx->spec_first : 0; sx != nullptr && t < sx->spec_end; ++t) {
            if (kw_at(s, t) == Kw::explicit_ && op != Tok::Question) return fail(e, Why::Constant);
        }
        QualType ft = decl_type(s, x, inst);
        if (ft == 0 || is_unresolved(s, ft) || canonical_type(s, ft).kind != TypeKind::Function) return fail(e, Why::Constant);
        QualType result = canonical_type(s, ft).a;
        if (result == 0 || is_unresolved(s, result) || canonical_type(s, result).kind == TypeKind::Record) return fail(e, Why::Constant);
        chosen = x;
        fn_type = ft;
    }
    if (chosen == 0 || !is_constexpr_function(s, chosen)) return fail(e, Why::Constant);
    Eval probe = *e;
    if (!held && (!eval(&probe, node, &object, depth) || !is_record_value(s, object))) {
        Why layout_why = Why::None;
        // (A variable's too, "IC<true> t; constexpr int v = t ? 5 : 6;", but not what a reference refers to.)
        const bool named_object = param || (named.kind == NodeKind::Name && named.ref != 0 && type != 0 && canonical_type(s, type).kind == TypeKind::Record);
        const RecordLayout* layout = named_object ? layout_of(s, c.a, c.d, &layout_why) : nullptr;
        if (layout == nullptr || !(layout->flags & kLayoutEmpty)) return fail(e, probe.why == Why::None ? Why::Constant : probe.why);
        if (!construct(e, type_record(s, c.a, c.d), nullptr, nullptr, 0, &object, depth)) return false;
    }
    return run_function(e, chosen, inst, fn_type, nullptr, 0, object, out, depth);
}

// The value of the condition at `node`, "t ? 1 : 2": of an object of an empty class that is no constant itself, what its conversion
// function gives, which reads none of it.
static bool eval_condition(Eval* e, u32 node, Value* out, u32 depth) {
    Eval converting = *e;
    if (eval(e, node, out, depth)) return true;
    while (e->s->p->nodes.data[node].kind == NodeKind::Paren && e->s->p->nodes.data[node].first != 0) node = e->s->p->nodes.data[node].first;
    if (!param_or_variable(e->s->p, e->s->p->nodes.data[node]) || !convert_operand(&converting, node, nullptr, Tok::Question, out, depth) || is_record_value(e->s, *out)) return false;
    *e = converting;
    return true;
}

// Whether object `v`, the value of the expression at `node`, stands for a pointer to it: "this", or what was made from it.
static bool stands_for_pointer(Eval* e, u32 node, const Value& v, u32 depth) {
    Sema* s = e->s;
    if (!is_record_value(s, v)) return false;
    while (s->p->nodes.data[node].kind == NodeKind::Paren && s->p->nodes.data[node].first != 0) node = s->p->nodes.data[node].first;
    if (s->p->nodes.data[node].kind == NodeKind::This) return true;
    const QualType type = expression_type(e, node, depth);
    return type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Pointer;
}

// An operand: its own value, or where that is an object of a class or no value here, what the
// class's conversion gives (convert_operand). Where neither is, the reason its own has none.
static bool eval_operand(Eval* e, u32 node, Tok op, Value* out, u32 depth) {
    Sema* s = e->s;
    if (op == Tok::AmpAmp || op == Tok::PipePipe) return eval_condition(e, node, out, depth);
    Eval own = *e;
    bool made = eval(&own, node, out, depth);
    if (made && (!is_record_value(s, *out) || stands_for_pointer(&own, node, *out, depth))) {
        *e = own;
        return true;
    }
    if (!made) {
        // (Of a type that is not a class, or none: convert_operand would only evaluate it again, which
        // fails again; and in "a | b | c ..." each operand is the one before's left side, so
        // that would be twice as long for each operator: 2^n.)
        QualType type = expression_type(e, node, depth);
        const Type c = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        const Type held = c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef ? canonical_type(s, c.a) : c;
        bool known = type != 0 && !is_unresolved(s, type);
        // (Of no type known here: convert_operand looks further only at a parameter or a
        // variable, "const auto Idx".)
        if ((known && held.kind != TypeKind::Record) || (!known && !param_or_variable(s->p, s->p->nodes.data[node]))) {
            *e = own;
            if (e->why == Why::None) fail(e, Why::Constant);
            return false;
        }
    }
    Eval converting = *e;
    Value converted = {};
    if (convert_operand(&converting, node, made ? out : nullptr, op, &converted, depth) && !is_record_value(s, converted)) {
        *e = converting;
        *out = converted;
        return true;
    }
    // (An object of a class that converts to nothing the operator takes: the object, for the
    // operator function of its class, where there are cells to keep it in.)
    if (made && e->cells != nullptr) {
        *e = own;
        return true;
    }
    *e = own;
    if (e->why == Why::None) fail(e, Why::Constant);
    return false;
}

// "a op b" of a binary operator (Eval's own case, with or without cells for objects).
// Whether the expression at `node` is a call or a constructor, or what is read of what one
// makes ("A1{v}.w[0]", "f().x"): evaluated, it makes an object, which needs cells.
static bool makes_object(Sema* s, u32 node, Env env) {
    for (u32 steps = 0; node != 0 && steps < 16; ++steps) {
        const Node& n = s->p->nodes.data[node];
        if (n.kind == NodeKind::Call || n.kind == NodeKind::Construct) return true;
        // (A cast, which makes an object of a class from a number, "static_cast<_Signed128>(-1)".)
        if (n.kind == NodeKind::NamedCast || n.kind == NodeKind::CStyleCast) return true;
        // (A constant of a class, of a namespace or a static member, read into cells: "less ==
        // less" of std::strong_ordering's. Not a local, whose type is not asked for here.)
        if (n.kind == NodeKind::Name && n.ref != 0 && s->p->decls.data[n.ref].kind == DeclKind::Var && !(s->p->decls.data[n.ref].flags & (kDeclTemplated | kDeclLocal))) {
            const QualType type = decl_type(s, n.ref, 0);
            return type != 0 && (is_unresolved(s, type) || canonical_type(s, canonical_type(s, type).kind == TypeKind::Array ? innermost_element(s, type) : type).kind == TypeKind::Record);
        }
        // (Of a variable template, or a member of an instance.)
        if (n.kind == NodeKind::Name && (n.ref == 0 ? n.extra != 0 && n.extra != n.tok : s->p->decls.data[n.ref].kind == DeclKind::VarTemplate)) return true;
        // (One of a function or a template that is constexpr: maybe of a class.)
        if (n.kind == NodeKind::Name && n.ref != 0 && s->p->decls.data[n.ref].kind == DeclKind::Var && has_specifier(s, n.ref, Kw::constexpr_)) return true;
        // (A template parameter of a class type, "v == w": the object it is, read into cells.)
        TArg arg = {};
        if (n.kind == NodeKind::Name && n.ref != 0 && s->p->decls.data[n.ref].kind == DeclKind::TemplateValueParam && find_binding(s, env.inst, n.ref, &arg) &&
            arg.kind == ArgKind::Value && arg.reserved == kArgObject) {
            return true;
        }
        // ("a <=> b", whose result is an object of a comparison category, even of numbers.)
        if (n.kind == NodeKind::Binary && static_cast<Tok>(n.op) == Tok::Spaceship) return true;
        if (n.kind == NodeKind::Binary && n.first != 0) {
            // (An operator of objects, "(a & b) == 0" of a class's operator&.)
            u32 right = s->p->nodes.data[n.first].next;
            return makes_object(s, n.first, env) || (right != 0 && makes_object(s, right, env));
        }
        if (n.kind != NodeKind::Member && n.kind != NodeKind::Subscript && n.kind != NodeKind::Paren) return false;
        node = n.first;
    }
    return false;
}

// Copies object `from` into object `to` as objects of class `cls` (the class of `to`, or a base
// of it; `from` of that class or one derived from it): what an implicit assignment does.
static bool assign_named(Eval* e, QualType cls, const Value& to, const Value& from, u32 node, u32 fn, u32 inst, u32 depth);

// "a = b" or "a op= b" of an object of a class: by the operator function typing chooses, run
// on a, or for an implicit or defaulted "=", b's members copied into a. *handled is false where
// a is no object of a class.
static bool class_assign(Eval* e, u32 node, const Node& n, Value* out, u32 depth, bool* handled) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 right = n.first != 0 ? p->nodes.data[n.first].next : 0;
    if (right == 0) return false;
    QualType left_type = expression_type(e, n.first, depth + 1);
    Type lc = left_type != 0 && !is_unresolved(s, left_type) ? canonical_type(s, left_type) : Type{};
    if (lc.kind == TypeKind::LValueRef || lc.kind == TypeKind::RValueRef) lc = canonical_type(s, lc.a);
    if (lc.kind != TypeKind::Record) {
        // (A local declared auto, or "*this": what it holds says.)
        const Node& ln = p->nodes.data[n.first];
        bool deref_this = ln.kind == NodeKind::Unary && static_cast<Tok>(ln.op) == Tok::Star && ln.first != 0 && p->nodes.data[ln.first].kind == NodeKind::This;
        if ((ln.kind != NodeKind::Name && !deref_this) || lc.kind != TypeKind::None) return false;
        Eval probe = *e;
        Value held = {};
        if (!eval(&probe, n.first, &held, depth + 1) || !is_record_value(s, held)) return false;
    }
    *handled = true;
    if (e->cells == nullptr) return fail(e, Why::Call);
    // (The right operand is evaluated first, [expr.ass]/1. A left one of no known type is a name or "*this", above.)
    Value left = {};
    Value given = {};
    if (lc.kind != TypeKind::Record && !eval(e, n.first, &left, depth + 1)) return false;
    if (p->nodes.data[right].kind == NodeKind::InitList) {
        // ("_Mtx_storage._Critical_section = {};" of MSVC's constexpr mutex: an object of the
        // left's class made from the braces.)
        const QualType cls = lc.kind == TypeKind::Record ? type_record(s, lc.a, lc.d) : canonical(s, left.type) & ~kQualMask;
        if (!local_object(e, cls, right, &given, depth + 1)) return false;
    } else if (!eval(e, right, &given, depth + 1)) {
        return false;
    }
    if (lc.kind == TypeKind::Record) {
        // (A member of a union that is assigned to is the one the union has from here on, unless a function does the assignment.)
        const u8 use = e->member_use;
        const bool plain = static_cast<Tok>(n.op) == Tok::Equal && !assigns_by_operator(s, canonical(s, type_record(s, lc.a, lc.d)) & ~kQualMask);
        e->member_use = plain ? kUseAssigned : kUseRead;
        const bool found = eval(e, n.first, &left, depth + 1);
        e->member_use = use;
        if (!found) return false;
    }
    if (!is_record_value(s, left)) return fail(e, Why::Call);
    u32 fn = 0;
    u32 fn_inst = 0;
    bool chosen = operator_function(s, node, e->env, &fn, &fn_inst, nullptr);
    if (chosen) {
        u32 defined = definition_of(s, fn, fn_inst);
        if (defined != 0 && p->decls.data[defined].init != 0) fn = defined;
    }
    const DeclSyntax* fx = chosen ? syntax_or_null(s, fn) : nullptr;
    bool defaulted = fx != nullptr && (fx->extra & kSyntaxDefaulted) != 0;
    if (chosen && !defaulted && p->decls.data[fn].init != 0) {
        QualType fn_type = decl_type(s, fn, fn_inst);
        const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
        if (ft.kind != TypeKind::Function || !is_constexpr_function(s, fn)) return fail(e, Why::Call);
        Value result = {};
        if (ft.c == 1) {
            if (!run_operator_at(e, fn, fn_inst, fn_type, &given, &right, 1, left, &result, depth)) return false;
        } else {
            return fail(e, Why::Call);
        }
        *out = result.width != 0 ? result : left;
        return true;
    }
    if (static_cast<Tok>(n.op) != Tok::Equal) return fail(e, Why::Call);
    // (The class the left operand is of, not that of a whole object it is a base of.)
    const QualType cls = lc.kind == TypeKind::Record ? canonical(s, type_record(s, lc.a, lc.d)) & ~kQualMask : canonical(s, left.type) & ~kQualMask;
    if (!is_record_value(s, given)) {
        // "o = 5" by the "operator=(O&&)" the class has without writing one: of an object made from 5.
        bool declares = false;
        bool can_move = false;
        bool templates = false;
        if (!defaulted && (chosen || !assignment_members(s, cls, &declares, &can_move, &templates) || declares || templates)) return fail(e, Why::Call);
        const Value from = given;
        const Expr typed = constructor_arg(e, right, from, depth);
        if (typed.type == 0 || !construct(e, cls, &from, &typed, 1, &given, depth + 1)) return fail(e, Why::Call);
    }
    if (!assign_named(e, cls, left, given, right, defaulted ? fn : 0, fn_inst, depth)) return fail(e, Why::Call);
    *out = left;
    return true;
}

// Whether objects `a` and `b` are equal member by member as objects of class `cls` (theirs, or
// a base of theirs), as a defaulted operator== compares them.
static bool objects_equal(Eval* e, QualType cls, const Value& a, const Value& b, bool* equal) {
    Sema* s = e->s;
    u32 length = slot_count(s, cls, 0);
    u32 at_a = 0;
    u32 at_b = 0;
    if (length == 0 || !is_record_value(s, a) || !is_record_value(s, b) || !base_slot_of(s, a.type, cls, &at_a, 0) || !base_slot_of(s, b.type, cls, &at_b, 0)) return false;
    u64 have_a = 0;
    u64 have_b = 0;
    const Value* sa = block_slots(e, a.object, &have_a);
    const Value* sb = block_slots(e, b.object, &have_b);
    if (sa == nullptr || sb == nullptr || a.bits + at_a + length > have_a || b.bits + at_b + length > have_b) return false;
    *equal = true;
    for (u32 k = 0; k < length && *equal; ++k) {
        const Value& x = sa[a.bits + at_a + k];
        const Value& y = sb[b.bits + at_b + k];
        if (x.width == kWidthUnknown || y.width == kWidthUnknown || x.object != 0 || y.object != 0) return false;
        if (is_floating(s, x) || is_floating(s, y)) {
            *equal = as_double(x) == as_double(y);
        } else {
            *equal = x.bits == y.bits;
        }
    }
    return true;
}

static bool run_operator(Eval* e, u32 fn, u32 fn_inst, QualType fn_type, Value* args, u32 argc, const Value& this_value, Value* out, u32 depth);

// Which of its constants an object of a comparison category is: -1 less, 0 equivalent, 1 greater, 2 unordered.
static bool ordering_of(Eval* e, const Value& given, int* order) {
    Sema* s = e->s;
    const QualType category = canonical(s, given.type) & ~kQualMask;
    const Str names[4] = {str_lit("less"), str_lit("equivalent"), str_lit("greater"), str_lit("unordered")};
    for (u32 k = 0; k < 4; ++k) {
        u32 member = 0;
        u32 member_inst = 0;
        Value constant = {};
        Why why = Why::None;
        if (!class_member(s, category, names[k], &member, &member_inst) || s->p->decls.data[member].kind != DeclKind::Var) continue;
        bool equal = false;
        if (!decl_value_any(s, member, member_inst, &constant, &why) || !objects_equal(e, category, given, constant, &equal)) return false;
        if (!equal) continue;
        *order = static_cast<int>(k) - 1;
        return true;
    }
    return false;
}

// The constant of the comparison category `category` that `order` is.
static bool ordering_constant(Sema* s, QualType category, int order, Value* out) {
    const Str names[4] = {str_lit("less"), str_lit("equivalent"), str_lit("greater"), str_lit("unordered")};
    u32 member = 0;
    u32 member_inst = 0;
    Why why = Why::None;
    return category != 0 && class_member(s, canonical(s, category) & ~kQualMask, names[order + 1], &member, &member_inst) && s->p->decls.data[member].kind == DeclKind::Var &&
           decl_value_any(s, member, member_inst, out, &why);
}

// Whether "order `op` 0".
static bool order_holds(Tok op, int order) {
    if (order == 2) return op == Tok::ExclaimEqual;
    return op == Tok::Less ? order < 0 : op == Tok::Greater ? order > 0 : op == Tok::LessEqual ? order <= 0 : op == Tok::GreaterEqual ? order >= 0 : op == Tok::EqualEqual ? order == 0 : order != 0;
}

static bool compare_object(Eval* e, u32 fn, u32 inst, Tok op, QualType type, const Value& a, const Value& b, int* answer, u32 depth);

// The numbers and pointers in one slot each, compared as compare_parts does.
static bool compare_slots(Eval* e, Tok op, const Value& a, const Value& b, int* answer) {
    Sema* s = e->s;
    if (a.width == kWidthUnknown || b.width == kWidthUnknown) return false;
    if (a.object != 0 || b.object != 0) {
        if (a.object != b.object || op != Tok::EqualEqual) return false;
        *answer = a.bits == b.bits ? 1 : 0;
        return true;
    }
    Value equal = {};
    if (!apply_binary(s, Tok::EqualEqual, a, b, &equal)) return false;
    *answer = op == Tok::EqualEqual ? (is_true(s, equal) ? 1 : 0) : 0;
    if (op == Tok::EqualEqual || is_true(s, equal)) return true;
    Value less = {};
    Value greater = {};
    if (!apply_binary(s, Tok::Less, a, b, &less) || !apply_binary(s, Tok::Greater, a, b, &greater)) return false;
    *answer = is_true(s, less) ? -1 : is_true(s, greater) ? 1 : 2;
    return true;
}

// Objects `a` and `b` of class `cls` compared base by base and member by member, as the comparison function `fn` of `inst` does that is
// declared "= default": *answer is 1 or 0 for "==", the order for "<=>" (see ordering_of).
static bool compare_parts(Eval* e, u32 fn, u32 inst, Tok op, QualType cls, Value a, Value b, int* answer, u32 depth) {
    Sema* s = e->s;
    part_of_base(s, cls, &a);
    part_of_base(s, cls, &b);
    if (depth > 64 || !is_record_value(s, a) || !is_record_value(s, b) || (canonical(s, a.type) & ~kQualMask) != cls || (canonical(s, b.type) & ~kQualMask) != cls) return false;
    const Type c = canonical_type(s, cls);
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    u32 leaves[64];  // plain-data-ok: filled below up to `count`
    u32 insts[64];   // plain-data-ok: filled below up to `count`
    u32 count = 0;
    if (layout == nullptr || layout->vbase_count != 0 || !member_leaves(s, layout, leaves, insts, 64, &count, 0, 0, nullptr)) return false;
    const u32 first_base = layout->first_base;
    const u32 base_count = layout->base_count;
    const int same = op == Tok::EqualEqual ? 1 : 0;
    *answer = same;
    u32 at = 0;
    for (u32 i = 0; i < base_count + count && *answer == same; ++i) {
        const bool is_base = i < base_count;
        const u32 field = is_base ? 0 : leaves[i - base_count];
        const BasePlace base = is_base ? s->bases.data[first_base + i] : BasePlace{};
        const QualType held = is_base ? type_record(s, base.decl, base.inst) : decl_type(s, field, insts[i - base_count]);
        if (held == 0 || is_unresolved(s, held)) return false;
        u32 slot = at;
        QualType slot_type = 0;
        const u32 slots = slot_count(s, held, 0);
        if (is_base) at += slots;
        UnionsAround unions = {};
        if (!is_base && (!field_slot(s, cls, field, &slot, &slot_type, 0, &unions) || unions.count != 0)) return false;
        const QualType element = innermost_element(s, held);
        const TypeKind kind = canonical_type(s, element).kind;
        if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) return false;
        const u32 each = slot_count(s, element, 0);
        if (each == 0) {
            // (A base or a member that holds nothing: equal, unless a function of its own says otherwise.)
            if (kind != TypeKind::Record) return false;
            Value x = a;
            Value y = b;
            x.type = y.type = canonical(s, element) & ~kQualMask;
            if (canonical_type(s, held).kind == TypeKind::Array || !compare_object(e, fn, inst, op, x.type, x, y, answer, depth + 1)) return false;
            continue;
        }
        for (u32 k = 0; k < slots && *answer == same; k += each) {
            if (kind == TypeKind::Record) {
                Value x = a;
                Value y = b;
                x.type = y.type = canonical(s, element) & ~kQualMask;
                x.bits += slot + k;
                y.bits += slot + k;
                if (!compare_object(e, fn, inst, op, x.type, x, y, answer, depth + 1)) return false;
                continue;
            }
            u64 have_a = 0;
            u64 have_b = 0;
            const Value* sa = block_slots(e, a.object, &have_a);
            const Value* sb = block_slots(e, b.object, &have_b);
            if (each != 1 || sa == nullptr || sb == nullptr || a.bits + slot + k >= have_a || b.bits + slot + k >= have_b) return false;
            if (!compare_slots(e, op, sa[a.bits + slot + k], sb[b.bits + slot + k], answer)) return false;
        }
    }
    return true;
}

// "a `op` b" by the function `by` that was chosen for it, objects of the class it takes or of one made from that. *answer: as compare_parts gives.
static bool compare_by(Eval* e, u32 by, u32 by_inst, Tok op, Value a, Value b, int* answer, u32 depth) {
    Sema* s = e->s;
    const u32 defined = definition_of(s, by, by_inst);
    if (defined != 0 && s->p->decls.data[defined].init != 0) by = defined;
    const Tok own = static_cast<Tok>(s->p->decls.data[by].name - kNameOperatorTok);
    const QualType fn_type = decl_type(s, by, by_inst);
    const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
    if (depth > 64 || ft.kind != TypeKind::Function || ft.c == 0 || ft.c > 2 || is_unresolved(s, ft.a)) return false;
    const DeclSyntax* sx = syntax_or_null(s, by);
    const bool defaulted = sx != nullptr && (sx->extra & kSyntaxDefaulted) != 0;
    const bool equality = op == Tok::EqualEqual || op == Tok::ExclaimEqual;
    int got = 0;
    if (defaulted) {
        const QualType param = s->type_lists.data[ft.b + ft.c - 1];
        const Type pc = canonical_type(s, param);
        const QualType cls = canonical(s, pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef ? pc.a : param) & ~kQualMask;
        if (canonical_type(s, cls).kind != TypeKind::Record) return false;
        if (pc.kind == TypeKind::Record && e->cells != nullptr) {
            // (By value: objects of its own, which a member's function may tell from the operands by where they are.)
            part_of_base(s, cls, &a);
            part_of_base(s, cls, &b);
            if (!own_parameter(e, cls, &a, kLvalue, depth) || !own_parameter(e, cls, &b, kLvalue, depth)) return false;
        }
        if (own == Tok::EqualEqual || own == Tok::Spaceship) {
            // (An operator<=> that is the answer to "==": it gives the class an operator==.)
            if (!compare_parts(e, by, by_inst, own == Tok::Spaceship && !equality ? Tok::Spaceship : Tok::EqualEqual, cls, a, b, &got, depth + 1)) return false;
        } else {
            // ("a != b" is "!(a == b)", and "a < b" is "(a <=> b) < 0".)
            Value x = a;
            Value y = b;
            part_of_base(s, cls, &x);
            part_of_base(s, cls, &y);
            const bool unequal = own == Tok::ExclaimEqual;
            if (!compare_object(e, by, by_inst, unequal ? Tok::EqualEqual : Tok::Spaceship, cls, x, y, &got, depth + 1)) return false;
            *answer = unequal ? (got == 0 ? 1 : 0) : (order_holds(own, got) ? 1 : 0);
            return own == op;
        }
    } else {
        if (own == Tok::Spaceship && equality) return false;
        if (s->p->decls.data[by].init == 0 || !is_constexpr_function(s, by)) return false;
        Value args[2] = {a, b};
        Value places[2] = {};
        for (Value& place : places) {
            place.width = kWidthNamedObject;
            place.bits = kLvalue | u32{kNamedConst};
        }
        const u32 first = ft.c == 1 ? 1 : 0;
        for (u32 i = first; i < 2; ++i) {
            // (Of a base of the object's class: that part of it.)
            const QualType param = s->type_lists.data[ft.b + i - first];
            const Type pc = canonical_type(s, param);
            part_of_base(s, canonical(s, pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef ? pc.a : param) & ~kQualMask, &args[i]);
        }
        Value given = {};
        Value** wanted = e->returned_place;
        e->returned_place = nullptr;
        e->arg_places = places + first;
        const bool ran = run_operator(e, by, by_inst, fn_type, args + first, ft.c, ft.c == 1 ? a : Value{}, &given, depth + 1);
        e->arg_places = nullptr;
        e->returned_place = wanted;
        if (!ran) return false;
        if (is_record_value(s, given)) {
            if (own != Tok::Spaceship || !ordering_of(e, given, &got)) return false;
        } else if (own == Tok::Spaceship) {
            const i64 number = given.is_unsigned ? static_cast<i64>(given.bits) : as_signed(given);
            got = number < 0 ? -1 : number > 0 ? 1 : 0;
        } else {
            got = is_true(s, given) ? 1 : 0;
        }
    }
    *answer = op == Tok::ExclaimEqual && own != op ? (got == 0 ? 1 : 0) : own == Tok::Spaceship && op != own && !equality ? (order_holds(op, got) ? 1 : 0) : got;
    return true;
}

// Two parts of class `type` compared by the operator function that is chosen for them where `fn` of `inst`, a defaulted one, compares them.
static bool compare_object(Eval* e, u32 fn, u32 inst, Tok op, QualType type, const Value& a, const Value& b, int* answer, u32 depth) {
    Sema* s = e->s;
    QualType gives = 0;
    u32 by = 0;
    u32 by_inst = 0;
    const int usable = part_compares(s, fn, inst, op, type, &gives, &by, &by_inst);
    if (usable == 1) return by != 0 && compare_by(e, by, by_inst, op, a, b, answer, depth + 1);
    if (usable != 0 || op != Tok::Spaceship) return false;
    // (Made of its "==" and its "<".)
    int holds = 0;
    if (!compare_object(e, fn, inst, Tok::EqualEqual, type, a, b, &holds, depth + 1)) return false;
    *answer = 0;
    if (holds != 0) return true;
    if (!compare_object(e, fn, inst, Tok::Less, type, a, b, &holds, depth + 1)) return false;
    *answer = -1;
    if (holds != 0) return true;
    *answer = 1;
    const QualType fn_type = decl_type(s, fn, inst);
    const QualType partial = std_ordering(s, str_lit("partial_ordering"));
    if (fn_type == 0 || is_unresolved(s, fn_type) || partial == 0) return false;
    if ((canonical(s, canonical_type(s, fn_type).a) & ~kQualMask) != (canonical(s, partial) & ~kQualMask)) return true;
    if (!compare_object(e, fn, inst, Tok::Less, type, b, a, &holds, depth + 1)) return false;
    *answer = holds != 0 ? 1 : 2;
    return true;
}

static bool assign_object(Eval* e, QualType cls, const Value& to, const Value& from) {
    Sema* s = e->s;
    u32 length = slot_count(s, cls, 0);
    u32 at_to = 0;
    u32 at_from = 0;
    if (length == 0 || !is_record_value(s, to) || !is_record_value(s, from) || !base_slot_of(s, to.type, cls, &at_to, 0) || !base_slot_of(s, from.type, cls, &at_from, 0)) return false;
    u64 have_to = 0;
    u64 have_from = 0;
    Value* st = block_slots(e, to.object, &have_to);
    const Value* sf = block_slots(e, from.object, &have_from);
    if (st == nullptr || sf == nullptr || to.bits + at_to + length > have_to || from.bits + at_from + length > have_from) return false;
    if (is_persistent_slot(s, st + to.bits + at_to)) return false;
    note_write(e, st + to.bits + at_to);
    // (Through a copy: the two may be one object.)
    Value copy[64];  // plain-data-ok: filled below up to `length`
    if (length > 64) return false;
    for (u32 k = 0; k < length; ++k) copy[k] = sf[from.bits + at_from + k];
    for (u32 k = 0; k < length; ++k) st[to.bits + at_to + k] = copy[k];
    return true;
}

static bool assign_members(Eval* e, QualType cls, const Value& to, const Value& from, u8 category, u32 fn, u32 inst, u32 depth);

// Object `to` of class `type` (or an array of them) assigned `from`: by the class's operator= where it has
// one, else each of its members in turn.
static bool assign_part(Eval* e, QualType type, const Value& from, u8 category, const Value& to, u32 depth) {
    Sema* s = e->s;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Array) {
        const u32 each = slot_count(s, c.a, 0);
        for (u32 i = 0; i < c.b; ++i) {
            Value one = from;
            Value place = to;
            one.bits += u64{i} * each;
            place.bits += u64{i} * each;
            if (!assign_part(e, c.a, one, category, place, depth + 1)) return false;
        }
        return true;
    }
    if (depth > 64) return false;
    const QualType cls = canonical(s, type) & ~kQualMask;
    Value one = from;
    Value place = to;
    one.type = cls;
    place.type = cls;
    u64 have = 0;
    const Value* target = block_slots(e, place.object, &have);
    if (target == nullptr || is_persistent_slot(s, target + place.bits)) return false;
    Expr operands[2] = {};
    operands[0].type = cls;
    operands[0].category = kLvalue;
    operands[1].type = cls | ((category & kNamedConst) ? u32{kQualConst} : 0u);
    operands[1].category = category & ~kNamedConst;
    const OverloadResult r = resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false);
    if (r.kind != Overload::Chosen || r.decl == 0) return assign_members(e, cls, place, one, category, 0, 0, depth + 1);
    u32 fn = definition_of(s, r.decl, r.inst);
    if (fn == 0 || s->p->decls.data[fn].init == 0) fn = r.decl;
    const DeclSyntax* fx = syntax_or_null(s, fn);
    if (fx != nullptr && (fx->extra & kSyntaxDefaulted)) return assign_members(e, cls, place, one, category, fn, r.inst, depth + 1);
    const QualType fn_type = decl_type(s, fn, r.inst);
    const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
    if (ft.kind != TypeKind::Function || ft.c != 1 || s->p->decls.data[fn].init == 0 || !is_constexpr_function(s, fn)) return false;
    Value given = {};
    given.width = kWidthNamedObject;
    given.bits = category;
    Value** wanted = e->returned_place;
    e->returned_place = nullptr;
    e->arg_places = &given;
    Value result = {};
    const bool ran = run_function(e, fn, r.inst, fn_type, &one, 1, place, &result, depth + 1);
    e->arg_places = nullptr;
    e->returned_place = wanted;
    return ran;
}

// Object `to` of class `cls` assigned `from`, member by member, as the operator= does that the class has
// without writing one, or writes "= default" (`fn`, in `inst`).
static bool assign_members(Eval* e, QualType cls, const Value& to, const Value& from, u8 category, u32 fn, u32 inst, u32 depth) {
    Sema* s = e->s;
    Value target = to;
    Value source = from;
    part_of_base(s, cls, &target);
    part_of_base(s, cls, &source);
    if ((canonical(s, target.type) & ~kQualMask) != cls || (canonical(s, source.type) & ~kQualMask) != cls) return false;
    bool moves = false;
    if (fn != 0) {
        const QualType fn_type = decl_type(s, fn, inst);
        const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
        if (ft.kind != TypeKind::Function || ft.c != 1 || is_unresolved(s, s->type_lists.data[ft.b])) return false;
        moves = canonical_type(s, s->type_lists.data[ft.b]).kind == TypeKind::RValueRef;
    } else {
        bool declares = false;
        bool can_move = false;
        bool templates = false;
        if (!assignment_members(s, cls, &declares, &can_move, &templates)) return false;
        moves = can_move && (category & ~kNamedConst) != kLvalue;
    }
    u64 have = 0;
    const Value* slots = block_slots(e, target.object, &have);
    if (slots == nullptr || target.bits >= have || is_persistent_slot(s, slots + target.bits)) return false;
    note_write(e, slots + target.bits);
    return each_part(e, cls, source, moves ? u8{kXvalue} : static_cast<u8>(kLvalue | u32{kNamedConst}), target, true, depth);
}

// Object `to` of class `cls` assigned object `from`, which expression `node` gives (0: `category` says how it
// is named), by the operator= the class has without writing one. `fn` is that where it is written "= default", else 0.
static bool assign_named(Eval* e, QualType cls, const Value& to, const Value& from, u32 node, u32 fn, u32 inst, u32 depth) {
    Sema* s = e->s;
    if (!assigns_by_operator(s, cls)) return assign_object(e, cls, to, from);
    bool invalid = false;
    const Expr x = unevaluated_expr(s, node, e->env, &invalid);
    const u8 category = x.type == 0 || invalid || x.category == kLvalue ? u8{kLvalue} : u8{kXvalue};
    return assign_members(e, cls, to, from, category, fn, inst, depth);
}

// "++x", "x--" of an object of a class: its operator function, run on the object. `handled`
// is false, and nothing evaluated, if x is no object of a class.
static bool class_increment(Eval* e, u32 node, const Node& n, Value* out, u32 depth, bool* handled) {
    Sema* s = e->s;
    *handled = false;
    if (n.first == 0) return false;
    QualType held = expression_type(e, n.first, depth + 1);
    Type hc = held != 0 && !is_unresolved(s, held) ? canonical_type(s, held) : Type{};
    if (hc.kind == TypeKind::LValueRef || hc.kind == TypeKind::RValueRef) hc = canonical_type(s, hc.a);
    if (hc.kind != TypeKind::Record) return false;
    *handled = true;
    u32 fn = 0;
    u32 fn_inst = 0;
    if (!operator_function(s, node, e->env, &fn, &fn_inst, nullptr)) return fail(e, Why::Constant);
    u32 defined = definition_of(s, fn, fn_inst);
    if (defined != 0 && s->p->decls.data[defined].init != 0) fn = defined;
    QualType fn_type = decl_type(s, fn, fn_inst);
    const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
    if (ft.kind != TypeKind::Function || s->p->decls.data[fn].init == 0 || !is_constexpr_function(s, fn)) return fail(e, Why::Call);
    Value object = {};
    if (!eval(e, n.first, &object, depth + 1)) return false;
    if (!is_record_value(s, object)) return fail(e, Why::Call);
    bool member = s->p->scopes.data[s->p->decls.data[fn].scope].kind == ScopeKind::Class && !(s->p->decls.data[fn].flags & kDeclFriend);
    // (The postfix form's int is 0.)
    Value args[2] = {object, int_value(0)};
    if (member) return run_function(e, fn, fn_inst, fn_type, args + 1, ft.c, object, out, depth);
    return run_function(e, fn, fn_inst, fn_type, args, ft.c, Value{}, out, depth);
}

// An operator function run for its result. An object it returns outside any call needs cells to be made in, and is
// kept from them.
static bool run_operator(Eval* e, u32 fn, u32 fn_inst, QualType fn_type, Value* args, u32 argc, const Value& this_value, Value* out, u32 depth) {
    Sema* s = e->s;
    const QualType returned = canonical_type(s, fn_type).a;
    if (e->cells != nullptr || is_unresolved(s, returned) || canonical_type(s, returned).kind != TypeKind::Record) {
        return run_function(e, fn, fn_inst, fn_type, args, argc, this_value, out, depth);
    }
    Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, eval_cells(s));
    e->cells = &own;
    bool ok = run_function(e, fn, fn_inst, fn_type, args, argc, this_value, out, depth);
    if (ok && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
    e->cells = nullptr;
    temp_end(temp);
    return ok;
}

// Operator function `fn` of one operand, run on `operand`.
static bool unary_operator(Eval* e, u32 fn, u32 fn_inst, const Value& operand, Value* out, u32 depth) {
    Sema* s = e->s;
    u32 defined = definition_of(s, fn, fn_inst);
    if (defined != 0 && s->p->decls.data[defined].init != 0) fn = defined;
    QualType fn_type = decl_type(s, fn, fn_inst);
    const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
    if (ft.kind != TypeKind::Function || s->p->decls.data[fn].init == 0 || !is_constexpr_function(s, fn)) return fail(e, Why::Call);
    bool member = s->p->scopes.data[s->p->decls.data[fn].scope].kind == ScopeKind::Class && !(s->p->decls.data[fn].flags & kDeclFriend);
    Value arg = operand;
    if (member) return run_operator(e, fn, fn_inst, fn_type, nullptr, 0, operand, out, depth);
    return run_operator(e, fn, fn_inst, fn_type, &arg, 1, Value{}, out, depth);
}

// "v->m" where `node` is v, of a class: what the last of its operator-> functions gives, which is a pointer to a *pointee. -1 where v is of
// no class, 0 if it has no value, else 1.
static int arrow_operator(Eval* e, u32 node, Value* pointer, QualType* pointee, u32 depth) {
    Sema* s = e->s;
    u32 fns[kMostArrows] = {};
    u32 insts[kMostArrows] = {};
    u32 count = 0;
    *pointee = 0;
    const QualType to = arrow_pointee(e, node, fns, insts, &count, depth);
    if (count == 0) return -1;
    if (to == 0) {
        fail(e, Why::Call);
        return 0;
    }
    Value** wanted = e->returned_place;
    e->returned_place = nullptr;
    bool ok = eval(e, node, pointer, depth + 1) && (is_record_value(s, *pointer) || fail(e, Why::Constant));
    for (u32 i = 0; i < count && ok; ++i) {
        const Value object = *pointer;
        *pointer = {};
        ok = unary_operator(e, fns[i], insts[i], object, pointer, depth + 1);
    }
    e->returned_place = wanted;
    *pointee = to;
    return ok ? 1 : 0;
}

// The object whose member "v->m" names, by v's own operator->. (*as: its type, as the pointer has it.) -1, 0 or 1 as
// arrow_operator has it.
static int object_through_arrow(Eval* e, u32 node, Value* out, QualType* as, u32 depth) {
    Value pointer = {};
    QualType to = 0;
    if (const int done = arrow_operator(e, node, &pointer, &to, depth); done != 1) return done;
    if (as != nullptr) *as = to;
    *out = pointer;
    if (is_record_value(e->s, pointer) || object_at(e, pointer, canonical(e->s, to) & ~kQualMask, slot_count(e->s, to, 0), out)) return 1;
    fail(e, Why::Constant);
    return 0;
}

// "*it", "-x" or "~x" of object `object` of a class: its operator function, run on it.
static bool class_unary(Eval* e, u32 node, const Value& object, Value* out, u32 depth) {
    u32 fn = 0;
    u32 fn_inst = 0;
    if (!operator_function(e->s, node, e->env, &fn, &fn_inst, nullptr)) {
        // ("*p" of a class without an operator* that converts to a pointer.)
        const Node& n = e->s->p->nodes.data[node];
        Value pointer = object;
        if (static_cast<Tok>(n.op) != Tok::Star || e->returned_place != nullptr) return fail(e, Why::Constant);
        return pointer_of_object(e, n.first, &pointer, depth) && read_pointed(e, pointer, out);
    }
    return unary_operator(e, fn, fn_inst, object, out, depth);
}

// Whether `v` is a value of an enumeration, which an operator function may take. (Not of the one whose enumerator is
// being given its value: that one is of its underlying type up to its closing brace, [dcl.enum]/5.)
static bool is_enum_value(const Eval* e, const Value& v) {
    Sema* s = e->s;
    if (v.object != 0 || v.type == 0 || is_unresolved(s, v.type)) return false;
    const Type c = canonical_type(s, v.type);
    if (c.kind != TypeKind::Enum) return false;
    const Decl& of = s->p->decls.data[e->env.of];
    return of.kind != DeclKind::Enumerator || of.parent == 0 || tag_key(s, of.parent) != tag_key(s, c.a);
}

// The operator function that "a op b", or "op a" where `b` is null, calls for a value of an enumeration, "A | B" by the
// program's "constexpr E operator|(E, E)": false where none is and the operator is the language's own.
static bool enum_operator(Eval* e, u32 node, Tok op, const Value& a, const Value* b, u32* fn, u32* inst, bool* reversed) {
    Sema* s = e->s;
    if (!is_enum_value(e, a) && (b == nullptr || !is_enum_value(e, *b))) return false;
    const Expr operands[2] = {value_expr(s, a), b != nullptr ? value_expr(s, *b) : Expr{}};
    const u32 count = b != nullptr ? 2 : 1;
    // (Rewritten, C++20: "a != b" by operator==, "a < b" by operator<=>.)
    const bool equality = op == Tok::EqualEqual || op == Tok::ExclaimEqual;
    const bool order = op == Tok::Less || op == Tok::Greater || op == Tok::LessEqual || op == Tok::GreaterEqual;
    const Tok names[2] = {op, equality ? Tok::EqualEqual : order ? Tok::Spaceship : op};
    for (u32 i = 0; i < (names[1] != op ? 2u : 1u); ++i) {
        const OverloadResult r = resolve_operator(s, e->env.of, kNameOperatorTok + static_cast<u32>(names[i]), operands, count, names[i] == Tok::EqualEqual || names[i] == Tok::Spaceship);
        if (r.kind == Overload::None) continue;
        // (Beside the language's own, or not known from the types alone: as typing the expression has it.)
        if (r.kind != Overload::Chosen || r.worst != 1) return operator_function(s, node, e->env, fn, inst, reversed);
        *fn = r.decl;
        *inst = r.inst;
        *reversed = r.reversed;
        return true;
    }
    return false;
}

// Whether what is read of type `type` in the variable of block `object`, whose contents are not known, is a number or a pointer that no
// constant expression reads: neither it nor the variable is const.
static bool holds_variables(Sema* s, u32 object, QualType type) {
    const Parser* p = s->p;
    const u32 decl = s->const_cells.data[(object & ~kValuePersist) - 1].object;
    if (p->lang_c || type == 0 || is_unresolved(s, type) || has_specifier(s, decl, Kw::constexpr_)) return false;
    const QualType whole = decl_type(s, decl, 0);
    if (whole == 0 || is_unresolved(s, whole)) return false;
    QualType held = canonical(s, whole);
    while (type_of(s, held).kind == TypeKind::Array && !is_unresolved(s, type_of(s, held).a)) held = canonical(s, type_of(s, held).a) | (held & kQualMask);
    // (Through a pointer to const, "first(numbers)", it is still a variable's; a const member of an object may be one's own.)
    if ((held & kQualConst) || (type_of(s, held).kind == TypeKind::Record && (qt_quals(canonical(s, type)) & kQualConst))) return false;
    const Type c = canonical_type(s, type);
    return c.kind == TypeKind::Pointer || c.kind == TypeKind::Enum || (c.kind == TypeKind::Builtin && c.builtin != Builtin::Void);
}

// Called where the value of the expression at `node` could not be had and is wanted, an operand
// of a built-in operator: a variable named there that is not constant is never one. (Not asked of
// every name: one bound to a reference is not read.)
static void note_read(Eval* e, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    if (node == 0) return;
    Eval probe = *e;
    probe.why = Why::None;
    const NodeKind kind = p->nodes.data[node].kind;
    if (e->cells != nullptr && (kind == NodeKind::Subscript || kind == NodeKind::Member || (kind == NodeKind::Unary && static_cast<Tok>(p->nodes.data[node].op) == Tok::Star))) {
        // (Or an element or a member of one.)
        Value at = {};
        QualType type = 0;
        if (opaque_place(&probe, node, &at, &type, 0) && holds_variables(s, at.object, type)) e->never = kNeverConstant;
        return;
    }
    if (kind != NodeKind::Name) return;
    u32 decl = 0;
    u32 inst = 0;
    if (resolve_name(&probe, p->nodes.data[node], &decl, &inst) && never_readable(s, value_decl(s, decl), inst, e->frame == nullptr && e->calls == 0, e->followed)) e->never = kNeverConstant;
}

static bool eval_binary_plain(Eval* e, u32 node, const Node& n, Value* out, u32 depth) {
    Sema* s = e->s;
    Tok op = static_cast<Tok>(n.op);
    Value a = {};
    u32 right = s->p->nodes.data[n.first].next;
    Attempt attempt = {};
    attempt_begin(e, &attempt);
    e->member_bits = 0;
    const bool left_known = eval_operand(e, n.first, op, &a, depth + 1);
    if (left_known) promote_bit_field(e, n.first, &a);
    attempt_end(e, &attempt);
    if (!left_known) {
        note_read(e, n.first);
        // "A && B" where A needs the answer being worked out (a trait asked about
        // itself while its specializations are chosen) and B cannot be written with
        // these arguments: the arguments do not fit, which is an answer. So is B
        // deciding the whole by itself.
        // (Likewise where A is only not worked out here, a trait this does not compute:
        // B that is false decides "A && B", and B that is true "A || B".)
        Why first = e->why;
        // ("sizeof(T) == 0" of a closure laid out only once it is generated: no object has size
        // 0, so false whatever its size, as UE's TIsContiguousContainer asks of a lambda given
        // where a TArrayView or a TFunctionRef is taken.)
        if (first == Why::Closure && (op == Tok::EqualEqual || op == Tok::ExclaimEqual) && right != 0 && s->p->nodes.data[n.first].kind == NodeKind::Sizeof) {
            Value zero = {};
            Eval probe = *e;
            probe.why = Why::None;
            if (eval(&probe, right, &zero, depth + 1) && zero.object == 0 && zero.bits == 0) {
                e->why = Why::None;
                *out = bool_value(s, op == Tok::ExclaimEqual);
                return true;
            }
        }
        if (first == Why::Substitution || (op != Tok::AmpAmp && op != Tok::PipePipe) || right == 0) return false;
        e->why = Why::None;
        // (In a function's body A may write what is read later.)
        attempt_again(e, attempt);
        if (e->frame != nullptr && may_write(s->p, n.first, 0)) return fail(e, first);
        Value b = {};
        if (!eval(e, right, &b, depth + 1)) {
            if (e->why != Why::Substitution) e->why = first;
            return false;
        }
        if (is_true(s, b) != (op == Tok::PipePipe)) return fail(e, first);
        *out = bool_value(s, is_true(s, b));
        return true;
    }
    const bool logical = op == Tok::AmpAmp || op == Tok::PipePipe;
    bool truth = false;
    // (Of objects, "a && b" by an operator function of their own is not followed.)
    const auto own_operator = [&](const Value& v) {
        u32 fn = 0;
        u32 fn_inst = 0;
        return is_record_value(s, v) && operator_function(s, node, e->env, &fn, &fn_inst, nullptr);
    };
    if (logical) {
        if (own_operator(a)) return fail(e, Why::Constant);
        if (!condition_value(e, a, n.first, &truth, depth)) return false;
        if (truth == (op == Tok::PipePipe)) {
            // (Not evaluated, but the template's arguments are put into it all the same, and must fit: "is_void<R>::value ||
            // is_convertible<decltype(declval<F>()(declval<P>()...)), R>::value" is no answer for an F that cannot be called.)
            if (right != 0 && e->env.inst != 0 && e->frame == nullptr && e->calls == 0 && unevaluated_invalid(s, right, e->env)) return fail(e, Why::Substitution);
            *out = bool_value(s, truth);
            return true;
        }
    }
    // (What the left operand names, for an operator function, where the right one may change that.)
    Value left_place = {};
    QualType left_type = 0;
    if (!logical && e->cells != nullptr && right != 0 && may_write(s->p, right, 0) && (is_record_value(s, a) || class_operand(e, right))) name_argument(e, n.first, a, &left_place, &left_type, depth);
    Value b = {};
    e->member_bits = 0;
    if (!eval_operand(e, right, op, &b, depth + 1)) {
        note_read(e, right);
        return false;
    }
    promote_bit_field(e, right, &b);
    if (logical) {
        if (own_operator(b)) return fail(e, Why::Constant);
        if (!condition_value(e, b, right, &truth, depth)) return false;
        *out = bool_value(s, truth);
        return true;
    }
    u32 fn = 0;
    u32 fn_inst = 0;
    bool reversed = false;
    const bool objects = (is_record_value(s, a) && !stands_for_pointer(e, n.first, a, depth)) || (is_record_value(s, b) && !stands_for_pointer(e, right, b, depth));
    // (Or of an enumeration, "A | B" by the program's "constexpr E operator|(E, E)", where there is one.)
    if (objects || enum_operator(e, node, op, a, &b, &fn, &fn_inst, &reversed)) {
        // Of an object of a class: the operator function typing chooses, "a == b" by a
        // constexpr "friend bool operator==(const T&, const T&)" or a member taking b.
        if (objects && !operator_function(s, node, e->env, &fn, &fn_inst, &reversed)) return fail(e, Why::Constant);
        u32 defined = definition_of(s, fn, fn_inst);
        if (defined != 0 && s->p->decls.data[defined].init != 0) fn = defined;
        QualType fn_type = decl_type(s, fn, fn_inst);
        const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
        const DeclSyntax* fx = syntax_or_null(s, fn);
        if (ft.kind == TypeKind::Function && fx != nullptr && (fx->extra & kSyntaxDefaulted) && (ft.c == 1 || ft.c == 2)) {
            // "friend bool operator==(const T&, const T&) = default": equal where each member
            // is, in the class the parameter names (a base of the objects' own, as _Base128 is
            // of _Unsigned128).
            QualType param = s->type_lists.data[ft.b + ft.c - 1];
            const Type pc = canonical_type(s, param);
            QualType cls = canonical(s, pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef ? pc.a : param) & ~kQualMask;
            Value* sides[2] = {&a, &b};
            for (Value* side : sides) {
                if (is_record_value(s, *side)) continue;
                // ("p == 3": the number made an object of the class by its converting
                // constructor.)
                Value from = *side;
                Expr typed = value_expr(s, from);
                if (e->cells == nullptr || !construct(e, cls, &from, &typed, 1, side, depth + 1)) return fail(e, Why::Call);
            }
            // (The operands the other way round: so is what is asked of them.)
            Tok asked = op;
            if (reversed) asked = op == Tok::Less ? Tok::Greater : op == Tok::Greater ? Tok::Less : op == Tok::LessEqual ? Tok::GreaterEqual : op == Tok::GreaterEqual ? Tok::LessEqual : op;
            int answer = 0;
            if (!compare_by(e, fn, fn_inst, asked, reversed ? b : a, reversed ? a : b, &answer, depth)) return fail(e, Why::Call);
            if (op != Tok::Spaceship) {
                *out = bool_value(s, answer != 0);
                return true;
            }
            if (reversed && answer != 2) answer = -answer;
            return ordering_constant(s, ft.a, answer, out) || fail(e, Why::Constant);
        }
        if (ft.kind != TypeKind::Function || ft.c == 0 || ft.c > 2 || s->p->decls.data[fn].init == 0 || !is_constexpr_function(s, fn)) {
            return fail(e, Why::Call);
        }
        Value args[2] = {a, b};
        u32 nodes[2] = {n.first, right};
        const Value named[2] = {reversed ? Value{} : left_place, reversed ? left_place : Value{}};
        const QualType named_types[2] = {left_type, left_type};
        if (reversed) {
            args[0] = b;
            args[1] = a;
            nodes[0] = right;
            nodes[1] = n.first;
        }
        // (Rewritten, C++20: "a < b" by operator<=>, its result compared with 0; "a != b" by
        // operator==, its result negated.)
        u32 fn_name = s->p->decls.data[fn].name;
        bool three_way = fn_name == kNameOperatorTok + static_cast<u32>(Tok::Spaceship) && op != Tok::Spaceship;
        bool negated = fn_name == kNameOperatorTok + static_cast<u32>(Tok::EqualEqual) && op == Tok::ExclaimEqual;
        // (A number given for a parameter of a class, "o < 0" by operator<(strong_ordering,
        // _Literal_zero): the object its converting constructor makes, in cells of the call's.)
        u32 first = ft.c == 1 ? 1 : 0;
        bool converts = false;
        for (u32 i = first; i < 2; ++i) {
            const Type pc = canonical_type(s, s->type_lists.data[ft.b + i - first]);
            const Type held = pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef ? canonical_type(s, pc.a) : pc;
            converts = converts || (held.kind == TypeKind::Record && !is_record_value(s, args[i]));
        }
        if (!converts && !three_way) {
            bool ran = ft.c == 1 ? run_operator_at(e, fn, fn_inst, fn_type, args + 1, nodes + 1, 1, args[0], out, depth, named + 1, named_types + 1) : run_operator_at(e, fn, fn_inst, fn_type, args, nodes, 2, Value{}, out, depth, named, named_types);
            if (ran && negated) *out = bool_value(s, !is_true(s, *out));
            return ran;
        }
        // (Cells of its own, on the scratch arena, only outside any call, as eval_call makes them.)
        Cells own = {};
        Cells* outer = e->cells;
        Temp temp = {};
        if (outer == nullptr) {
            temp = temp_begin(&s->scratch);
            cells_make(&own, &s->scratch, eval_cells(s));
            e->cells = &own;
        }
        bool ok = true;
        for (u32 i = first; i < 2 && ok; ++i) {
            QualType param = s->type_lists.data[ft.b + i - first];
            const Type pc = canonical_type(s, param);
            QualType cls = canonical(s, pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef ? pc.a : param) & ~kQualMask;
            if (canonical_type(s, cls).kind != TypeKind::Record || is_record_value(s, args[i])) continue;
            Value from = args[i];
            Expr typed = value_expr(s, from);
            ok = construct(e, cls, &from, &typed, 1, &args[i], depth + 1);
        }
        if (ok) ok = ft.c == 1 ? run_operator_at(e, fn, fn_inst, fn_type, args + 1, nodes + 1, 1, args[0], out, depth, named + 1, named_types + 1) : run_operator_at(e, fn, fn_inst, fn_type, args, nodes, 2, Value{}, out, depth, named, named_types);
        if (ok && negated) *out = bool_value(s, !is_true(s, *out));
        if (ok && three_way && !is_record_value(s, *out)) {
            // (An "operator<=>" of the program's that gives a number: that number compared with 0.)
            const i64 given = out->is_unsigned ? static_cast<i64>(out->bits) : as_signed(*out);
            const i64 order = reversed ? -given : given;
            *out = bool_value(s, op == Tok::Less ? order < 0 : op == Tok::Greater ? order > 0 : op == Tok::LessEqual ? order <= 0 : order >= 0);
        } else if (ok && three_way) {
            int order = 2;
            if (!ordering_of(e, *out, &order)) ok = fail(e, Why::Constant);
            if (ok) {
                // (Reversed, "0 < (b <=> a)": the other way round.)
                if (reversed && order != 2) order = -order;
                *out = bool_value(s, order_holds(op, order));
            }
        }
        if (outer == nullptr) {
            if (ok && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
            e->cells = nullptr;
            temp_end(temp);
        }
        return ok;
    }
    if (op == Tok::Spaceship && a.object == 0 && b.object == 0) {
        // "a <=> b" of numbers: the comparison category's own constant, "strong_ordering::less",
        // and "equivalent" for equal (each category has one of that name).
        Value less = {};
        Value greater = {};
        Value equal = {};
        if (!apply_binary(s, Tok::Less, a, b, &less) || !apply_binary(s, Tok::Greater, a, b, &greater) ||
            !apply_binary(s, Tok::EqualEqual, a, b, &equal)) {
            return fail(e, Why::Constant);
        }
        Str name = is_true(s, less) ? str_lit("less") : is_true(s, greater) ? str_lit("greater") : is_true(s, equal) ? str_lit("equivalent") : str_lit("unordered");
        QualType category = std_ordering(s, is_floating(s, a) || is_floating(s, b) ? str_lit("partial_ordering") : str_lit("strong_ordering"));
        u32 member = 0;
        u32 member_inst = 0;
        Why why = Why::None;
        if (category == 0 || !class_member(s, canonical(s, category) & ~kQualMask, name, &member, &member_inst) || s->p->decls.data[member].kind != DeclKind::Var ||
            !decl_value_any(s, member, member_inst, out, &why)) {
            return fail(e, why == Why::None ? Why::Constant : why);
        }
        return true;
    }
    if (a.object != 0 || b.object != 0) return class_pointer_binary(e, op, n.first, s->p->nodes.data[n.first].next, a, b, out, depth);
    if ((op == Tok::EqualEqual || op == Tok::ExclaimEqual) && a.bits != b.bits && declared_in_functions(s, a, b)) b.bits = a.bits;
    if (!apply_binary(s, op, a, b, out)) {
        const bool divides = op == Tok::Slash || op == Tok::Percent;
        const bool shifts = op == Tok::LessLess || op == Tok::GreaterGreater;
        if (!is_floating(s, a) && !is_floating(s, b) && ((divides && b.bits == 0) || (shifts && b.bits >= a.width))) return not_constant(e, shifts ? kNeverArithmetic : kNeverConstant);
        return fail(e, Why::Constant);
    }
    if (!out->is_unsigned && !is_floating(s, a) && !is_floating(s, b) && !a.is_unsigned && !b.is_unsigned && overflows(op, value_signed(a), value_signed(b), out->width) && e->never == 0) e->never = kNeverArithmetic;
    if ((op == Tok::Pipe || op == Tok::Amp || op == Tok::Caret) && a.type != 0 && b.type != 0 &&
        (canonical(s, a.type) & ~kQualMask) == (canonical(s, b.type) & ~kQualMask)) {
        // "A | B" of an enum class's values, which no built-in operator takes: the one
        // the program declares for its flags (Unreal's ENUM_CLASS_FLAGS), whose value
        // is the enum's of those bits.
        const Type ct = canonical_type(s, a.type);
        if (ct.kind == TypeKind::Enum && expr_is_scoped_enum(s, ct)) out->type = canonical(s, a.type) & ~kQualMask;
    }
    return true;
}

// "static_cast<uint64_t>(x)" of an object: its class's conversion function to that type,
// explicit or not, run on it. (Out of eval, whose frame every call made in a constant's
// evaluation has on the stack.)
// `node`: the expression the object is, 0 for a named one, kNodeUnknown where it is not kept. Of conversion functions declared for one or the other ("operator bool()
// const &" beside "operator bool() &&"), it says which is called.
static u32 conversion_function(Eval* e, const Value& v, u32 node, QualType target, bool direct, u32* inst) {
    for (u32 steps = 0; node != kNodeUnknown && steps < 16 && node != 0 && e->s->p->nodes.data[node].kind == NodeKind::Paren; ++steps) node = e->s->p->nodes.data[node].first;
    const bool made = node != kNodeUnknown && node != 0 && e->s->p->nodes.data[node].kind == NodeKind::Construct;
    const QualType object = type_reference(e->s, canonical(e->s, v.type), made);
    u32 fn = 0;
    QualType holder = 0;
    if (value_conversion(e->s, object, target, direct, &fn, inst, &holder) == 1) return fn;
    return class_conversion_to(e->s, object, target, inst, direct);
}

static bool cast_by_conversion(Eval* e, const Value& v, u32 node, QualType target, bool direct, Value* out, u32 depth) {
    Sema* s = e->s;
    const bool known = node != kNodeUnknown;
    for (u32 steps = 0; known && steps < 16 && node != 0 && s->p->nodes.data[node].kind == NodeKind::Paren; ++steps) node = s->p->nodes.data[node].first;
    const NodeKind kind = !known ? NodeKind::None : node != 0 ? s->p->nodes.data[node].kind : NodeKind::Name;
    const bool named = kind == NodeKind::Name || kind == NodeKind::Subscript || kind == NodeKind::Unary;
    const bool made = kind == NodeKind::Construct;
    u32 conv_inst = 0;
    u32 conv = conversion_function(e, v, node, target, direct, &conv_inst);
    if (conv == 0) return fail(e, Why::Constant);
    if (!named && !made) {
        const QualType own = decl_type(s, conv, conv_inst);
        if (own != 0 && !is_unresolved(s, own) && (canonical_type(s, own).flags & (kTypeRefLValue | kTypeRefRValue))) return fail(e, Why::Constant);
    }
    u32 defined = definition_of(s, conv, conv_inst);
    if (defined != 0 && s->p->decls.data[defined].init != 0) conv = defined;
    QualType conv_type = decl_type(s, conv, conv_inst);
    if (conv_type == 0 || is_unresolved(s, conv_type) || s->p->decls.data[conv].init == 0 || !is_constexpr_function(s, conv)) return fail(e, Why::Call);
    Value given = {};
    if (!run_function(e, conv, conv_inst, conv_type, nullptr, 0, v, &given, depth + 1)) return false;
    if (given.object != 0 && !is_record_value(s, given) && canonical_type(s, target).kind == TypeKind::Pointer) {
        *out = given;  // (an address: it keeps the type it was made with)
        return true;
    }
    bool ok = false;
    *out = convert_to(s, given, target, &ok);
    return ok || fail(e, Why::Constant);
}

// A number, or a pointer, cast to `type`. (To a reference, "static_cast<const T& &&>(v)" in
// Forward: to what it refers to. To void, "(void)x": evaluated, and set aside. To a pointer, a
// pointer into an array or the null pointer: as it is.)
static bool cast_number(Eval* e, const Value& v, QualType type, Value* out) {
    Sema* s = e->s;
    QualType to = type;
    for (u32 k = 0; k < 2 && (canonical_type(s, to).kind == TypeKind::LValueRef || canonical_type(s, to).kind == TypeKind::RValueRef); ++k) to = canonical_type(s, to).a;
    if (canonical_type(s, to).kind == TypeKind::Builtin && canonical_type(s, to).builtin == Builtin::Void) {
        *out = v;
        return true;
    }
    if (to != type && canonical_type(s, to).kind == TypeKind::Array && v.object != 0 && !is_record_value(s, v)) {
        // An array named as a reference to one, "(T&&)Container" of Unreal's GetDataHelper: the
        // same array.
        *out = v;
        return true;
    }
    if (to != type && canonical_type(s, to).kind == TypeKind::Closure && is_closure_value(s, v)) {
        // A lambda named as a reference to its closure, "static_cast<F&&>(f)" of std::invoke:
        // the same closure.
        *out = v;
        return true;
    }
    // (A lambda converted to a pointer to its function: that function's address has no value here.)
    if (canonical_type(s, to).kind == TypeKind::Pointer && is_closure_value(s, v)) return fail(e, Why::Constant);
    if (canonical_type(s, to).kind == TypeKind::Pointer && (v.object != 0 || v.bits == 0)) {
        // (A pointer into an array, or the null pointer, "T*(nullptr)": itself.)
        *out = v.object != 0 ? opaque_as(s, to, v) : make_value(0, 64, true);
        // (The null pointer has the type it is cast to: "IsComposite((PropertyTraits*)nullptr)"
        // deduces T from it.)
        if (v.object == 0) out->type = canonical(s, to) & ~kQualMask;
        return true;
    }
    bool ok = false;
    const Type tc = canonical_type(s, to);
    if (tc.kind == TypeKind::Enum && v.object == 0 && !function_address_value(s, v)) {
        // To an enumeration: to its underlying type first, "(C)300" of an "enum class C : unsigned char" is 44.
        const u32 def = enum_definition_in(s, tc.a, tc.d);
        const QualType held = enum_number_type(s, def != 0 ? def : tc.a, tc.d);
        if (held != 0 && !is_unresolved(s, held)) {
            const Value number = convert_to(s, v, held, &ok);
            if (!ok) return fail(e, Why::Constant);
            *out = convert_to(s, number, to, &ok);
            return true;
        }
    }
    *out = convert_to(s, v, to, &ok);
    return ok || fail(e, Why::Constant);
}

// "f", "&f" or "&f<A>" of a function of a namespace or a static member function: its address
// (see function_address_value). False, with nothing failed, if `node` names no such one.
// Where class `target` is in an object laid out as `layout`, among its bases that are not
// virtual (or the class itself).
static bool plain_base_offset(Sema* s, const RecordLayout* layout, const RecordLayout* target, u64* offset, u32 depth) {
    if (layout == target) {
        *offset = 0;
        return true;
    }
    if (depth > 32) return false;
    for (u32 i = 0; i + layout->vbase_count < layout->base_count; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        u64 within = 0;
        if (inner != nullptr && plain_base_offset(s, inner, target, &within, depth + 1)) {
            *offset = base.offset + within;
            return true;
        }
    }
    return false;
}

// A pointer made from a number, through casts between classes, "static_cast<IFace*>((C*)1)" of
// UE's VTABLE_OFFSET: the number it is, *bits, moved by where each base is (a null pointer is
// not moved). Of the expression at `node`, a cast to a pointer; false if it is no such pointer.
static bool number_address(Eval* e, u32 node, u64* bits, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    if (node == 0 || depth > 8) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind != NodeKind::CStyleCast && n.kind != NodeKind::NamedCast) return false;
    if (n.kind == NodeKind::NamedCast && kw_at(s, n.tok) != Kw::static_cast_ && kw_at(s, n.tok) != Kw::reinterpret_cast_) return false;
    u32 type_node = n.first;
    if (type_node == 0 || p->nodes.data[type_node].kind != NodeKind::Type) return false;
    const Node& tn = p->nodes.data[type_node];
    u32 operand = tn.next;
    QualType to = read_type_id(s, tn.tok, tn.extra, e->env);
    if (operand == 0 || p->nodes.data[operand].next != 0 || to == 0 || is_unresolved(s, to) || canonical_type(s, to).kind != TypeKind::Pointer) return false;
    QualType to_class = canonical(s, canonical_type(s, to).a) & ~kQualMask;
    u32 inner = operand;
    while (inner != 0 && p->nodes.data[inner].kind == NodeKind::Paren) inner = p->nodes.data[inner].first;
    const Node& in = p->nodes.data[inner];
    if (in.kind == NodeKind::CStyleCast || in.kind == NodeKind::NamedCast) {
        const Node& itn = p->nodes.data[in.first];
        QualType from = in.first != 0 && itn.kind == NodeKind::Type ? read_type_id(s, itn.tok, itn.extra, e->env) : 0;
        if (from != 0 && !is_unresolved(s, from) && canonical_type(s, from).kind == TypeKind::Pointer) {
            // A pointer to a pointer: the same number, at its base's place for a derived class.
            u64 was = 0;
            if (!number_address(e, inner, &was, depth + 1)) return false;
            QualType from_class = canonical(s, canonical_type(s, from).a) & ~kQualMask;
            if (from_class == to_class || was == 0) {
                *bits = was;
                return true;
            }
            if (canonical_type(s, from_class).kind != TypeKind::Record || canonical_type(s, to_class).kind != TypeKind::Record) return false;
            Why why = Why::None;
            const RecordLayout* derived = sema_type_layout(s, from_class, &why);
            const RecordLayout* base = sema_type_layout(s, to_class, &why);
            u64 offset = 0;
            if (derived == nullptr || base == nullptr || !plain_base_offset(s, derived, base, &offset, 0)) return false;
            *bits = was + offset;
            return true;
        }
    }
    // A number to a pointer.
    Value v = {};
    Eval quiet = *e;
    if (!eval(&quiet, inner, &v, depth + 1) || v.object != 0 || is_floating(s, v) || function_address_value(s, v)) return false;
    if (v.type != 0 && (is_unresolved(s, v.type) || canonical_type(s, v.type).kind == TypeKind::Pointer)) return false;
    *bits = v.is_unsigned || v.width == 64 ? v.bits : static_cast<u64>(value_signed(v));
    return true;
}

// Where member `field` is in an object of class `record`, in bytes, and its type: among the
// class's own members, those of the unnamed structs and unions in it, and its bases'. False for
// a bit-field.
static bool field_byte_offset(Sema* s, QualType record, u32 field, u64* bytes, QualType* type, u32 depth) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, record);
    Why why = Why::None;
    const RecordLayout* layout = c.kind == TypeKind::Record && depth < 16 ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || layout->vbase_count != 0) return false;
    for (u32 i = 0; i < layout->field_count; ++i) {
        u32 f = s->field_decls.data[layout->first_field + i];
        u64 bits = s->field_offsets.data[layout->first_field + i];
        QualType ft = member_type(s, layout, f);
        if (ft == 0 || bits % 8 != 0) continue;
        if (f == field) {
            bool bit_field = false;
            (void)field_bit_width(s, field, layout->inst, &bit_field);
            *bytes = bits / 8;
            *type = ft;
            return !bit_field;
        }
        u64 inner = 0;
        if (p->decls.data[f].kind == DeclKind::Class && field_byte_offset(s, ft, field, &inner, type, depth + 1)) {
            *bytes = bits / 8 + inner;
            return true;
        }
    }
    for (u32 i = 0; i < layout->base_count; ++i) {
        const BasePlace b = s->bases.data[layout->first_base + i];
        u64 inner = 0;
        if (field_byte_offset(s, type_record(s, b.decl, b.inst), field, &inner, type, depth + 1)) {
            *bytes = b.offset + inner;
            return true;
        }
    }
    return false;
}

// "Items + 1" or "Items", of an array variable opaque_array_name finds: a pointer to that
// element, in the variable's block, in *out (of a pointer to the element's type). False if
// `node` is no such expression.
static bool opaque_array_offset(Eval* e, u32 node, Value* out) {
    Sema* s = e->s;
    const Parser* p = s->p;
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    if (node == 0) return false;
    const Node& n = p->nodes.data[node];
    QualType whole = 0;
    if (opaque_array_name(e, node, out, &whole)) {
        out->type = type_pointer(s, canonical_type(s, whole).a);
        return true;
    }
    Tok op = static_cast<Tok>(n.op);
    u32 left = 0;
    u32 right = 0;
    if (n.kind == NodeKind::Binary && (op == Tok::Plus || op == Tok::Minus) && n.first != 0) {
        left = n.first;
        right = p->nodes.data[left].next;
    } else if (n.kind == NodeKind::Unary && op == Tok::Amp && n.first != 0) {
        // ("&ga[1]": "ga + 1".)
        u32 element = n.first;
        while (p->nodes.data[element].kind == NodeKind::Paren && p->nodes.data[element].first != 0) element = p->nodes.data[element].first;
        if (p->nodes.data[element].kind != NodeKind::Subscript) return false;
        left = p->nodes.data[element].first;
        right = left != 0 ? p->nodes.data[left].next : 0;
        if (right != 0 && p->nodes.data[right].next != 0) return false;
        op = Tok::Plus;
    }
    if (right == 0 || !opaque_array_offset(e, left, out)) return false;
    Value count = {};
    Eval probe = *e;
    if (!eval(&probe, right, &count, 1) || count.object != 0 || count.width == 0 || count.width == kWidthUnknown) return false;
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    QualType element = canonical_type(s, out->type).a;
    if (!sema_size_align(s, element, &size, &align, &why)) return false;
    u64 steps = count.bits;
    if (!count.is_unsigned && count.width == 32) steps = static_cast<u64>(static_cast<i64>(static_cast<i32>(steps)));
    out->bits += (op == Tok::Plus ? steps : 0 - steps) * size;
    return true;
}

// "&fixed_address_empty_string" (protobuf's default string), "&_Vertex_default_instance_.
// _instance", "&_table_.header": the address of a variable of static storage (an extern one,
// defined in another file; one made with constants that point at each other), or of a member
// of one. Kept as that variable's address and the member's byte offset in it, with nothing
// known of what is in it (opaque_variable_block): an address, which nothing is read through.
// Not an array's (persist_variable_block keeps those whole) or a reference's.
static bool variable_address(Eval* e, u32 node, Value* out) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 members[8] = {};
    u32 member_count = 0;
    u32 root = node;
    bool through_pointer = false;  // the innermost member is named through "->"
    for (u32 steps = 0; root != 0 && steps < 16; ++steps) {
        const Node& n = p->nodes.data[root];
        if (n.kind == NodeKind::Paren) {
            root = n.first;
            continue;
        }
        if (n.kind != NodeKind::Member) break;
        bool arrow = n.op == static_cast<u16>(Tok::Arrow);
        if ((!arrow && n.op != static_cast<u16>(Tok::Period)) || n.first == 0 || member_count == 8) return false;
        members[member_count++] = root;
        root = n.first;
        if (arrow) {
            through_pointer = true;
            break;
        }
    }
    if (root == 0) return false;
    if (through_pointer) {
        // "&(Items + 1)->Id": the member of the object a constant address points to.
        Value base = {};
        Eval probe = *e;
        if (!opaque_array_offset(&probe, root, &base) &&
            (!eval(&probe, root, &base, 1) || base.object == 0 || base.type == 0 || !opaque_variable_block(s, base.object))) {
            return false;
        }
        const Type pc = canonical_type(s, base.type);
        if (pc.kind != TypeKind::Pointer) return false;
        u64 offset = base.bits;
        QualType at_type = pc.a;
        for (u32 i = member_count; i-- > 0;) {
            const PpToken& name = tok_at(s, p->nodes.data[members[i]].tok);
            u32 part = 0;
            if (const QualType named = named_class(&probe, p->nodes.data[members[i]], at_type); named != 0 && base_slot_of(s, at_type, named, &part, 0, true)) {
                offset += part;
                at_type = named;
            }
            const Type c = canonical_type(s, at_type);
            if (c.kind != TypeKind::Record || name.kind != Tok::Identifier || name.reserved != 0) return false;
            u32 field = 0;
            u32 member_inst = 0;
            u64 bytes = 0;
            QualType field_type = 0;
            Why why = Why::None;
            if (lookup_in_class(s, c.a, c.d, name.ident, &field, &member_inst, &why, 0) != Found::Yes || p->decls.data[field].kind != DeclKind::Field) return false;
            if (!field_byte_offset(s, canonical(s, at_type) & ~kQualMask, field, &bytes, &field_type, 0) || is_unresolved(s, field_type)) return false;
            const Type fc = canonical_type(s, field_type);
            if (fc.kind == TypeKind::LValueRef || fc.kind == TypeKind::RValueRef) return false;
            offset += bytes;
            at_type = field_type;
        }
        *out = make_value(offset, 64, true);
        out->object = base.object;
        out->type = type_pointer(s, at_type);
        return true;
    }
    const Node& n = p->nodes.data[root];
    // (Or a name in a template the parser could not look up, "&T::_table_.header" of protobuf's
    // TcParser::GetTable<T>(): the one it names in this instance.)
    if (n.kind != NodeKind::Name || (n.ref == 0 && n.extra == 0)) return false;
    Why why = Why::None;
    u64 offset = 0;
    QualType at_type = 0;
    u32 at = 0;
    if (n.ref != 0 && p->decls.data[n.ref].kind == DeclKind::Field) {
        // ("&header" in a member function run on such a variable, "Vertex_class_data_.base()":
        // the member of the object "this" is.)
        if (!is_record_value(s, e->this_value) || !opaque_variable_block(s, e->this_value.object) || member_count == 8) return false;
        at = e->this_value.object;
        offset = e->this_value.bits;
        at_type = e->this_value.type;
        members[member_count++] = root;
    } else {
        u32 decl = 0;
        u32 inst = 0;
        Eval probe = *e;
        if (!resolve_name(&probe, n, &decl, &inst)) return false;
        decl = value_decl(s, decl);
        // (A reference parameter given such a variable: that one.)
        Value given = {};
        const bool parameter = e->frame != nullptr && e->cells != nullptr && e->cells->for_image && p->decls.data[decl].kind == DeclKind::Param && eval(&probe, root, &given, 1) &&
                               is_record_value(s, given) && opaque_variable_block(s, given.object);
        const bool own = own_static(e, decl);
        if (!parameter && !own && !addressable_array_var(s, decl, inst)) return false;
        QualType type = parameter ? given.type : decl_type(s, decl, own ? inst : 0);
        if (parameter) {
            // (Named as its own class, which is not reached where it is a virtual base.)
            const QualType declared = decl_type(s, decl, inst);
            const Type dc = declared != 0 && !is_unresolved(s, declared) ? canonical_type(s, declared) : Type{};
            if ((dc.kind != TypeKind::LValueRef && dc.kind != TypeKind::RValueRef) || (canonical(s, dc.a) & ~kQualMask) != (canonical(s, type) & ~kQualMask)) return false;
        }
        if (type == 0 || is_unresolved(s, type) || (own && (canonical(s, type) & kQualConst))) return false;
        TypeKind kind = canonical_type(s, type).kind;
        const bool whole = kind == TypeKind::Array && member_count == 0 && e->cells != nullptr && e->cells->for_image;  // ("&Buffer")
        if ((kind == TypeKind::Array && !whole) || kind == TypeKind::LValueRef || kind == TypeKind::RValueRef || kind == TypeKind::Function) return false;
        at = parameter ? given.object : persist_variable_block(s, decl, canonical(s, type) & ~kQualMask, nullptr, 0);
        if (at == 0 || !opaque_variable_block(s, at)) return false;
        offset = given.bits;
        at_type = type;
    }
    // Its members named, outermost last: each found in the class of the one before.
    for (u32 i = member_count; i-- > 0;) {
        const PpToken& name = tok_at(s, p->nodes.data[members[i]].tok);
        u32 part = 0;
        if (const QualType base = named_class(e, p->nodes.data[members[i]], at_type); base != 0 && base_slot_of(s, at_type, base, &part, 0, true)) {
            offset += part;
            at_type = base;
        }
        const Type c = canonical_type(s, at_type);
        if (c.kind != TypeKind::Record || name.kind != Tok::Identifier || name.reserved != 0) return false;
        u32 field = 0;
        u32 member_inst = 0;
        u64 bytes = 0;
        QualType field_type = 0;
        if (lookup_in_class(s, c.a, c.d, name.ident, &field, &member_inst, &why, 0) != Found::Yes || p->decls.data[field].kind != DeclKind::Field) return false;
        if (!field_byte_offset(s, canonical(s, at_type) & ~kQualMask, field, &bytes, &field_type, 0) || is_unresolved(s, field_type)) return false;
        const Type fc = canonical_type(s, field_type);
        if (fc.kind == TypeKind::LValueRef || fc.kind == TypeKind::RValueRef) return false;
        offset += bytes;
        at_type = field_type;
    }
    *out = make_value(offset, 64, true);
    out->object = at;
    out->type = type_pointer(s, at_type);
    return true;
}

static bool function_value(Eval* e, u32 node, Value* out) {
    Sema* s = e->s;
    u32 named = node;
    for (u32 steps = 0; steps < 4 && named != 0; ++steps) {
        const Node& at = s->p->nodes.data[named];
        if (!(at.kind == NodeKind::Paren || (at.kind == NodeKind::Unary && static_cast<Tok>(at.op) == Tok::Amp))) break;
        named = at.first;
    }
    if (named == 0 || s->p->nodes.data[named].kind != NodeKind::Name) return false;
    // (Or a name in a template the parser could not look up, "&T::PlacementNew_": the one it
    // names in this instance.)
    u32 ref = s->p->nodes.data[named].ref;
    if (ref != 0 && s->p->decls.data[ref].kind != DeclKind::Function && s->p->decls.data[ref].kind != DeclKind::FunctionTemplate) return false;
    TArg arg = {};
    if (!function_address_arg(s, node, e->env, &arg, 0) || arg.kind != ArgKind::Value || arg.reserved != kArgFunction || arg.type == 0) return false;
    const Type& c = canonical_type(s, arg.type);
    // (A pointer to a member function only among an evaluation's objects: a template's argument is read as what it names.)
    if ((c.kind != TypeKind::Pointer && (c.kind != TypeKind::MemberPointer || e->cells == nullptr)) || canonical_type(s, c.a).kind != TypeKind::Function || static_cast<u32>(arg.value) == 0) return false;
    *out = value_of_arg(s, arg);
    if (c.kind == TypeKind::MemberPointer) out->type = canonical(s, arg.type) & ~kQualMask;
    return true;
}

// The lvalue at `node` in a variable whose contents are not known, "Pairs[1].Inner.Row[2]" or "P->Row": the variable's block and how
// many bytes into it, in *out, and in *type its type. False if it is none, or outside of an array it goes through.
static bool opaque_place(Eval* e, u32 node, Value* out, QualType* type, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 64) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Paren) return opaque_place(e, n.first, out, type, depth + 1);
    const bool own_field = n.kind == NodeKind::Name && n.ref != 0 && is_record_value(s, e->this_value) && field_of_this(s, value_decl(s, n.ref), e->this_value);
    if (own_field || n.kind == NodeKind::Member) {
        // (A member that is a reference, of an object held here: what that is bound to.)
        Eval probe = *e;
        u32 object = 0;
        u32 at = 0;
        if (member_slot(&probe, node, &object, &at, type, depth + 1) && opaque_variable_block(s, object)) {
            *out = make_value(at, 64, true);
            out->object = object;
            return !is_unresolved(s, *type);
        }
        if (own_field && opaque_variable_block(s, e->this_value.object)) {
            u64 bytes = 0;
            *out = e->this_value;
            if (!field_byte_offset(s, canonical(s, e->this_value.type) & ~kQualMask, value_decl(s, n.ref), &bytes, type, 0) || *type == 0 || is_unresolved(s, *type)) return false;
            const TypeKind kind = canonical_type(s, *type).kind;
            out->bits += bytes;
            return kind != TypeKind::LValueRef && kind != TypeKind::RValueRef;
        }
    }
    if (own_field) return false;
    if (n.kind == NodeKind::Name) {
        u32 decl = 0;
        u32 inst = 0;
        // (What a reference of this call is bound to; or a member of the object it is made for.)
        for (u32 i = e->frame != nullptr && n.ref != 0 ? e->frame->count : 0; i-- > 0;) {
            if (e->frame->decls[i] != n.ref) continue;
            const Value* held = referred(e, &e->frame->values[i]);
            if (held == nullptr || !is_record_value(s, *held) || !opaque_variable_block(s, held->object)) return false;
            *out = *held;
            *type = held->type;
            return true;
        }
        if (n.ref == 0 || !resolve_name(e, n, &decl, &inst)) return false;
        decl = value_decl(s, decl);
        if (p->decls.data[decl].kind != DeclKind::Var || !addressable_array_var(s, decl, inst)) return false;
        *type = decl_type(s, decl, 0);
        if (*type == 0 || is_unresolved(s, *type)) return false;
        const TypeKind kind = canonical_type(s, *type).kind;
        const u32 at = kind == TypeKind::LValueRef || kind == TypeKind::RValueRef ? 0 : persist_variable_block(s, decl, canonical(s, *type) & ~kQualMask, nullptr, 0);
        *out = make_value(0, 64, true);
        out->object = at;
        return at != 0 && opaque_variable_block(s, at);
    }
    // What a pointer in it points to.
    const auto pointed = [&](u32 pointer) {
        if (!eval(e, pointer, out, depth + 1) || out->object == 0 || is_record_value(s, *out) || is_closure_value(s, *out) || !opaque_variable_block(s, out->object)) return false;
        if (out->type == 0) out->type = expression_type(e, pointer, depth + 1);  // (what a function returned)
        if (out->type == 0 || is_unresolved(s, out->type) || canonical_type(s, out->type).kind != TypeKind::Pointer) return false;
        *type = canonical_type(s, out->type).a;
        return !is_unresolved(s, *type);
    };
    if (n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Star) return pointed(n.first);
    if (n.kind == NodeKind::Subscript && n.first != 0) {
        const u32 index = p->nodes.data[n.first].next;
        Value by = {};
        if (index == 0 || p->nodes.data[index].next != 0) return false;
        Eval probe = *e;
        if (opaque_place(&probe, n.first, out, type, depth + 1) && canonical_type(s, *type).kind == TypeKind::Array) {
            out->type = canonical(s, *type) & ~kQualMask;
        } else if (!pointed(n.first)) {
            return false;
        }
        if (!eval(e, index, &by, depth + 1) || by.object != 0 || is_floating(s, by)) return false;
        const bool array = canonical_type(s, out->type).kind == TypeKind::Array;
        const Type row = array ? canonical_type(s, out->type) : Type{};
        const u64 count = by.is_unsigned || by.width == 64 ? by.bits : static_cast<u64>(value_signed(by));
        if (array && !(row.flags & kTypeIncomplete) && count > row.b) return row.b != 0 && not_constant(e);
        const Value from = *out;
        if (!opaque_binary(e, Tok::Plus, from, by, out)) return false;
        *type = canonical_type(s, out->type).a;
        return true;
    }
    if (n.kind == NodeKind::Call) {
        // (The object a function returns a reference to. It has been run before to no use, perhaps: so not for a long chain of
        // calls, "log.a().b().c()", where each would run all before it twice.)
        u32 calls = 0;
        for (u32 at = node; at != 0; at = p->nodes.data[at].first) {
            const NodeKind kind = p->nodes.data[at].kind;
            if (kind != NodeKind::Call && kind != NodeKind::Member && kind != NodeKind::Subscript && kind != NodeKind::Paren) break;
            if (kind == NodeKind::Call && ++calls > 4) return false;
        }
        if (!eval(e, node, out, depth + 1) || !is_record_value(s, *out) || !opaque_variable_block(s, out->object)) return false;
        *type = out->type;
        return true;
    }
    if (n.kind != NodeKind::Member || n.first == 0) return false;
    if (n.op == static_cast<u16>(Tok::Arrow) ? !pointed(n.first) : !opaque_place(e, n.first, out, type, depth + 1)) return false;
    const PpToken& name = tok_at(s, n.tok);
    u32 part = 0;
    if (const QualType base = named_class(e, n, *type); base != 0 && base_slot_of(s, *type, base, &part, 0, true)) {
        out->bits += part;
        *type = base;
    }
    const Type c = canonical_type(s, *type);
    if (c.kind != TypeKind::Record || name.kind != Tok::Identifier || name.reserved != 0) return false;
    u32 field = 0;
    u32 inst = 0;
    u64 bytes = 0;
    QualType held = 0;
    Why why = Why::None;
    if (lookup_in_class(s, c.a, c.d, name.ident, &field, &inst, &why, 0) != Found::Yes || p->decls.data[field].kind != DeclKind::Field) return false;
    if (!field_byte_offset(s, canonical(s, *type) & ~kQualMask, field, &bytes, &held, 0) || is_unresolved(s, held)) return false;
    const TypeKind kind = canonical_type(s, held).kind;
    if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) return false;
    out->bits += bytes;
    *type = held;
    return true;
}

// The address of that lvalue; or (`decays`) of the first element of one that is an array, where `node` could not be evaluated.
static bool opaque_place_address(Eval* e, u32 node, bool decays, Value* out, u32 depth) {
    if (e->cells == nullptr) return false;
    Eval probe = *e;
    probe.why = Why::None;
    Value at = {};
    QualType type = 0;
    if (!opaque_place(&probe, node, &at, &type, depth + 1)) {
        if (probe.never == kNeverConstant) e->never = kNeverConstant;
        return false;
    }
    const Type c = canonical_type(e->s, type);
    if (decays && (c.kind != TypeKind::Array || is_unresolved(e->s, c.a))) return false;
    at.type = type_pointer(e->s, decays ? canonical(e->s, c.a) : canonical(e->s, type));
    *out = at;
    return true;
}

// What the literal operator chosen for a literal returns for `args`.
static bool run_literal(Eval* e, const LiteralCall& call, Value* args, u32 argc, Value* out, u32 depth) {
    Sema* s = e->s;
    if (call.r.kind != Overload::Chosen || call.r.decl == 0) return fail(e, Why::Call);
    u32 fn = call.r.decl;
    u32 defined = definition_of(s, fn, call.r.inst);
    if (defined != 0 && s->p->decls.data[defined].init != 0) fn = defined;
    QualType fn_type = decl_type(s, fn, call.r.inst);
    const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
    if (ft.kind != TypeKind::Function || ft.c != argc || s->p->decls.data[fn].init == 0 || !is_constexpr_function(s, fn)) return fail(e, Why::Call);
    return run_function(e, fn, call.r.inst, fn_type, args, argc, Value{}, out, depth);
}

// "64_zu", "1.5_deg": a number with a suffix of the program's own.
static bool eval_number_udl(Eval* e, const Node& n, Value* out, u32 depth) {
    Sema* s = e->s;
    const LiteralCall call = number_literal_call(s, e->env.of, n.tok);
    if (call.r.kind != Overload::Chosen) return false;
    if (call.form == LiteralForm::Arguments) return run_literal(e, call, nullptr, 0, out, depth);
    Temp temp = temp_begin(&s->scratch);
    Str text = pp_spelling(s->p->pp, &s->scratch, tok_at(s, n.tok));
    bool floating = false;
    u64 at = number_user_suffix(text, &floating);
    Str number = Str{text.data, at};
    Value arg = {};
    bool ok = at != 0;
    if (ok && call.form == LiteralForm::Text) {
        ok = string_of_text(e, number, &arg);
        arg.type = type_pointer(s, type_builtin(s, Builtin::Char) | kQualConst);
    } else if (ok && floating) {
        ok = floating_of_text(s, number, &arg);
        arg.type = type_builtin(s, Builtin::LongDouble);
    } else if (ok) {
        u64 value = 0;
        ok = integer_of_text(number, &value);
        arg = make_value(value, 64, true);
        arg.type = type_builtin(s, Builtin::ULongLong);
    }
    temp_end(temp);
    return ok && run_literal(e, call, &arg, 1, out, depth);
}

// 'c'_x: a character with one.
static bool eval_character_udl(Eval* e, const Node& n, Value* out, u32 depth) {
    Value arg = {};
    if (!eval_char(e->s, n.tok, &arg)) return fail(e, Why::Constant);
    const LiteralCall call = character_literal_call(e->s, e->env.of, n.tok, arg.type);
    return run_literal(e, call, &arg, 1, out, depth);
}

// eval_member_of `field`, in instance `inst` of its class; or, of an array in a variable whose contents are not known, a pointer to its
// first element.
static bool eval_field(Eval* e, u32 node, u32 field, u32 inst, Value* out, u32 depth) {
    const Why why = e->why;
    const u8 never = e->never;
    if (e->s->p->nodes.data[node].kind == NodeKind::Name ? eval_member(e, node, out, depth) : eval_member_of(e, node, out, depth)) return true;
    const QualType type = e->cells != nullptr && e->s->p->decls.data[field].kind == DeclKind::Field ? decl_type(e->s, field, inst) : 0;
    if (type == 0 || is_unresolved(e->s, type) || canonical_type(e->s, type).kind != TypeKind::Array) return false;
    if (!opaque_place_address(e, node, true, out, depth)) return false;
    e->why = why;
    e->never = never;
    return true;
}

static bool eval_new(Eval* e, u32 node, Value* out, u32 depth);
static bool eval_delete(Eval* e, u32 node, Value* out, u32 depth);
static bool eval_node(Eval* e, u32 node, Value* out, u32 depth);
bool eval(Eval* e, u32 node, Value* out, u32 depth) {
    if (e->cells == nullptr) return eval_node(e, node, out, depth);
    Cells* cells = e->cells;
    const u32 living = cells->living_count;
    if (eval_node(e, node, out, depth)) return true;
    if (cells->living_count > living) cells->living_count = living;  // (what it made so far: it may be evaluated another way)
    return false;
}
// Whether the dynamic_cast of `operand` to `type` is to the class it is known as or to a base of it. Any other asks what class the
// whole object is of, which a value does not say: such a cast is made when the program runs.
static bool casts_up(Eval* e, u32 operand, QualType type, u32 depth) {
    Sema* s = e->s;
    QualType given = expression_type(e, operand, depth + 1);
    bool invalid = false;
    if (given == 0) given = unevaluated_type(s, operand, e->env, &invalid);
    if (given == 0 || invalid || is_unresolved(s, given)) return false;
    const auto pointee = [s](QualType of) {
        Type c = canonical_type(s, of);
        if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) c = canonical_type(s, c.a);
        return c.kind == TypeKind::Pointer ? canonical_type(s, c.a) : c;
    };
    const Type from = pointee(given);
    const Type to = pointee(type);
    if (from.kind != TypeKind::Record || to.kind != TypeKind::Record) return false;
    bool derives = from.a == to.a && from.d == to.d;
    Why why = Why::None;
    return derives || (is_base_of(s, Entity{to.a, to.d}, Entity{from.a, from.d}, &derives, &why, 0) && derives);
}

// Whether `node`, the left of a comma, only names a variable or a member of one: nothing is read there, so "(z, 3)" is a constant
// whatever z is. (Not a volatile one, which is read, nor a reference, whose object is not known.)
static bool names_without_reading(Eval* e, u32 node, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 16) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Paren) return names_without_reading(e, n.first, depth + 1);
    if (n.kind == NodeKind::Comma) {
        for (u32 c = n.first; c != 0; c = p->nodes.data[c].next) {
            if (!names_without_reading(e, c, depth + 1)) return false;
        }
        return true;
    }
    QualType type = 0;
    if (n.kind == NodeKind::Member && n.op != static_cast<u16>(Tok::Arrow)) {
        if (!names_without_reading(e, n.first, depth + 1)) return false;
        type = expression_type(e, node, 0);
    } else if (n.kind == NodeKind::Name) {
        u32 decl = 0;
        u32 inst = 0;
        if (n.ref == 0 || !resolve_name(e, n, &decl, &inst) || (p->decls.data[decl].kind != DeclKind::Var && p->decls.data[decl].kind != DeclKind::Param)) return false;
        type = decl_type(s, decl, inst);
    }
    if (type == 0 || is_unresolved(s, type) || (canonical(s, type) & kQualVolatile)) return false;
    const TypeKind kind = canonical_type(s, type).kind;
    return kind != TypeKind::LValueRef && kind != TypeKind::RValueRef;
}

static bool eval_node(Eval* e, u32 node, Value* out, u32 depth) {
    Sema* s = e->s;
    if (node == 0 || depth > 256) return fail(e, Why::Constant);
    const Node n = s->p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Number: return eval_number(s, n.tok, out) || eval_floating(s, n.tok, out) || eval_number_udl(e, n, out, depth + 1) || fail(e, Why::Constant);
        case NodeKind::Char:
            if (tok_at(s, n.tok).flags & kTokHasUdSuffix) return eval_character_udl(e, n, out, depth + 1);
            return eval_char(s, n.tok, out) || fail(e, Why::Constant);
        case NodeKind::String: return eval_string(e, n, out, depth + 1);
        case NodeKind::Bool:
            *out = bool_value(s, kw_at(s, n.tok) == Kw::true_);
            return true;
        case NodeKind::Nullptr:
            // The null pointer: no object, address 0. ("__null" is the number 0.)
            if (kw_at(s, n.tok) != Kw::nullptr_) {
                *out = make_value(0, 64, false);
                out->type = type_builtin(s, Builtin::LongLong);
                return true;
            }
            *out = make_value(0, 64, true);
            out->type = type_builtin(s, Builtin::NullPtr);
            return true;
        case NodeKind::Paren: return eval(e, n.first, out, depth + 1);
        case NodeKind::Extension:
            // ("__extension__ x": x.)
            if (kw_at(s, n.tok) != Kw::extension || n.first == 0) return fail(e, Why::Constant);
            return eval(e, n.first, out, depth + 1);
        case NodeKind::Member: {
            // "Object.Member" of a static data member or an enumerator: its value, whatever the
            // object holds ("LogTemp.CompileTimeVerbosity" in UE_LOGFMT). Of a field: its slot in
            // an object made here.
            const PpToken& name = tok_at(s, n.tok);
            if (n.first == 0 || name.kind != Tok::Identifier || name.reserved != 0 || (n.tok > 0 && tok_is(s, n.tok - 1, Tok::ColonColon))) return eval_member(e, node, out, depth);
            QualType object_type = expression_type(e, n.first, depth + 1);
            Type oc = object_type != 0 && !is_unresolved(s, object_type) ? canonical_type(s, object_type) : Type{};
            if (oc.kind == TypeKind::LValueRef || oc.kind == TypeKind::RValueRef) oc = canonical_type(s, oc.a);
            if (oc.kind == TypeKind::Pointer && static_cast<Tok>(n.op) == Tok::Arrow) oc = canonical_type(s, oc.a);
            else if (oc.kind == TypeKind::Record && static_cast<Tok>(n.op) == Tok::Arrow) oc = class_through_arrow(e, n.first, depth);
            u32 found = 0;
            u32 found_inst = 0;
            Why why = Why::None;
            if (oc.kind != TypeKind::Record || lookup_in_class(s, oc.a, oc.d, name.ident, &found, &found_inst, &why, 0) != Found::Yes) return eval_member_of(e, node, out, depth);
            const Decl& fd = s->p->decls.data[found];
            if (fd.kind != DeclKind::Enumerator && fd.kind != DeclKind::Var) return eval_field(e, node, found, found_inst, out, depth);
            if (!decl_value_any(s, found, found_inst, out, &why) && !(e->cells != nullptr && fd.kind == DeclKind::Var && lambda_of_variable(s, found, found_inst, out))) return fail(e, why == Why::None ? Why::Constant : why);
            return true;
        }
        case NodeKind::Assign: {
            bool handled = false;
            bool ok = class_assign(e, node, n, out, depth, &handled);
            if (handled) return ok;
            return eval_write(e, n, out, depth);
        }
        case NodeKind::Postfix: {
            bool handled = false;
            bool ok = class_increment(e, node, n, out, depth, &handled);
            if (handled) return ok;
            return eval_write(e, n, out, depth);
        }
        case NodeKind::Subscript: {
            if (n.first != 0 && (s->p->nodes.data[n.first].next == 0 || s->p->nodes.data[s->p->nodes.data[n.first].next].next != 0)) {
                // "m[i, j]" and "m[]": a call of the object's operator[].
                e->call_node = node;
                return eval_call(e, n, out, depth);
            }
            if (subscript_call(e, n, out, depth)) return true;
            if (e->why != Why::None) return false;
            if (n.first != 0) {
                // "p[i]" of a pointer to objects of a class.
                QualType element = 0;
                TypeKind as = TypeKind::None;
                const u64 stride = pointed_stride(e, n.first, &element, &as, true, depth);
                if (stride != 0 && as == TypeKind::Pointer) {
                    Value base = {};
                    Value index = {};
                    if (!eval(e, n.first, &base, depth + 1) || !eval(e, s->p->nodes.data[n.first].next, &index, depth + 1)) return false;
                    if (index.object != 0) return fail(e, Why::Constant);
                    base.bits += scaled(index, stride).bits;
                    return (canonical_type(s, element).kind == TypeKind::Array ? row_at(e, base, stride, out) : object_at(e, base, element, stride, out)) || fail(e, Why::Constant);
                }
            }
            if (subscript_row(e, n, out, depth)) return true;
            if (e->why != Why::None) return false;
            const u8 never = e->never;
            Value* place = place_of(e, node, depth + 1);
            if (place == nullptr) {
                const QualType row = e->cells != nullptr ? expression_type(e, node, depth + 1) : 0;
                if (row == 0 || is_unresolved(s, row) || canonical_type(s, row).kind != TypeKind::Array || !opaque_place_address(e, node, true, out, depth)) return false;
                e->why = Why::None;
                e->never = never;
                return true;
            }
            if (place->width == kWidthUnknown) return fail(e, Why::Constant);
            *out = *place;
            if (out->width == 0 && out->object == 0 && out->type == 0) unset_as_zero(e, node, out, depth);
            return true;
        }
        case NodeKind::Unary: {
            if (static_cast<Tok>(n.op) == Tok::PlusPlus || static_cast<Tok>(n.op) == Tok::MinusMinus) {
                bool handled = false;
                bool ok = class_increment(e, node, n, out, depth, &handled);
                if (handled) return ok;
                return eval_write(e, n, out, depth);
            }
            // (Not of an object whose class has an operator& of its own: what that gives, below.)
            const bool address = static_cast<Tok>(n.op) == Tok::Amp && !own_address_operator(s, node, e->env);
            if (address) {
                e->addressed = n.first;
                while (s->p->nodes.data[e->addressed].kind == NodeKind::Paren && s->p->nodes.data[e->addressed].first != 0) e->addressed = s->p->nodes.data[e->addressed].first;
            }
            if (address && element_address(e, n.first, out, depth)) return true;
            if (e->why != Why::None) return false;
            if (address && referred_place(e, n.first, out)) return true;
            if (address && scalar_address(e, n.first, out, depth)) return true;
            if (address && object_address(e, n.first, out, depth)) return true;
            if (address && function_value(e, node, out)) return true;
            if (address && opaque_array_offset(e, node, out)) return true;
            if (address && variable_address(e, n.first, out)) return true;
            if (address && opaque_place_address(e, n.first, false, out, depth)) return true;
            if (address && s->p->nodes.data[n.first].kind == NodeKind::Name) {
                // "&C::m" of a data member: its offset, a pointer to a member of that class.
                TArg member = {};
                if (function_address_arg(s, node, e->env, &member, depth + 1) && member.reserved == kArgMember) {
                    *out = make_value(member.value, 64, false);
                    out->type = member.type;
                    return true;
                }
            }
            if (static_cast<Tok>(n.op) == Tok::Star && n.first != 0 && s->p->nodes.data[n.first].kind == NodeKind::This && is_record_value(s, e->this_value)) {
                *out = e->this_value;  // "*this": the object
                return true;
            }
            Value v = {};
            e->member_bits = 0;
            if (!(static_cast<Tok>(n.op) == Tok::Exclaim ? eval_condition(e, n.first, &v, depth + 1) : eval(e, n.first, &v, depth + 1))) return false;
            if (static_cast<Tok>(n.op) == Tok::Exclaim && is_record_value(s, v)) {
                // ("!std::is_same<V, ESkip>()": of the bool its conversion function gives.)
                bool truth = false;
                if (!condition_value(e, v, n.first, &truth, depth)) return false;
                *out = bool_value(s, !truth);
                return true;
            }
            if (static_cast<Tok>(n.op) == Tok::Exclaim && v.object != 0 && !is_record_value(s, v)) {
                *out = bool_value(s, false);  // ("!p" of a pointer into an array: it is not null)
                return true;
            }
            if (static_cast<Tok>(n.op) == Tok::Plus && v.object != 0 && !is_record_value(s, v) && !is_closure_value(s, v)) {
                // "+Container" of an array (Unreal's GetDataImpl) or of a pointer into one: that
                // pointer, to the first element of an array.
                *out = v;
                QualType array = v.type != 0 && !is_unresolved(s, v.type) && canonical_type(s, v.type).kind == TypeKind::Array ? v.type : array_type_of(e, n.first, depth);
                if (array != 0) out->type = type_pointer(s, canonical_type(s, array).a);
                return true;
            }
            if ((static_cast<Tok>(n.op) == Tok::Minus || static_cast<Tok>(n.op) == Tok::Tilde) && is_record_value(s, v)) {
                // (A class with no operator- (operator~) of its own, "-C<int, 6>{}": the built-in one, of what its
                // one conversion function gives.)
                u32 own_fn = 0;
                u32 own_inst = 0;
                if (!operator_function(s, node, e->env, &own_fn, &own_inst, nullptr)) {
                    Value converted = {};
                    if (!number_of_object(e, v, n.first, static_cast<Tok>(n.op), &converted, depth + 1)) return false;
                    if (is_floating(s, converted)) return fail(e, Why::Constant);
                    *out = static_cast<Tok>(n.op) == Tok::Minus ? make_value(0 - converted.bits, converted.width, converted.is_unsigned) : make_value(~converted.bits, converted.width, converted.is_unsigned);
                    return true;
                }
            }
            if ((static_cast<Tok>(n.op) == Tok::Star || static_cast<Tok>(n.op) == Tok::Minus || static_cast<Tok>(n.op) == Tok::Tilde || static_cast<Tok>(n.op) == Tok::Amp) && is_record_value(s, v)) {
                // "*it" of an iterator: its operator*.
                if (e->cells != nullptr) return class_unary(e, node, v, out, depth);
                Temp temp = temp_begin(&s->scratch);
                Cells own = {};
                cells_make(&own, &s->scratch, eval_cells(s));
                e->cells = &own;
                bool ok = class_unary(e, node, v, out, depth);
                if (ok && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
                e->cells = nullptr;
                temp_end(temp);
                return ok;
            }
            if (static_cast<Tok>(n.op) == Tok::Star) {
                if (function_address_value(s, v)) {
                    *out = v;  // ("(*table[1])(5)": the function, which is a pointer to it again)
                    return true;
                }
                to_contents(s, &v);
                QualType element = 0;
                const u64 stride = v.object != 0 && !is_record_value(s, v) ? pointed_stride(e, n.first, &element, nullptr, true, depth) : 0;
                if (stride != 0) return (canonical_type(s, element).kind == TypeKind::Array ? row_at(e, v, stride, out) : object_at(e, v, element, stride, out)) || fail(e, Why::Constant);
                // What a pointer into an array points to.
                u64 length = 0;
                Value* slots = !is_record_value(s, v) ? block_slots(e, v.object, &length) : nullptr;
                if (slots == nullptr) return fail(e, Why::Constant);
                if (v.bits >= length) return fail(e, Why::Call);
                if (slots[v.bits].width == kWidthUnknown || !place_in_use(e, node, &slots[v.bits], depth)) return fail(e, Why::Constant);
                *out = slots[v.bits];
                return true;
            }
            if (v.object != 0) return fail(e, Why::Constant);
            promote_bit_field(e, n.first, &v);
            {
                // (By an operator function of the program's, "~A" by "constexpr E operator~(E)".)
                u32 own_fn = 0;
                u32 own_inst = 0;
                bool reversed = false;
                if (enum_operator(e, node, static_cast<Tok>(n.op), v, nullptr, &own_fn, &own_inst, &reversed)) return unary_operator(e, own_fn, own_inst, v, out, depth);
            }
            // (A lambda's closure: "+[] {...}" is a pointer to its function, which is not a number
            // here, and "!" of it is of that pointer.)
            if (is_closure_value(s, v)) return fail(e, Why::Constant);
            if (is_floating(s, v)) {
                // (+x, -x and !x of a floating x.)
                switch (static_cast<Tok>(n.op)) {
                    case Tok::Plus: *out = v; return true;
                    case Tok::Minus: *out = floating_value(s, -as_double(v), v.type); return true;
                    case Tok::Exclaim: *out = bool_value(s, as_double(v) == 0); return true;
                    default: return fail(e, Why::Constant);
                }
            }
            switch (static_cast<Tok>(n.op)) {
                case Tok::Plus:
                    *out = make_value(v.bits, v.width, v.is_unsigned);
                    keep_long(s, v, v, out);
                    return true;
                case Tok::Minus:
                    *out = make_value(0 - v.bits, v.width, v.is_unsigned);
                    keep_long(s, v, v, out);
                    return true;
                case Tok::Tilde:
                    *out = make_value(~v.bits, v.width, v.is_unsigned);
                    keep_long(s, v, v, out);
                    return true;
                case Tok::Exclaim: *out = bool_value(s, !is_true(s, v)); return true;
                default: return fail(e, Why::Constant);
            }
        }
        case NodeKind::New: return eval_new(e, node, out, depth);
        case NodeKind::Delete: return eval_delete(e, node, out, depth);
        case NodeKind::Binary: {
            Tok op = static_cast<Tok>(n.op);
            if (names_pointed_member(n)) return eval_member(e, node, out, depth);
            u32 right = s->p->nodes.data[n.first].next;
            if (e->cells == nullptr && op != Tok::AmpAmp && op != Tok::PipePipe && right != 0) {
                // Outside any call, of objects calls or constructors make ("A::value() ==
                // B::value()" of classes, by their operator==): cells for them, gone after.
                bool makes = makes_object(s, n.first, e->env) || makes_object(s, right, e->env);
                if (makes) {
                    Eval probe = *e;
                    if (eval_binary_plain(&probe, node, n, out, depth)) {
                        *e = probe;
                        return true;
                    }
                    if (probe.why == Why::Substitution) return fail(e, Why::Substitution);
                    Temp temp = temp_begin(&s->scratch);
                    Cells own = {};
                    cells_make(&own, &s->scratch, eval_cells(s));
                    e->cells = &own;
                    bool ok = eval_binary_plain(e, node, n, out, depth);
                    if (ok && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
                    e->cells = nullptr;
                    temp_end(temp);
                    return ok;
                }
            }
            return eval_binary_plain(e, node, n, out, depth);
        }
        case NodeKind::Conditional: {
            Value c = {};
            if (!eval_condition(e, n.first, &c, depth + 1)) return false;
            u32 yes = s->p->nodes.data[n.first].next;
            u32 no = yes != 0 ? s->p->nodes.data[yes].next : 0;
            // Only the branch taken has to be a constant. A number is converted to the type of
            // the whole ("-1 < (b ? (char16_t)256 : 0ul)": unsigned long, so -1 is no less).
            bool truth = false;
            if (!condition_value(e, c, n.first, &truth, depth)) return false;
            // (The arm not taken has the template's arguments put into it all the same, as the operand "&&" leaves out.)
            const u32 left_out = truth ? no : yes;
            if (left_out != 0 && e->env.inst != 0 && e->frame == nullptr && e->calls == 0 && unevaluated_invalid(s, left_out, e->env)) return fail(e, Why::Substitution);
            if (no == 0 && truth) {
                *out = c;  // (GNU's "a ?: b": a.)
            } else if (!eval(e, no == 0 ? yes : truth ? yes : no, out, depth + 1)) {
                return false;
            }
            if (is_record_value(s, *out) && has_own_life(s, out->type) && object_category(e, node, *out) == kPrvalue) {
                // ("b ? p : P(8)", an object of its own: a copy of p.)
                const u32 taken = no == 0 ? n.first : truth ? yes : no;
                u8 category = object_category(e, taken, *out);
                if (category == kXvalue && no != 0) {
                    bool invalid = false;
                    const Expr operand = unevaluated_expr(s, taken, e->env, &invalid);
                    if (conditional_operand_becomes_const(s, operand, unevaluated_expr(s, left_out, e->env, &invalid)) && !invalid) category |= kNamedConst;
                }
                return copy_constructed(e, out->type, *out, category, out, depth) || fail(e, Why::Call);
            }
            if (out->object == 0 && (out->type == 0 || canonical_type(s, out->type).kind != TypeKind::Record)) {
                bool invalid = false;
                QualType type = unevaluated_type(s, node, e->env, &invalid);
                if (!invalid && type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Builtin) {
                    bool ok = false;
                    Value converted = convert_to(s, *out, type, &ok);
                    if (ok) *out = converted;
                }
            }
            return true;
        }
        case NodeKind::Comma:
            // (What stands before the last must be valid too: "(static_cast<void>(T::query(P{})),
            // true)" in an enable_if is no constant where that call is no call.)
            // (And a constant itself: "(put(3), 5)" has a call to make before it is 5. One cast
            // to void is only checked, as above: asio's "(static_cast<void>(T::query(P{})),
            // true)" asks whether the call is valid, of a value the evaluator may not follow.)
            for (u32 c = n.first; c != 0 && c != n.last; c = s->p->nodes.data[c].next) {
                if (unevaluated_invalid(s, c, e->env)) return fail(e, Why::Substitution);
                const Node& cn = s->p->nodes.data[c];
                Eval naming = *e;
                if (names_without_reading(&naming, c, 0)) continue;
                if ((cn.kind == NodeKind::NamedCast || cn.kind == NodeKind::CStyleCast) && cn.first != 0 && s->p->nodes.data[cn.first].kind == NodeKind::Type) {
                    const Node tn = s->p->nodes.data[cn.first];
                    QualType to = read_type_id(s, tn.tok, tn.extra, e->env);
                    const Type tc = to != 0 && !is_unresolved(s, to) ? canonical_type(s, to) : Type{};
                    // (In a function's body it is evaluated for what it writes.)
                    if (tc.kind == TypeKind::Builtin && tc.builtin == Builtin::Void && (e->frame == nullptr || !may_write(s->p, cn.last, 0))) {
                        // (One that certainly has no value is none here either: "((void)std::bit_cast<U>(x), 0)" of a union.)
                        Eval probe = *e;
                        probe.why = Why::None;
                        probe.never = 0;
                        Value unused = {};
                        if (e->frame == nullptr && !eval(&probe, cn.last, &unused, depth + 1)) {
                            if (probe.never != 0) return not_constant(e, probe.never);
                            s->unsure = true;
                        }
                        continue;
                    }
                }
                Value ignored = {};
                if (!eval(e, c, &ignored, depth + 1)) return false;
            }
            return eval(e, n.last, out, depth + 1);
        case NodeKind::Name:
            // (A field of the object a constructor makes.)
            if (n.ref != 0 && is_record_value(s, e->this_value) && field_of_this(s, n.ref, e->this_value)) return eval_field(e, node, n.ref, canonical_type(s, e->this_value.type).d, out, depth);
            if (n.ref != 0 && (s->p->decls.data[n.ref].kind == DeclKind::Function || s->p->decls.data[n.ref].kind == DeclKind::FunctionTemplate) && function_value(e, node, out)) return true;
            if (e->cells != nullptr && e->cells->out_of_union && !name_in_use(e, node, n.ref, depth)) return fail(e, Why::Constant);
            return eval_name(e, n, out, depth);
        case NodeKind::This:
            if (!is_record_value(s, e->this_value)) return fail(e, Why::Constant);
            if (opaque_variable_block(s, e->this_value.object)) {
                // (Of a variable whose contents are not known: its address, variable_address.)
                *out = e->this_value;
                out->type = type_pointer(s, e->this_value.type);
                return true;
            }
            *out = e->this_value;
            // (A pointer to an object made here. A constant's object has no address among the cells: "this" is the object itself.)
            if (!(out->object & kValuePersist)) out->type = type_pointer(s, e->this_value.type);
            return true;
        case NodeKind::Lambda:
            // A closure: its type says which lambda it is, and what it captures by name is kept.
            return lambda_value(e, node, out);
        case NodeKind::Sizeof:
        case NodeKind::Alignof: {
            u32 child = n.first;
            if (child == 0) return fail(e, Why::Constant);
            const Node c = s->p->nodes.data[child];
            const Node named = c.kind == NodeKind::Paren && c.first != 0 ? s->p->nodes.data[c.first] : c;
            QualType type = 0;
            // ("sizeof(xs)" of a parameter pack read an element at a time: that element's type.)
            if (named.kind == NodeKind::Name && named.ref != 0 && s->p->decls.data[named.ref].kind == DeclKind::Param && (s->p->decls.data[named.ref].flags & kDeclPack)) {
                for (u32 i = s->pack_subs.count; i-- > 0 && type == 0;) {
                    const PackSub& sub = s->pack_subs.data[i];
                    if (sub.param == named.ref && sub.arg.kind == ArgKind::Type) type = sub.arg.type;
                }
            }
            if (type == 0) type = c.kind == NodeKind::Type ? read_type_id(s, c.tok, c.extra, e->env) : expression_type(e, child, depth + 1);
            if (type == 0 && named.kind == NodeKind::Name && named.extra < named.tok && kw_at(s, named.extra) == Kw::decltype_) {
                // A type the parser read as a qualified name, from its first token to its last:
                // "sizeof(decltype(Segments)::SizeType)".
                u32 end = named.tok + 1;
                if (end < s->p->toks.count && tok_is(s, end, Tok::Less)) end = skip_template_args(s, end);
                if (end != 0) type = read_type_id(s, named.extra, end, e->env);
            }
            if ((type == 0 || (is_unresolved(s, type) && unresolved_why(s, type) == Why::Auto)) && c.kind != NodeKind::Type) {
                // Any other expression: typed as one of a function's body is. ("auto(x)" too: its type is its operand's.)
                bool invalid = false;
                type = unevaluated_type(s, child, e->env, &invalid);
                if (invalid) return fail(e, Why::Substitution);
            }
            if (type == 0 && named.kind == NodeKind::Construct && named.first != 0 && kw_at(s, s->p->nodes.data[named.first].tok) == Kw::auto_) {
                // "sizeof(auto(x))" in a function's own declaration, where the typer does not begin: the size of x's value
                // [expr.type.conv]/2, a number's as it is.
                u32 operand = s->p->nodes.data[named.first].next;
                if (operand != 0 && s->p->nodes.data[operand].kind == NodeKind::InitList && s->p->nodes.data[operand].first == s->p->nodes.data[operand].last) operand = s->p->nodes.data[operand].first;
                Value of = {};
                if (operand == 0 || s->p->nodes.data[operand].next != 0 || !eval(e, operand, &of, depth + 1) || is_record_value(s, of) || of.width == 0 || of.width > 64 || (of.width & 7) != 0) {
                    return fail(e, Why::Constant);
                }
                *out = make_value(of.width / 8, 64, true);
                return true;
            }
            if (type == 0) return fail(e, Why::Constant);
            if (is_unresolved(s, type)) return fail(e, unresolved_why(s, type));
            // sizeof of a reference is the size of what it refers to.
            const Type canon = canonical_type(s, type);
            if (canon.kind == TypeKind::LValueRef || canon.kind == TypeKind::RValueRef) type = canon.a;
            u64 size = 0;
            u32 align = 0;
            Why why = Why::None;
            if (!s->p->lang_c && !(c.kind != NodeKind::Type && variable_with_bound_elsewhere(s->p, child)) && type_has_no_size(s, type, n.kind == NodeKind::Alignof)) return fail(e, Why::Substitution);
            if (s->p->lang_c && unit_sized(s, type)) {
                // GNU C: void and a function are one byte, as pointer arithmetic on them takes them.
                size = 1;
                align = 1;
            } else if (!sema_size_align(s, type, &size, &align, &why)) {
                return fail(e, why == Why::None ? Why::Constant : why);
            }
            // ("__alignof(T)" is the alignment preferred, which for a pointer to a data member, 4 by "alignof", is a pointer's.)
            if (n.kind == NodeKind::Alignof && align < 8) {
                const Str spelled = ident_text(s, s->p->toks.data[n.tok].ident);
                if (str_eq(spelled, str_lit("__alignof")) || str_eq(spelled, str_lit("__alignof__"))) {
                    Type of = canonical_type(s, type);
                    if (of.kind == TypeKind::LValueRef || of.kind == TypeKind::RValueRef) of = canonical_type(s, of.a);
                    while (of.kind == TypeKind::Array) of = canonical_type(s, of.a);
                    if (of.kind == TypeKind::MemberPointer && canonical_type(s, of.a).kind != TypeKind::Function) align = 8;
                }
            }
            // (GNU's "__alignof__(x)" of a variable or a function: as it is declared.)
            if (n.kind == NodeKind::Alignof && c.kind != NodeKind::Type) align = declared_align_of(e, child, align);
            // (An alignment attribute on a typedef: "typedef int T __attribute__((aligned(16)));".)
            if (n.kind == NodeKind::Alignof && c.kind == NodeKind::Type) {
                u32 by_type = sema_required_align(s, type);
                if (by_type != ~0u) align = max_of(align, by_type);
                // ("__unaligned int": 1, but not of a pointer to one.)
                bool unaligned = false;
                bool plain = true;
                for (u32 tok = c.tok; tok < c.extra && plain; ++tok) {
                    unaligned = unaligned || kw_at(s, tok) == Kw::unaligned;
                    plain = !tok_is(s, tok, Tok::Star) && !tok_is(s, tok, Tok::Amp) && !tok_is(s, tok, Tok::AmpAmp) && !tok_is(s, tok, Tok::LParen) && !tok_is(s, tok, Tok::Less);
                }
                if (unaligned && plain) align = 1;
            }
            // (clang's "__builtin_omp_required_simd_align(T)": a vector register's, whatever T is.)
            if (n.kind == NodeKind::Alignof && str_eq(ident_text(s, s->p->toks.data[n.tok].ident), str_lit("__builtin_omp_required_simd_align"))) align = 16;
            *out = make_value(n.kind == NodeKind::Sizeof ? size : align, 64, true);
            return true;
        }
        case NodeKind::SizeofPack: {
            // sizeof...(Ts): the parameter is the token inside the parentheses.
            u32 name_tok = n.tok + 3;
            u32 decl = name_tok < s->p->toks.count && tok_is(s, n.tok + 1, Tok::Ellipsis) ? s->p->tok_ref.data[name_tok] : 0;
            // (Of a lambda's capture pack: as long as the pack it is made from.)
            if (decl != 0) decl = made_pack_source(s, decl);
            if (decl != 0 && s->p->decls.data[decl].kind == DeclKind::Param && (s->p->decls.data[decl].flags & kDeclPack)) {
                // (A lambda's "auto&&... Values", bound for one call: how many it is given.)
                for (u32 i = s->pack_subs.count; i-- > 0;) {
                    if (s->pack_subs.data[i].param != decl) continue;
                    if (s->pack_subs.data[i].arg.kind != ArgKind::Pack) continue;  // (an element, inside its expansion)
                    *out = make_value(pack_count(s->pack_subs.data[i].arg), 64, true);
                    return true;
                }
                // sizeof...(args), a function parameter pack: how many parameters it is here.
                u32 first = 0;
                u32 count = 0;
                u32 types = 0;
                // (Else how many the pack its type names has, as a function's own type is not made yet where its
                // return type is read, "-> A<sizeof...(args)>".)
                if (!param_pack_range(s, decl, e->env.inst, &first, &count, &types) && !param_pack_count(s, decl, e->env.inst, &count)) return fail(e, Why::Dependent);
                *out = make_value(count, 64, true);
                return true;
            }
            TArg arg = {};
            // (A lambda's own, "[]<uint32... I>", is bound for one call as a whole pack.)
            bool bound_whole = decl != 0 && is_template_param(s->p->decls.data[decl].kind) && find_binding(s, e->env.inst, decl, &arg) && arg.kind == ArgKind::Pack;
            if (!bound_whole && (decl == 0 || !is_template_param(s->p->decls.data[decl].kind) || !find_whole_binding(s, e->env.inst, decl, &arg) ||
                                 arg.kind != ArgKind::Pack)) {
                return fail(e, Why::Dependent);
            }
            for (u32 i = 0; i < pack_count(arg); ++i) {
                if (s->targs.data[pack_first(arg) + i].kind == ArgKind::Expansion) return fail(e, Why::Dependent);
            }
            *out = make_value(pack_count(arg), 64, true);
            return true;
        }
        case NodeKind::Fold: return eval_fold(e, n, out, depth);
        case NodeKind::TypeTrait: {
            Why why = Why::None;
            if (!eval_type_trait(s, node, e->env, out, &why)) return fail(e, why == Why::None ? Why::Trait : why);
            return true;
        }
        case NodeKind::Noexcept: {
            // "noexcept(e)": whether e certainly throws nothing, where that is told.
            int throws = noexcept_operand(s, n.first, e->env);
            if (throws < 0) return fail(e, Why::Constant);
            *out = bool_value(s, throws == 0);
            return true;
        }
        case NodeKind::CompoundLiteral: {
            // C's "(T){...}": a T made from the list, as "T{...}" makes one ("((T){.a = 1}).a").
            u32 type_node = n.first;
            if (type_node == 0 || s->p->nodes.data[type_node].kind != NodeKind::Type || n.last == type_node) return fail(e, Why::Constant);
            const Node tn = s->p->nodes.data[type_node];
            QualType type = read_type_id(s, tn.tok, tn.extra, e->env);
            if (type == 0) return fail(e, Why::Constant);
            if (is_unresolved(s, type)) return fail(e, unresolved_why(s, type));
            if (canonical_type(s, type).kind != TypeKind::Record) {
                const Node& list = s->p->nodes.data[n.last];
                if (list.kind != NodeKind::InitList || list.first == 0 || list.first != list.last) return fail(e, Why::Constant);
                Value v = {};
                if (!eval(e, list.first, &v, depth + 1)) return false;
                return move_for_void(e, list.first, type, &v, depth) && cast_number(e, v, type, out);
            }
            if (e->cells != nullptr) return local_object(e, type, node, out, depth);
            Temp temp = temp_begin(&s->scratch);
            Cells own = {};
            cells_make(&own, &s->scratch, eval_cells(s));
            e->cells = &own;
            bool ok = local_object(e, type, node, out, depth);
            if (ok && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
            e->cells = nullptr;
            temp_end(temp);
            return ok;
        }
        case NodeKind::NamedCast:
        case NodeKind::CStyleCast:
        case NodeKind::Construct: {
            u32 type_node = n.first;
            if (type_node == 0 || s->p->nodes.data[type_node].kind != NodeKind::Type) return fail(e, Why::Constant);
            const Node tn = s->p->nodes.data[type_node];
            u32 operand = tn.next;
            QualType type = read_type_id(s, tn.tok, tn.extra, e->env);
            if (n.kind == NodeKind::Construct && (type == 0 || is_unresolved(s, type))) {
                QualType deduced = deduced_construct(e, node);
                if (deduced != 0) type = deduced;
            }
            if (type == 0) return fail(e, Why::Constant);
            if (n.kind == NodeKind::Construct && is_unresolved(s, type) && unresolved_why(s, type) == Why::Auto && operand != 0) {
                // "auto(10)", "auto{10}" [expr.type.conv]/2: a copy of the operand's value, as the operand's type
                // decays, which a number is already.
                u32 only = operand;
                const Node on = s->p->nodes.data[operand];
                if (on.kind == NodeKind::InitList && on.first != 0 && s->p->nodes.data[on.first].next == 0) only = on.first;
                else if (on.kind == NodeKind::InitList || on.kind == NodeKind::Pack || on.next != 0) return fail(e, Why::Constant);
                Value copy = {};
                if (!eval(e, only, &copy, depth + 1)) return false;
                if (is_record_value(s, copy)) return fail(e, Why::Constant);
                *out = copy;
                return true;
            }
            if (is_unresolved(s, type)) return fail(e, unresolved_why(s, type));
            if (n.kind == NodeKind::NamedCast && kw_at(s, n.tok) == Kw::dynamic_cast_ && !casts_up(e, operand, type, depth)) return fail(e, Why::Call);
            TypeKind made = canonical_type(s, type).kind;
            if (n.kind == NodeKind::Construct && e->cells != nullptr && (made == TypeKind::Record || made == TypeKind::Vector)) {
                // An object of a class, made in the call's cells.
                return local_object(e, type, node, out, depth);
            }
            if (n.kind == NodeKind::Construct && made == TypeKind::Record) {
                // (Outside a call, "!std::is_same<V, ESkip>()" in an if constexpr: made in cells of
                // its own, and kept, as a call's result is.)
                Temp temp = temp_begin(&s->scratch);
                Cells own = {};
                cells_make(&own, &s->scratch, eval_cells(s));
                e->cells = &own;
                bool ok = local_object(e, type, node, out, depth);
                if (ok && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
                e->cells = nullptr;
                temp_end(temp);
                return ok;
            }
            Value v = {};
            u64 address = 0;
            if (operand != 0 && made == TypeKind::Builtin && builtin_is_integer(canonical_type(s, type).builtin) && n.kind != NodeKind::Construct &&
                number_address(e, operand, &address, depth + 1)) {
                // A pointer made from a number, to a number: "(PTRINT)static_cast<IFace*>((C*)1)".
                return cast_number(e, make_value(address, 64, true), type, out);
            }
            if (operand == 0) {
                // "T()": zero.
                if (n.kind != NodeKind::Construct) return fail(e, Why::Constant);
                v = int_value(0);
            } else {
                const Node on = s->p->nodes.data[operand];
                if (on.next != 0) return fail(e, Why::Constant);
                Opened o = {};
                if (on.kind == NodeKind::Pack) {
                    // "T(Args...)" of a pack of one element: that element, of none: "T()".
                    if (n.kind != NodeKind::Construct || !open_packs(e, on.first, on.tok, &o) || o.count > 1) return fail(e, Why::Constant);
                    bool ok = o.count == 0 || pack_step_begin(e, o, 0);
                    if (!ok) return fail(e, Why::Constant);
                    ok = o.count == 0 || eval(e, on.first, &v, depth + 1);
                    if (o.count != 0) pack_step_end(e, o);
                    if (!ok) return false;
                    if (o.count == 0) v = int_value(0);
                } else if (on.kind == NodeKind::InitList && on.first == 0) {
                    v = int_value(0);
                } else if (!eval(e, operand, &v, depth + 1)) {
                    return false;
                }
            }
            if (is_record_value(s, v)) {
                // An object, "static_cast<P&&>(p)": itself, as a reference to its class or as its
                // class names it. (Of another class: made from it, where objects can be made.)
                const Type tc = canonical_type(s, type);
                QualType target = canonical(s, tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef ? tc.a : type) & ~kQualMask;
                if (target == (canonical(s, v.type) & ~kQualMask)) {
                    if (tc.kind == TypeKind::Record && e->cells != nullptr && copies_by_constructor(s, target)) return object_from(e, operand, v, out, depth) || fail(e, Why::Call);
                    *out = v;
                    return true;
                }
                const TypeKind target_kind = canonical_type(s, target).kind;
                // ("bool(v)" and "int{v}" as "static_cast<bool>(v)".)
                if (target_kind == TypeKind::Builtin || target_kind == TypeKind::Enum) return cast_by_conversion(e, v, operand, target, true, out, depth);
                if (e->cells == nullptr || canonical_type(s, target).kind != TypeKind::Record || n.kind == NodeKind::CStyleCast ||
                    kw_at(s, n.tok) != Kw::static_cast_) {
                    return fail(e, Why::Constant);
                }
                const Type to = canonical_type(s, target);
                const Type from = canonical_type(s, v.type);
                bool derived = false;
                Why base_why = Why::None;
                if (from.kind != TypeKind::Record || !is_base_of(s, Entity{to.a, to.d}, Entity{from.a, from.d}, &derived, &base_why, 0)) return fail(e, Why::Constant);
                u32 at = 0;
                if (derived && (!base_slot_of(s, v.type, target, &at, 0) || parts_of_class(s, v.type, tag_key(s, to.a), 0) != 1)) return fail(e, Why::Constant);
                if (derived && tc.kind != TypeKind::Record) {
                    // A reference to a base of its class.
                    *out = as_named(s, type, v);
                    return true;
                }
                Expr typed = value_expr(s, v);
                return construct(e, target, &v, &typed, 1, out, depth + 1);
            }
            if (made == TypeKind::Record && v.object == 0 && (n.kind == NodeKind::CStyleCast || kw_at(s, n.tok) == Kw::static_cast_)) {
                // A number cast to a class, "static_cast<_Signed128>(-1)": the object its
                // constructor makes from the number (outside a call, in cells of its own, kept
                // as a call's result is).
                Expr typed = value_expr(s, v);
                QualType target = canonical(s, type) & ~kQualMask;
                if (e->cells != nullptr) return construct(e, target, &v, &typed, 1, out, depth + 1);
                Temp temp = temp_begin(&s->scratch);
                Cells own = {};
                cells_make(&own, &s->scratch, eval_cells(s));
                e->cells = &own;
                bool ok = construct(e, target, &v, &typed, 1, out, depth + 1);
                if (ok && !keep_result(e, out, ~0u)) ok = fail(e, Why::Call);
                e->cells = nullptr;
                temp_end(temp);
                return ok;
            }
            return move_for_void(e, operand, type, &v, depth) && cast_number(e, v, type, out);
        }
        case NodeKind::InitList: {
            if (n.first != 0 && n.first == n.last) return eval(e, n.first, out, depth + 1);
            return fail(e, Why::Constant);
        }
        case NodeKind::Call:
            e->call_node = node;
            return eval_call(e, n, out, depth);
        case NodeKind::Builtin: {
            if (kw_at(s, n.tok) == Kw::builtin_types_compatible_p) return types_compatible_value(e, n.first, out);
            // ("__builtin_available(macos 10.12, *)": Windows is none of the platforms that have versions, so its "*" says yes.)
            if (kw_at(s, n.tok) == Kw::builtin_available) {
                *out = make_value(1, 1, true);
                return true;
            }
            if (kw_at(s, n.tok) == Kw::builtin_choose_expr || kw_at(s, n.tok) == Kw::generic_) return eval_chosen(e, node, out, depth);
            if (kw_at(s, n.tok) == Kw::builtin_bit_cast) return eval_bit_cast(e, n, out, depth);
            // "offsetof(T, m)": how far into a T its member m is, in bytes.
            if (kw_at(s, n.tok) != Kw::builtin_offsetof || n.first == 0) return fail(e, Why::Constant);
            const Node& tn = s->p->nodes.data[n.first];
            u32 next_index = tn.next;  // (the expressions in "[...]", in order)
            QualType cls = read_type_id(s, tn.tok, tn.extra, e->env);
            if (cls != 0 && is_unresolved(s, cls)) return fail(e, unresolved_why(s, cls));
            const Type cc = cls != 0 ? canonical_type(s, cls) : Type{};
            if (cc.kind != TypeKind::Record || !tok_is(s, tn.extra, Tok::Comma)) return fail(e, Why::Constant);
            // The member, or a member of a member, "offsetof(FSimpleElementVertex, Position.High)":
            // the offsets of each in the one before added up.
            u64 total = 0;
            QualType within = cls;
            for (u32 tok = tn.extra + 1, steps = 0;; tok += 2, ++steps) {
                const PpToken& name = tok_at(s, tok);
                const Type wc = within != 0 && !is_unresolved(s, within) ? canonical_type(s, within) : Type{};
                u32 member = 0;
                u32 member_inst = 0;
                Why why = Why::None;
                if (steps == 8 || wc.kind != TypeKind::Record || name.kind != Tok::Identifier ||
                    lookup_in_class(s, wc.a, wc.d, name.ident, &member, &member_inst, &why, 0) != Found::Yes || s->p->decls.data[member].kind != DeclKind::Field) {
                    return fail(e, Why::Constant);
                }
                const RecordLayout* layout = sema_type_layout(s, within, &why);
                u64 offset = 0;
                if (layout == nullptr || !field_place(s, layout, member, &offset, 0)) return fail(e, why == Why::None ? Why::Constant : why);
                total += offset;
                within = decl_type(s, member, member_inst);
                // (An element of an array member, "offsetof(S, Data[2])", "offsetof(S, A[I][1])".)
                while (tok_is(s, tok + 1, Tok::LSquare)) {
                    const Type ac = within != 0 && !is_unresolved(s, within) ? canonical_type(s, within) : Type{};
                    u64 element = 0;
                    u32 align = 0;
                    Value index = {};
                    if (next_index == 0 || ac.kind != TypeKind::Array || !sema_size_align(s, ac.a, &element, &align, &why)) return fail(e, Why::Constant);
                    if (!eval(e, next_index, &index, depth + 1) || index.object != 0 || is_floating(s, index)) return false;
                    next_index = s->p->nodes.data[next_index].next;
                    total += (index.is_unsigned || index.width == 64 ? index.bits : static_cast<u64>(value_signed(index))) * element;
                    within = ac.a;
                    // (Past the brackets: to the "]" that closes them.)
                    u32 nesting = 0;
                    u32 close = tok + 1;
                    for (u32 k = 0; k < 4096; ++k, ++close) {
                        if (tok_is(s, close, Tok::LSquare)) ++nesting;
                        if (tok_is(s, close, Tok::RSquare) && --nesting == 0) break;
                    }
                    if (!tok_is(s, close, Tok::RSquare)) return fail(e, Why::Constant);
                    tok = close;
                }
                if (tok_is(s, tok + 1, Tok::RParen)) break;
                if (!tok_is(s, tok + 1, Tok::Period)) return fail(e, Why::Constant);
            }
            *out = make_value(total, 64, true);
            return true;
        }
        case NodeKind::Requires: {
            // Every requirement must hold. One that is not judged leaves the whole undecided,
            // unless another is known not to hold.
            bool undecided = false;
            Why undecided_why = Why::Constraint;
            const bool in_expansion = s->const_pack_at != 0 || (s->emit_typer != nullptr && s->emit_typer->pack_at != 0);
            if (e->frame != nullptr || (s->emit_typer != nullptr && s->emit_typer->lambda_count != 0) || (n.ref != 0 && in_expansion)) {
                // (Or in a lambda being generated, or with a parameter of its own inside an
                // expansion, "requires (Types t)".)
                // In a constexpr function's body, run for a call: as its typer judges it, with
                // the requires-expression's parameters and the function's names in scope.
                int holds = function_requires(s, node, e->env);
                if (holds >= 0) {
                    *out = make_value(holds, 32, false);
                    out->type = type_builtin(s, Builtin::Bool);
                    return true;
                }
            }
            // A parameter whose type fails with the arguments: the expression is false,
            // [expr.prim.req.general]/5 ("requires(R&& r, const range_difference_t<R> i)" of
            // a const view that is no range).
            for (u32 param = n.ref, steps = 0; param != 0 && steps < 32; param = s->p->decls.data[param].next, ++steps) {
                if (s->p->decls.data[param].kind != DeclKind::Param) break;
                QualType type = decl_type(s, param, e->env.inst);
                // (Or is void, of "requires(T a)", which no parameter with a name is.)
                const Type c = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
                const bool is_void = c.kind == TypeKind::Builtin && c.builtin == Builtin::Void && s->p->decls.data[param].name != 0;
                if (is_void || (type != 0 && is_unresolved(s, type) && unresolved_why(s, type) == Why::Substitution)) {
                    *out = make_value(0, 32, false);
                    out->type = type_builtin(s, Builtin::Bool);
                    return true;
                }
                if (param == n.extra) break;
            }
            for (u32 child = n.first; child != 0; child = s->p->nodes.data[child].next) {
                const Node r = s->p->nodes.data[child];
                if (r.kind != NodeKind::Requirement) return fail(e, Why::Constraint);
                int holds = requirement_holds(e, r);
                if (holds == 0) {
                    *out = make_value(0, 32, false);
                    out->type = type_builtin(s, Builtin::Bool);
                    return true;
                }
                if (holds < 0) {
                    undecided = true;
                    undecided_why = e->why == Why::None ? Why::Constraint : e->why;
                }
            }
            if (undecided) return fail(e, undecided_why);
            *out = make_value(1, 32, false);
            out->type = type_builtin(s, Builtin::Bool);
            return true;
        }
        default: return fail(e, Why::Constant);
    }
}

// Works out the value of the enumerator `decl` (of the enumeration `parent`, 0 for none), and those before it: into
// DeclInfo::value, with 64 bits, and kFactUnsignedValue where that is not negative whatever its highest bit.
static bool enumerator_bits(Sema* s, u32 decl, u32 parent, u32 inst, Why* why) {
    const Parser* p = s->p;
    if (!(info_of(s, decl, inst)->state & kInfoValueDone)) {
        if (info_of(s, decl, inst)->state & kInfoValueBusy) {
            *why = Why::Cycle;
            return false;
        }
        // The enumerators of the enum, in order, up to this one.
        u64 previous = 0;
        bool have_previous = false;
        bool previous_unsigned = false;
        for (u32 one = parent != 0 ? p->decls.data[parent].first_child : decl; one != 0; one = p->decls.data[one].next) {
            if (p->decls.data[one].kind != DeclKind::Enumerator) continue;
            DeclInfo* oi = info_of(s, one, inst);
            if (!(oi->state & kInfoValueDone)) {
                if (oi->state & kInfoValueFailed) {
                    *why = oi->why;
                    return false;
                }
                oi->state |= kInfoValueBusy;
                u32 init = p->decls.data[one].init;
                bool ok = true;
                u64 bits = 0;
                bool is_unsigned = false;
                Why reason = Why::None;
                if (init != 0) {
                    Eval e = {s, Env{inst, one}, Why::None, nullptr, 0};
                    Value v = {};
                    ok = instance_begin(s, one);
                    if (ok) {
                        const u32 call_subs = bind_call_subs(s, inst);
                        ok = eval_operand(&e, init, Tok::None, &v, 1) && !is_record_value(s, v);
                        s->pack_subs.truncate(s->pack_subs.count - call_subs);
                        instance_end(s);
                    }
                    reason = e.why;
                    if (ok) bits = v.is_unsigned || v.width == 64 ? v.bits : static_cast<u64>(value_signed(v));
                    is_unsigned = ok && v.is_unsigned;
                } else if (have_previous) {
                    bits = previous + 1;
                    is_unsigned = previous_unsigned || previous == ~u64{0} >> 1;
                }
                oi = info_of(s, one, inst);
                oi->state = static_cast<u16>(oi->state & ~kInfoValueBusy);
                if (!ok) {
                    oi->state |= kInfoValueFailed;
                    oi->why = reason == Why::None ? Why::Constant : reason;
                    *why = oi->why;
                    return false;
                }
                oi->value = bits;
                if (is_unsigned) oi->facts |= kFactUnsignedValue;
                oi->state |= kInfoValueDone;
            }
            previous = oi->value;
            previous_unsigned = (oi->facts & kFactUnsignedValue) != 0;
            have_previous = true;
            if (one == decl) break;
        }
        if (!(info_of(s, decl, inst)->state & kInfoValueDone)) {
            *why = Why::Constant;
            return false;
        }
    }
    return true;
}

// Whether one of the values written in the enumeration `decl` may be negative or one an int does not hold, by what is written there: a long number, one
// said to be unsigned or long, a character, "-", "~", "<<", or a name, which can stand for any value ("enum { value = N }"). (Most enumerations
// have none, and their values are then not worked out only for their type.)
static bool enum_may_be_wide(Sema* s, u32 decl) {
    const Parser* p = s->p;
    u32* known = s->class_words.find_or_add(decl, 0);
    if (*known & kClassWordsWideAsked) return (*known & kClassWordsWide) != 0;
    bool wide = false;
    u32 depth = 0;
    for (u32 t = p->decls.data[decl].tok; t < p->toks.count && !wide; ++t) {
        const PpToken& at = tok_at(s, t);
        if (at.kind == Tok::Semi) break;
        if (at.kind == Tok::LBrace) ++depth;
        if (at.kind == Tok::RBrace && (depth == 0 || --depth == 0)) break;
        if (at.kind == Tok::Tilde || at.kind == Tok::LessLess || at.kind == Tok::Minus || at.kind == Tok::CharConstant) wide = true;
        // (An enumerator's own name comes after "{" or ",": of the names there in a value, "A<T, U>::value", one comes before.)
        if (at.kind == Tok::Identifier && depth != 0 && !tok_is(s, t - 1, Tok::LBrace) && !tok_is(s, t - 1, Tok::Comma)) wide = true;
        if (at.kind != Tok::Number) continue;
        Temp temp = temp_begin(&s->scratch);
        const Str text = pp_spelling(p->pp, &s->scratch, at);
        const char last = text.len != 0 ? text.data[text.len - 1] : '0';
        wide = text.len > 8 || last == 'u' || last == 'U' || last == 'l' || last == 'L';
        temp_end(temp);
    }
    *known |= kClassWordsWideAsked | (wide ? kClassWordsWide : 0);
    return wide;
}

}  // namespace

// The type of the enumeration `decl` in the instance `inst` of a template, which has none written. For Microsoft's every such
// enumeration is int; clang gives that to the ones outside templates, and to these the type their values need: unsigned where none is
// negative, more than 32 bits where a value has them, and fewer under "__attribute__((packed))", which it reads here alone. (What it is as
// a number is int all the same where an int holds the values: enum_number_type.)
QualType instance_enum_type(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    const bool packed = says_packed(s, decl);
    if (!packed && !enum_may_be_wide(s, decl)) {
        info_of(s, decl, inst)->facts |= kFactSignedNumbers;
        return type_builtin(s, Builtin::UInt);
    }
    u32 negative = 0;  // the bits the values need, those below zero with their sign
    u32 positive = 1;
    for (u32 one = p->decls.data[decl].first_child; one != 0; one = p->decls.data[one].next) {
        if (p->decls.data[one].kind != DeclKind::Enumerator) continue;
        Why why = Why::None;
        if (!enumerator_bits(s, one, decl, inst, &why)) return packed ? type_unresolved(s, why, p->decls.data[one].tok) : type_builtin(s, Builtin::Int);
        const DeclInfo* info = info_of(s, one, inst);
        const bool below = !(info->facts & kFactUnsignedValue) && static_cast<i64>(info->value) < 0;
        const u32 bits = 64 - static_cast<u32>(std::countl_zero(below ? ~info->value : info->value)) + (below ? 1 : 0);
        if (below) negative = max_of(negative, bits);
        else positive = max_of(positive, bits);
    }
    if (negative != 0) {
        const u32 needed = max_of(negative, positive + 1);
        if (needed > 32) return type_builtin(s, Builtin::LongLong);
        return type_builtin(s, !packed || needed > 16 ? Builtin::Int : needed <= 8 ? Builtin::SChar : Builtin::Short);
    }
    if (packed && positive <= 16) return type_builtin(s, positive <= 8 ? Builtin::UChar : Builtin::UShort);
    if (positive != 32 && positive != 64) info_of(s, decl, inst)->facts |= kFactSignedNumbers;
    return type_builtin(s, positive <= 32 ? Builtin::UInt : Builtin::ULongLong);
}

// The type that a number of the enumeration `decl` is of before it is promoted: its own, but for one of an unsigned type that got it by its
// values and whose values the signed one holds.
QualType enum_number_type(Sema* s, u32 decl, u32 inst) {
    const QualType own = decl_type(s, decl, inst);
    if (inst == 0 || own == 0 || is_unresolved(s, own) || !(info_of(s, decl, inst)->facts & kFactSignedNumbers)) return own;
    return type_builtin(s, builtin_size(canonical_type(s, own).builtin) == 8 ? Builtin::LongLong : Builtin::Int);
}

namespace {

bool enumerator_value(Sema* s, u32 decl, u32 inst, Value* out, Why* why) {
    const Parser* p = s->p;
    decl = enumerator_for_instance(s, decl, inst);  // (named in a member of the template: the general one was found)
    u32 parent = p->decls.data[decl].parent;
    bool in_enum = parent != 0 && p->decls.data[parent].kind == DeclKind::Enum;
    if (in_enum && inst != 0 && (info_of(s, parent, inst)->state & kInfoTypeBusy)) {
        // (Named among the values that tell the enumeration's type: a number of the type its own value has, [dcl.enum]/5.)
        if (!enumerator_bits(s, decl, parent, inst, why)) return false;
        const DeclInfo* info = info_of(s, decl, inst);
        const u64 bits = info->value;
        const bool is_unsigned = (info->facts & kFactUnsignedValue) != 0;
        const i64 number = static_cast<i64>(bits);
        const bool fits = is_unsigned ? bits <= 0x7fffffffu : number >= -0x80000000ll && number <= 0x7fffffffll;
        *out = make_value(bits, fits || bits <= 0xffffffffu ? 32 : 64, !fits && (is_unsigned || bits <= 0xffffffffu));
        return true;
    }
    QualType under = in_enum ? enum_number_type(s, parent, inst) : type_builtin(s, Builtin::Int);
    if (under == 0 || is_unresolved(s, under)) {
        *why = under != 0 ? unresolved_why(s, under) : Why::Syntax;
        return false;
    }
    if (!enumerator_bits(s, decl, in_enum ? parent : 0, inst, why)) return false;
    bool ok = false;
    Value v = make_value(info_of(s, decl, inst)->value, 64, false);
    *out = convert_to(s, v, under, &ok);
    if (in_enum) out->type = type_enum(s, tag_key(s, parent), inst);
    if (!ok) *why = Why::Constant;
    return ok;
}

// Whether `decl` is a local of a lambda whose parameters are bound for this reading, a generic
// lambda's for one call's types ("constexpr bool bUsePointers = !std::is_trivially_copyable_v<T>;"
// in PCG's "[&]<typename T>(T) {...}"): its value is that call's, read with them, and not kept.
bool local_of_bound_lambda(Sema* s, u32 decl) {
    const Parser* p = s->p;
    if (!(p->decls.data[decl].flags & kDeclLocal)) return false;
    // (Or of the generic lambda being generated, its parameters bound in the typer: read as that call's too.)
    if (const Typer* held = s->emit_typer; held != nullptr) {
        for (u32 i = 0; i < held->auto_count; ++i) {
            u32 owner = p->decls.data[held->auto_params[i]].parent;
            for (u32 x = p->decls.data[decl].parent, steps = 0; owner != 0 && x != 0 && steps < 64; x = p->decls.data[x].parent, ++steps) {
                if (x == owner) return true;
            }
        }
    }
    for (u32 i = 0; i < s->pack_subs.count; ++i) {
        // (A lambda's parameters are declared in a function's body; those of a template's pack
        // being expanded are not, and are read as the packs are set aside below.)
        u32 param = s->pack_subs.data[i].param;
        if (!(p->decls.data[param].flags & kDeclLocal)) continue;
        // (Only a lambda declares template parameters in a function's body, local classes have
        // no member templates. Those of "[]<uint32 Size, uint32 HashSize = Size>()" belong to
        // the variable the lambda initializes, not to an enclosing declaration of its locals, so
        // a local written after them is the lambda's, "constexpr size_t RequiredSize =
        // F(Size, HashSize);", read again for each operator()<...> called.)
        DeclKind kind = p->decls.data[param].kind;
        bool template_param = kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam ||
                              kind == DeclKind::TemplateTemplateParam;
        if (template_param && p->decls.data[decl].tok > p->decls.data[param].tok) return true;
        u32 owner = p->decls.data[param].parent;
        if (owner == 0) continue;
        for (u32 x = p->decls.data[decl].parent, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].parent, ++steps) {
            if (x == owner) return true;
        }
    }
    return false;
}

static bool variable_value_in(Sema* s, u32 decl, u32 inst, Value* out, Why* why);

bool variable_value(Sema* s, u32 decl, u32 inst, Value* out, Why* why) {
    if (inst == 0) return variable_value_in(s, decl, inst, out, why);
    if (!instance_begin(s, decl)) {
        *why = Why::Cycle;
        return false;
    }
    const bool known = variable_value_in(s, decl, inst, out, why);
    instance_end(s);
    return known;
}

static bool variable_value_in(Sema* s, u32 decl, u32 inst, Value* out, Why* why) {
    const Parser* p = s->p;
    const u32 cuts = s->depth_cuts;
    bool per_call = local_of_bound_lambda(s, decl);
    if (per_call && (info_of(s, decl, inst)->state & kInfoValueBusy)) {
        *why = Why::Cycle;
        return false;
    }
    if (!per_call) {
        DeclInfo* info = info_of(s, decl, inst);
        if ((info->state & kInfoValueDone) && info->reserved == kInfoValueObject) {
            // An object, or a pointer into one, in Sema::const_cells.
            *out = make_value(info->value & 0xFFFFFFFFull, 64, true);
            out->object = static_cast<u32>(info->value >> 32);
            out->type = info->value_type;
            return true;
        }
        if (info->state & kInfoValueDone) {
            *out = make_value(info->value, 64, false);
            bool ok = false;
            Value as_address = *out;
            as_address.type = info->value_type;
            as_address.is_unsigned = true;
            if (is_floating_type(s, info->value_type)) {
                // (A floating value is kept as the bits of its double: those again, not an
                // integer of those bits converted, "constexpr double N = -1.5;" read twice.)
                out->type = info->value_type;
            } else if (data_member_value(s, as_address)) {
                *out = as_address;  // (an offset, 0 too, or null: see data_member_value)
            } else if (function_address_value(s, as_address) || member_function_value(s, as_address)) {
                *out = as_address;  // (a function's address: see function_address_value)
            } else if (info->value_type != 0) {
                Value typed = convert_to(s, *out, info->value_type, &ok);
                if (ok) *out = typed;
            }
            return true;
        }
        if (info->state & kInfoValueFailed) {
            *why = info->why;
            return false;
        }
        if (info->state & kInfoValueBusy) {
            *why = Why::Cycle;
            return false;
        }
    }
    const Decl d = p->decls.data[decl];
    if (inst != 0 && d.kind == DeclKind::Var && d.scope != 0 && p->scopes.data[d.scope].kind == ScopeKind::Class && d.parent == p->scopes.data[d.scope].owner) {
        // (One the program defines for this instance alone, "template <> const int S<char *>::k = 7;": that value, not
        // the template's. For a member of a partial specialization it is filed with the template's own.)
        const Decl& owner = p->decls.data[d.parent];
        u32 scopes[2] = {d.scope, 0};
        if ((owner.flags & kDeclSpecialization) && owner.target != 0 && !is_explicit_specialization(s, d.parent)) {
            const u32 primary = p->decls.data[owner.target].target;
            scopes[1] = primary != 0 ? p->decls.data[primary].own_scope : 0;
        }
        outside_definitions(s);
        for (u32 i = 0; i < 2; ++i) {
            const u32* head = scopes[i] != 0 ? s->outside_defs.find((u64{scopes[i]} << 32) | d.name) : nullptr;
            for (u32 at = head != nullptr ? *head : 0; at != 0; at = s->outside_list.data[at - 1].inst) {
                const u32 x = s->outside_list.data[at - 1].decl;
                const Decl& o = p->decls.data[x];
                if (x != decl && o.kind == DeclKind::Var && o.init != 0 && specialized_member_inst(s, x) == inst) return variable_value(s, x, inst, out, why);
            }
        }
    }
    if (d.init == 0 && d.kind == DeclKind::Var) {
        // A static data member declared in its class and defined with its value outside,
        // "static const SIZE_T N;" then "const SIZE_T C::N = 12;": the definition's value.
        // (A member defined outside its class is not among the class's names.)
        const Scope& scope = p->scopes.data[d.scope];
        if (d.scope != 0 && scope.kind == ScopeKind::Class && d.parent == scope.owner && !(d.flags & kDeclTemplated)) {
            outside_definitions(s);
            const u32* head = s->outside_defs.find((u64{d.scope} << 32) | d.name);
            for (u32 at = head != nullptr ? *head : 0; at != 0; at = s->outside_list.data[at - 1].inst) {
                u32 x = s->outside_list.data[at - 1].decl;
                const Decl& o = p->decls.data[x];
                if (o.kind == DeclKind::Var && o.init != 0 && !(o.flags & kDeclTemplated) && specialized_member_inst(s, x) == 0) return variable_value(s, x, inst, out, why);
            }
        }
    }
    Why reason = Why::None;
    bool ok = false;
    Value result = {};
    QualType result_type = 0;
    // (A constexpr object of a class with no initializer, "static constexpr tracked_t tracked;":
    // made by its default constructor, which must be constexpr.)
    bool made_by_default = false;
    if (d.init == 0 && d.kind == DeclKind::Var) {
        const DeclSyntax* syntax = syntax_or_null(s, decl);
        bool is_constexpr = false;
        for (u32 t = syntax != nullptr ? syntax->spec_first : 0; syntax != nullptr && t < syntax->spec_end; ++t) {
            if (kw_at(s, t) == Kw::constexpr_) is_constexpr = true;
        }
        QualType type = decl_type(s, decl, inst);
        const Type tc = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        // (Or an array of them, "constexpr Part Parts[4];".)
        const QualType element = tc.kind == TypeKind::Array && !(tc.flags & kTypeIncomplete) ? innermost_element(s, type) : 0;
        made_by_default = is_constexpr && (tc.kind == TypeKind::Record || (element != 0 && !is_unresolved(s, element) && canonical_type(s, element).kind == TypeKind::Record));
        if (!made_by_default && tc.kind == TypeKind::Record) {
            // (Or of a class that holds nothing, "static const tracked_t tracked;" as asio
            // declares it for MSVC: copying it reads nothing, so a constant may.)
            Why layout_why = Why::None;
            const RecordLayout* layout = layout_of(s, tc.a, tc.d, &layout_why);
            made_by_default = layout != nullptr && (layout->flags & kLayoutEmpty) != 0;
        }
    }
    if (d.init == 0 && !made_by_default) {
        reason = Why::Constant;
    } else {
        QualType type = decl_type(s, decl, inst);
        bool is_auto = type != 0 && is_unresolved(s, type) && unresolved_why(s, type) == Why::Auto;
        bool is_const = type != 0 && !is_unresolved(s, type) && (qt_quals(canonical(s, type)) & kQualConst) != 0;
        if (!is_const) {
            // constexpr makes it const too.
            const DeclSyntax* syntax = syntax_or_null(s, decl);
            for (u32 t = syntax != nullptr ? syntax->spec_first : 0; syntax != nullptr && t < syntax->spec_end; ++t) {
                const Kw word = kw_at(s, t);
                // ("const auto Mask = A | B;" of a body: the variable itself is const where nothing is declared between the two.)
                if (word == Kw::constexpr_ || (is_auto && word == Kw::const_ && d.tok == syntax->spec_end)) is_const = true;
            }
        }
        // (A volatile one is read each time, [expr.const]/5.9: "const volatile int Seen = 8;" has no value here.)
        if (is_auto) {
            const DeclSyntax* syntax = syntax_or_null(s, decl);
            for (u32 t = syntax != nullptr ? syntax->spec_first : 0; is_const && t < syntax->spec_end; ++t) is_const = kw_at(s, t) != Kw::volatile_;
        } else if (type != 0 && !is_unresolved(s, type) && (qt_quals(canonical(s, type)) & kQualVolatile)) {
            is_const = false;
        }
        if (type == 0 || (is_unresolved(s, type) && !is_auto)) {
            reason = type != 0 ? unresolved_why(s, type) : Why::Syntax;
        } else if (!is_const) {
            reason = Why::Constant;
        } else {
            info_of(s, decl, inst)->state |= kInfoValueBusy;
            // (Read where a pack is expanded, one element at a time: the variable's initializer
            // is not in that expansion, and expands the packs it names itself, "{ TSize<Vs>...
            // }".)
            PacksAside aside = {};
            if (!per_call) aside = packs_aside_begin(s);
            u32 init = d.init;
            const Node in = init != 0 ? p->nodes.data[init] : Node{};
            QualType record = is_auto ? 0 : canonical(s, type) & ~kQualMask;
            TypeKind kind = record != 0 ? canonical_type(s, record).kind : TypeKind::None;
            const Type array = kind == TypeKind::Array ? canonical_type(s, record) : Type{};
            bool numbers = kind == TypeKind::Array && !is_unresolved(s, array.a) && (in.kind == NodeKind::InitList || (in.kind == NodeKind::ParenInit && in.first != 0));
            if (numbers) {
                // (Or arrays of them, "constexpr int perm4[][4] = {{0, 1, 2, 3}, ...};", whose
                // bounds are known: their elements one after another.)
                QualType inner = array.a;
                while (canonical_type(s, inner).kind == TypeKind::Array && !(canonical_type(s, inner).flags & kTypeIncomplete) && !is_unresolved(s, canonical_type(s, inner).a)) {
                    inner = canonical_type(s, inner).a;
                }
                const Type element = canonical_type(s, inner);
                numbers = element.kind == TypeKind::Builtin || element.kind == TypeKind::Enum;
            }
            Value v = {};
            if (kind == TypeKind::Record || kind == TypeKind::Vector) {
                // An object of a class, "inline constexpr FTypes Types{};": made in cells of its
                // own, as its constant data is, and kept in Sema::const_cells, so that what is
                // read of it ("Types.Values[1][2]") has a value.
                Temp temp = temp_begin(&s->scratch);
                Cells own = {};
                // (a table as big as PCG's, "bool Values[N][N]")
                cells_make(&own, &s->scratch, eval_cells(s) + 2 * slot_count(s, record, 0));
                Eval e = {s, Env{inst, decl}, Why::None, nullptr, 0, &own};
                e.named_at = d.tok;
                ok = local_object(&e, record, d.init, &v, 1) && is_record_value(s, v) && keep_result(&e, &v, ~0u) && v.bits == 0;
                reason = ok ? Why::None : e.why;
                temp_end(temp);
            } else if (numbers) {
                // "constexpr SIZE_T Sizes[] = { 2, TSize<Ts>... };": an array of numbers, kept
                // in Sema::const_cells; its value is a pointer to its first element. (As many
                // elements as written, or as its bound if that is more, the rest zero.)
                Temp temp = temp_begin(&s->scratch);
                Cells own = {};
                cells_make(&own, &s->scratch, 4096);
                Eval e = {s, Env{inst, decl}, Why::None, nullptr, 0, &own};
                u64 length = 0;
                ok = array_rows(&e, in, array.a, &length);
                u64 bound = !(array.flags & kTypeIncomplete) ? array.b : 0;
                u64 stride = slot_count(s, array.a, 0);
                if (ok && bound > length) {
                    Value zero = convert_to(s, make_value(0, 64, false), innermost_element(s, array.a), &ok);
                    while (ok && length < bound && own.count + stride <= own.cap) {
                        for (u64 k = 0; k < stride; ++k) own.data[own.count++] = zero;
                        ++length;
                    }
                    ok = ok && length == bound;
                }
                ok = ok && (bound == 0 || length == bound);
                QualType kept = ok ? type_array(s, array.a, static_cast<u32>(length), false) : 0;
                // (Its own storage, where a pointer into it is its address.)
                bool own_storage = addressable_array_var(s, decl, inst);
                u32 cells = static_cast<u32>(length * stride);
                u32 at = !ok ? 0 : own_storage ? persist_variable_block(s, decl, kept, own.data, cells) : persist_block(s, kept, own.data, cells);
                temp_end(temp);
                ok = at != 0;
                if (ok) {
                    v = make_value(0, 64, true);
                    v.object = at;
                }
                reason = ok ? Why::None : e.why == Why::None ? Why::Constant : e.why;
            } else if (kind == TypeKind::Array && (init == 0 || in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) && !(array.flags & kTypeIncomplete) && !is_unresolved(s, array.a) &&
                       holds_objects_or_pointers(s, array.a)) {
                // An array of objects or of pointers, "static inline constexpr FRigVMCompiledInFunctionArgument
                // RigVMFunctionParameters_Execute[] = { { .Name = TEXT("Item"), ... }, ... };": its
                // elements made in cells of their own, and kept as its own storage, which a pointer
                // into is its address ("MakeArrayView(RigVMFunctionParameters_Execute)").
                Temp temp = temp_begin(&s->scratch);
                Cells own = {};
                cells_make(&own, &s->scratch, eval_cells(s) + 2 * slot_count(s, record, 0));
                Eval e = {s, Env{inst, decl}, Why::None, nullptr, 0, &own};
                Value made = {};
                ok = aggregate_object(&e, record, init, in.first, &made, 1) && all_deleted(&e, made);
                u32 length = ok ? slot_count(s, record, 0) : 0;
                u64 have = 0;
                const Value* slots = ok ? block_slots(&e, made.object, &have) : nullptr;
                ok = ok && slots != nullptr && made.bits + length <= have;
                // (Its own storage, where a pointer into it is its address; else the constants'.)
                u32 at = !ok ? 0 : addressable_array_var(s, decl, inst) ? persist_variable_block(s, decl, record, slots + made.bits, length)
                                                                       : persist_block(s, record, slots + made.bits, length);
                temp_end(temp);
                ok = at != 0;
                if (ok) {
                    v = make_value(0, 64, true);
                    v.object = at;
                }
                reason = ok ? Why::None : e.why == Why::None ? Why::Constant : e.why;
            } else if (in.kind == NodeKind::InitList && in.first == 0 && (kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Pointer || kind == TypeKind::MemberPointer)) {
                // A number, an enum or a pointer from empty braces, "const char zero{};": zero.
                v = make_value(0, 64, false);
                ok = true;
            } else {
                const bool direct = direct_initialized(s, init);
                if ((in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) && in.first != 0 && in.first == in.last) init = in.first;
                Eval e = {s, Env{inst, decl}, Why::None, nullptr, 0};
                const Temp member_temp = temp_begin(&s->scratch);
                Cells member_cells = {};
                if (kind == TypeKind::MemberPointer) {
                    // (A pointer to a member function is a value where there are objects to call it on.)
                    cells_make(&member_cells, &s->scratch, eval_cells(s));
                    e.cells = &member_cells;
                }
                // ("const FP p = &N::f;" of several functions: the one of the variable's type.)
                const Type held = kind == TypeKind::Pointer ? canonical_type(s, type) : Type{};
                TArg function = {};
                if (held.kind == TypeKind::Pointer && canonical_type(s, held.a).kind == TypeKind::Function &&
                    function_address_to(s, init, e.env, canonical(s, held.a) & ~kQualMask, &function, 0) && function.kind == ArgKind::Value && function.reserved == kArgFunction) {
                    v = value_of_arg(s, function);
                    ok = true;
                } else {
                    ok = eval(&e, init, &v, 1);
                }
                if (ok && is_record_value(s, v) && !is_auto && (kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Pointer)) {
                    const Value object = v;
                    ok = scalar_value(&e, object, init, type, direct, &v, 1);
                }
                if (ok && !is_auto && kind == TypeKind::Pointer) ok = move_for_void(&e, init, type, &v, 1);
                if (!ok && (kind == TypeKind::Builtin || kind == TypeKind::Enum) && param_or_variable(p, p->nodes.data[init])) {
                    // (Of an object that is no constant but of an empty class, "constexpr bool v = t;".)
                    Eval of_object = {s, Env{inst, decl}, Why::None, nullptr, 0};
                    ok = convert_operand(&of_object, init, nullptr, direct ? Tok::Question : Tok::None, &v, 1) && !is_record_value(s, v);
                }
                u64 have = 0;
                if (ok && kind == TypeKind::Array && v.object != 0 && v.bits == 0 && addressable_array_var(s, decl, inst)) {
                    // (An array from a literal, "constexpr char S[] = "ab";": its own storage, not the literal's.)
                    const Value* slots = block_slots(&e, v.object, &have);
                    const u64 bound = (array.flags & kTypeIncomplete) ? have : array.b;
                    if (slots != nullptr && have != 0 && bound <= kMostText && (v.object & kValuePersist)) {
                        Temp temp = temp_begin(&s->scratch);
                        Value* own = push_array_zero<Value>(&s->scratch, bound);
                        for (u64 i = 0; i < bound; ++i) {
                            own[i] = i < have ? slots[i] : make_value(0, 32, false);
                            own[i].type = slots[0].type;
                        }
                        const u32 at = persist_variable_block(s, decl, type_array(s, array.a, static_cast<u32>(bound), false), own, static_cast<u32>(bound));
                        temp_end(temp);
                        if (at != 0) v.object = at;
                    }
                }
                if (kind == TypeKind::MemberPointer) ok = ok && !member_cells.spoiled;
                temp_end(member_temp);
                reason = e.why;
            }
            if (!per_call) packs_aside_end(s, aside);
            info_of(s, decl, inst)->state &= static_cast<u16>(~kInfoValueBusy);
            if (ok && v.object != 0) {
                // An object or a pointer: as it is, if it outlives the evaluation.
                ok = (v.object & kValuePersist) != 0;
                result = is_auto ? v : opaque_as(s, type, v);
                result_type = result.type;
                if (ok && result.bits >> 32 != 0) ok = false;  // (kLostPlace: more than is kept below)
                if (!ok) reason = Why::Constant;
            } else if (ok) {
                if (is_auto) {
                    result = v;
                    result_type = v.type;
                    // (A number that has no type of its own, "constexpr auto M = 4294967295u;":
                    // the type its width and sign give, which it is read back as: not a signed
                    // 64-bit one, with which "-1 == M" and "M + 1 == 0" are false.)
                    if (result_type == 0 && v.object == 0 && (v.width == 32 || v.width == 64)) {
                        Builtin b = v.width == 32 ? (v.is_unsigned ? Builtin::UInt : Builtin::Int) : (v.is_unsigned ? Builtin::ULongLong : Builtin::LongLong);
                        result_type = type_builtin(s, b);
                    }
                } else if (member_function_value(s, v)) {
                    result = v;  // (of the class the function is a member of, maybe a base of the one the variable says)
                    result_type = v.type;
                } else {
                    result = convert_to(s, v, type, &ok);
                    result_type = type_of(s, type).canonical;
                    if (!ok) reason = Why::Constant;
                }
            }
        }
    }
    if (per_call) {
        *out = result;
        if (!ok) *why = reason == Why::None ? Why::Constant : reason;
        return ok;
    }
    DeclInfo* info = info_of(s, decl, inst);
    if (!ok) {
        // (Not recorded where the limit on judged operands cut it short: asked again.)
        if (!cut_short(s, cuts)) info->state |= kInfoValueFailed;
        info->why = reason == Why::None ? Why::Constant : reason;
        *why = info->why;
        return false;
    }
    info->value = result.width == 64 || result.is_unsigned ? result.bits : static_cast<u64>(value_signed(result));
    if (result.object != 0) {
        info->reserved = kInfoValueObject;
        info->value = (u64{result.object} << 32) | (result.bits & 0xFFFFFFFFull);
    }
    info->value_type = result_type;
    info->state |= kInfoValueDone;
    *out = result;
    return true;
}

}  // namespace

bool named_constant_value(Sema* s, u32 decl, u32 inst, Value* out, Why* why) { return variable_value(s, decl, inst, out, why); }

int nested_requirement_holds(Sema* s, u32 node, Env env) {
    Value v = {};
    Why why = Why::None;
    ++s->judged_operands;
    const bool told = eval_constraint(s, node, env, &v, &why, 0);
    --s->judged_operands;
    return told ? v.bits != 0 : why == Why::Substitution ? 0 : -1;
}

int param_constraint_holds(Sema* s, u32 param, const TArg& argument, Env env) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[param];
    if (argument.kind == ArgKind::Pack) {
        // "template <C... T>": each of the pack's types.
        int all = 1;
        for (u32 i = 0; i < pack_count(argument) && all != 0; ++i) {
            int one = param_constraint_holds(s, param, s->targs.data[pack_first(argument) + i], env);
            if (one != 1) all = one;
        }
        return all;
    }
    if (d.kind == DeclKind::TemplateValueParam) {
        // "template <C auto V>": the concept of what "auto" stands for, the value's type or what it points to of "C auto* P".
        // (Not followed for a reference.)
        const DeclSyntax* sx = syntax_or_null(s, param);
        const Tok declarator = sx->decl_first < sx->decl_end ? tok_at(s, sx->decl_first).kind : Tok::None;
        QualType type = argument.kind == ArgKind::Value ? argument.type : 0;
        if (type == 0 && argument.kind == ArgKind::Value && argument.reserved == 0 && argument.reserved2 != 0 && argument.reserved2 <= 4) {
            static const Builtin written[4] = {Builtin::Int, Builtin::UInt, Builtin::LongLong, Builtin::ULongLong};
            type = type_builtin(s, written[argument.reserved2 - 1]);
        }
        if (type == 0 || is_unresolved(s, type)) return argument.kind == ArgKind::Value ? 1 : -1;
        if (declarator == Tok::Star && canonical_type(s, type).kind == TypeKind::Pointer) {
            type = canonical_type(s, type).a;
        } else if (declarator == Tok::Star || declarator == Tok::Amp || declarator == Tok::AmpAmp || declarator == Tok::LParen) {
            return 1;
        }
        TArg of = {};
        of.kind = ArgKind::Type;
        of.type = declarator == Tok::Star ? canonical(s, type) : canonical(s, type) & ~kQualMask;
        return constraint_before_holds(s, sx->spec_end - 1, of, env);
    }
    if (argument.kind != ArgKind::Type) return -1;
    // "template <C T>" and "template <C<A> T>": the concept's name is what stands before the
    // parameter's name, or before the arguments written for it.
    // (Or before the "auto" a parameter was invented for, "C auto x".)
    return constraint_before_holds(s, d.name != 0 || kw_at(s, d.tok) == Kw::auto_ ? d.tok : d.tok + 1, argument, env);
}

int constraint_before_holds(Sema* s, u32 end, const TArg& argument, Env env) {
    const Parser* p = s->p;
    if (end == 0) return -1;
    u32 last = end - 1;
    if (tok_is(s, last, Tok::Ellipsis) && last > 0) --last;
    u32 less = 0;
    u32 concept_tok = last;
    if (tok_is(s, last, Tok::Greater) || tok_is(s, last, Tok::GreaterGreater)) {
        // Back to the "<" this ">" closes: the first one whose arguments end here ("C<W<A>> T",
        // whose ">>" closes both).
        for (u32 tok = last, steps = 0; tok > 0 && steps < 256; --tok, ++steps) {
            if (!tok_is(s, tok, Tok::Less)) continue;
            if (kw_at(s, tok - 1) == Kw::template_) break;  // (the head's own, "template <C<A>>")
            u32 after = skip_template_args(s, tok);
            if (after == last || after == last + 1) less = tok;
        }
        if (less == 0) return -1;
        concept_tok = less - 1;
    }
    u32 concept_decl = named_concept(p, concept_tok < p->tok_ref.count ? p->tok_ref.data[concept_tok] : 0);
    if (concept_decl == 0) return -1;
    Eval e = {s, env, Why::None, nullptr, 0};
    Temp temp = temp_begin(&s->scratch);
    Array<TArg> args = {};
    args.init(&s->scratch, 8);
    args.push(argument);
    Why why = Why::None;
    bool ok = less == 0 || read_template_args(s, less, env, &args, &why);
    Value v = {};
    bool evaluated = ok && eval_concept(&e, concept_decl, args.data, args.count, &v);
    temp_end(temp);
    if (!evaluated) return ok && e.why == Why::Substitution ? 0 : -1;
    return v.bits != 0 ? 1 : 0;
}

bool resolve_name_node(Sema* s, u32 node, Env env, u32* decl, u32* inst) {
    Eval e = {s, env, Why::None, nullptr, 0};
    return resolve_name(&e, s->p->nodes.data[node], decl, inst);
}

// The value of the floating number written at `tok`; false where it is not one.
bool floating_at(Sema* s, u32 tok, double* out) {
    const u64 mark = s->scratch.pos;
    Value v = {};
    const bool read = floating_of_text(s, pp_spelling(s->p->pp, &s->scratch, s->p->toks.data[tok]), &v);
    if (read) std::memcpy(out, &v.bits, sizeof(*out));
    s->scratch.pos = mark;
    return read;
}

bool eval_node(Sema* s, u32 node, Env env, Value* out, Why* why) {
    Eval e = {s, env, Why::None, nullptr, 0};
    // (A floating value is the evaluator's own: what asks for a value here reads its bits as
    // an integer's.)
    // (In a class of a generic lambda's body, "int c[sizeof...(x)];": with the types of its call.)
    const u32 call_subs = bind_call_subs(s, env.inst);
    const bool known = eval(&e, node, out, 0) && !own_kind(s, *out);
    s->pack_subs.truncate(s->pack_subs.count - call_subs);
    if (known) return true;
    *why = e.why == Why::None ? Why::Constant : e.why;
    return false;
}

bool member_is_virtual(Sema* s, u32 fn, u32 inst) { return is_virtual_function(s, fn, inst); }

bool template_args_invalid(Sema* s, u32 less, Env env) {
    if (!tok_is(s, less, Tok::Less) || skip_template_args(s, less) == 0) return false;
    Temp temp = temp_begin(&s->scratch);
    Array<TArg> args = {};
    args.init(&s->scratch, 8);
    Why why = Why::None;
    const bool ok = read_template_args(s, less, env, &args, &why);
    const bool invalid = ok ? any_arg_failed(s, args.data, args.count) : why == Why::Substitution;
    temp_end(temp);
    return invalid;
}

bool eval_arg_node(Sema* s, u32 node, Env env, Value* out, Why* why) {
    Eval e = {s, env, Why::None, nullptr, 0};
    if (eval(&e, node, out, 0) && (is_floating(s, *out) || !own_kind(s, *out))) return true;
    *why = e.why == Why::None ? Why::Constant : e.why;
    return false;
}

TArg arg_of_value(Sema* s, const Value& v) {
    TArg arg = {};
    arg.kind = ArgKind::Value;
    arg.type = v.type;
    arg.value = v.width == 64 || v.is_unsigned ? v.bits : static_cast<u64>(value_signed(v));
    if (is_floating(s, v)) {
        arg.reserved = kArgFloating;
        arg.type = canonical(s, v.type) & ~kQualMask;
        return arg;
    }
    if (function_address_value(s, v)) arg.reserved = kArgFunction;  // (a function's address)
    if (v.type == 0) {
        arg.reserved2 = static_cast<u16>((v.width == 64 ? 3 : 1) + (v.is_unsigned ? 1 : 0));
    } else if (!is_unresolved(s, v.type) && canonical_type(s, v.type).kind == TypeKind::MemberPointer &&
               canonical_type(s, canonical_type(s, v.type).a).kind != TypeKind::Function) {
        // (A pointer to a data member, "mptr" of "constexpr int X::* mptr = &X::y;". A null one is as "nullptr" gives it.)
        if (is_true(s, v)) arg.reserved = kArgMember;
        arg.type = canonical(s, v.type);
    }
    return arg;
}

bool floating_arg(Sema* s, QualType type, const TArg& in, TArg* out) {
    if (in.reserved != kArgFloating || !is_floating_type(s, type)) return false;
    *out = in;
    out->type = type_of(s, type).canonical & ~kQualMask;
    out->value = floating_value(s, as_double(value_of_arg(s, in)), out->type).bits;
    return true;
}

// Whether the whole number `v` is one of integer type `type` too: no other may be a template's argument of it. (Yes of other types.)
bool number_fits(Sema* s, const Value& v, QualType type) {
    if (v.object != 0 || (v.type != 0 && (is_unresolved(s, v.type) || canonical_type(s, v.type).kind != TypeKind::Builtin)) || is_floating(s, v)) return true;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Builtin || !builtin_is_integer(c.builtin) || (v.width != 32 && v.width != 64)) return true;
    bool ok = false;
    const Value to = convert_to(s, v, type, &ok);
    if (!ok) return true;
    const i64 before = v.width == 64 || v.is_unsigned ? static_cast<i64>(v.bits) : value_signed(v);
    const i64 after = to.width == 64 || to.is_unsigned ? static_cast<i64>(to.bits) : value_signed(to);
    const bool before_negative = !v.is_unsigned && before < 0;
    const bool after_negative = !to.is_unsigned && after < 0;
    return before == after && before_negative == after_negative;
}

// Whether two types differ only in qualifiers, an array's element's too.
bool same_but_qualifiers(const Sema* s, QualType from, QualType to) {
    for (u32 depth = 0; depth < 16; ++depth) {
        const Type x = canonical_type(s, from);
        const Type y = canonical_type(s, to);
        if (x.kind != TypeKind::Array || y.kind != TypeKind::Array) return (type_of(s, from).canonical & ~kQualMask) == (type_of(s, to).canonical & ~kQualMask);
        if (x.b != y.b) return false;
        from = x.a;
        to = y.a;
    }
    return false;
}

u8 never_constant_node(Sema* s, u32 node, Env env, u32 followed, bool* had) {
    Eval e = {s, env, Why::None, nullptr, 0};
    e.followed = static_cast<u8>(followed);
    Value out = {};
    const bool ok = eval(&e, node, &out, 0);
    if (!ok) note_read(&e, node);
    if (had != nullptr) *had = ok;
    return e.never;
}

static QualType known_type(Sema* s, u32 node, Env env) {
    bool invalid = false;
    const QualType type = unevaluated_expr(s, node, env, &invalid).type;
    return invalid || is_unresolved(s, type) ? 0 : type;
}

static bool refers(const Sema* s, QualType type) {
    const TypeKind kind = canonical_type(s, type).kind;
    return kind == TypeKind::LValueRef || kind == TypeKind::RValueRef;
}

// The variable or parameter that the lvalue at `node` is a part of, followed through members and elements of arrays, not through references or pointers; else 0.
static u32 variable_around(Sema* s, u32 node, Env env, u32 depth) {
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (depth > 16) return 0;
    if (n.kind == NodeKind::Paren && n.first != 0) return variable_around(s, n.first, env, depth + 1);
    if (n.kind == NodeKind::Subscript && n.first != 0) {
        const QualType whole = known_type(s, n.first, env);
        return whole != 0 && canonical_type(s, whole).kind == TypeKind::Array ? variable_around(s, n.first, env, depth + 1) : 0;
    }
    if (n.kind == NodeKind::Member && n.first != 0) {
        const QualType whole = n.op != static_cast<u16>(Tok::Arrow) ? known_type(s, n.first, env) : 0;
        const PpToken& name = tok_at(s, n.tok);
        if (whole == 0 || canonical_type(s, whole).kind != TypeKind::Record || name.kind != Tok::Identifier || name.reserved != 0) return 0;
        const Type c = canonical_type(s, whole);
        u32 field = 0;
        u32 inst = 0;
        Why why = Why::None;
        if (lookup_in_class(s, c.a, c.d, name.ident, &field, &inst, &why, 0) != Found::Yes || p->decls.data[field].kind != DeclKind::Field) return 0;
        const QualType type = decl_type(s, field, inst);
        return type != 0 && !is_unresolved(s, type) && !refers(s, type) ? variable_around(s, n.first, env, depth + 1) : 0;
    }
    if (n.kind != NodeKind::Name || n.ref == 0) return 0;
    const Decl& d = p->decls.data[n.ref];
    if ((d.kind != DeclKind::Var && d.kind != DeclKind::Param) || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclPack))) return 0;
    const QualType type = decl_type(s, n.ref, 0);
    return type != 0 && !is_unresolved(s, type) ? n.ref : 0;
}

// Whether the lvalue at `node` is in a variable that lives only while its function runs, or while its thread does: whose address is no
// constant.
static bool in_passing_variable(Sema* s, u32 node, Env env, u32 depth) {
    const u32 variable = variable_around(s, node, env, depth);
    if (variable == 0 || refers(s, decl_type(s, variable, 0))) return false;
    const Decl& d = s->p->decls.data[variable];
    if (d.kind == DeclKind::Param || has_specifier(s, variable, Kw::thread_local_)) return true;
    return (d.flags & kDeclLocal) && !has_specifier(s, variable, Kw::static_) && !has_specifier(s, variable, Kw::extern_);
}

// Whether the pointer at `node` is into such a variable: "&n", "a", "a + 1", "&a[1]".
static bool to_passing_variable(Sema* s, u32 node, Env env, u32 depth) {
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (depth > 16 || (n.first == 0 && n.kind != NodeKind::Name)) return false;
    if (n.kind == NodeKind::Paren) return to_passing_variable(s, n.first, env, depth + 1);
    if (n.kind == NodeKind::Unary) return static_cast<Tok>(n.op) == Tok::Amp && !own_address_operator(s, node, env) && in_passing_variable(s, n.first, env, depth + 1);
    if (n.kind == NodeKind::Binary) {
        const QualType right = static_cast<Tok>(n.op) == Tok::Plus || static_cast<Tok>(n.op) == Tok::Minus ? known_type(s, p->nodes.data[n.first].next, env) : 0;
        return right != 0 && canonical_type(s, right).kind == TypeKind::Builtin && to_passing_variable(s, n.first, env, depth + 1);
    }
    if (n.kind != NodeKind::Name && n.kind != NodeKind::Subscript && n.kind != NodeKind::Member) return false;
    const QualType type = known_type(s, node, env);
    return type != 0 && canonical_type(s, type).kind == TypeKind::Array && in_passing_variable(s, node, env, depth + 1);
}

// Whether what `variable` holds, an object or an array or a reference to one, is read by no constant expression: one that is not constexpr, const or not.
static bool holds_no_constants(Sema* s, u32 variable) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[variable];
    if (refers(s, decl_type(s, variable, 0))) return d.kind == DeclKind::Param;  // (another may name a constexpr variable)
    if (d.kind == DeclKind::Param) return true;
    // (A static member's definition may be the one that says constexpr.)
    if (p->scopes.data[d.scope].kind == ScopeKind::Class && d.init == 0) return false;
    return !declared_constant(s, variable);
}

bool reads_runtime_object(Sema* s, u32 node, Env env, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 32 || p->lang_c) return false;
    const Node& n = p->nodes.data[node];
    const auto number = [&](u32 at) {
        const QualType type = known_type(s, at, env);
        const TypeKind kind = type != 0 ? canonical_type(s, type).kind : TypeKind::None;
        return kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Pointer;
    };
    if (n.kind == NodeKind::Paren || ((n.kind == NodeKind::InitList || n.kind == NodeKind::ParenInit) && n.first == n.last)) return reads_runtime_object(s, n.first, env, depth + 1);
    if (n.kind == NodeKind::Member || n.kind == NodeKind::Subscript) {
        const u32 variable = variable_around(s, node, env, 0);
        return variable != 0 && holds_no_constants(s, variable) && number(node);
    }
    if (n.kind == NodeKind::Name) {
        // (A pointer that is const but not constexpr. never_readable has the numbers.)
        const u32 variable = variable_around(s, node, env, 0);
        const QualType type = variable != 0 ? decl_type(s, variable, 0) : 0;
        return type != 0 && canonical_type(s, type).kind == TypeKind::Pointer && holds_no_constants(s, variable);
    }
    if (n.kind == NodeKind::Unary && n.first != 0) {
        const Tok op = static_cast<Tok>(n.op);
        if (op == Tok::Star) {
            // ("*a" and "*(a + 2)" of an array.)
            u32 pointer = n.first;
            while (p->nodes.data[pointer].kind == NodeKind::Paren && p->nodes.data[pointer].first != 0) pointer = p->nodes.data[pointer].first;
            if (const Node& sum = p->nodes.data[pointer]; sum.kind == NodeKind::Binary && static_cast<Tok>(sum.op) == Tok::Plus) pointer = sum.first;
            const QualType whole = known_type(s, pointer, env);
            if (whole == 0 || canonical_type(s, whole).kind != TypeKind::Array) return false;
            const u32 variable = variable_around(s, pointer, env, 0);
            return variable != 0 && holds_no_constants(s, variable) && number(node);
        }
        return (op == Tok::Plus || op == Tok::Minus || op == Tok::Tilde || op == Tok::Exclaim) && number(n.first) && reads_runtime_object(s, n.first, env, depth + 1);
    }
    if (n.kind == NodeKind::Binary && n.first != 0) {
        const Tok op = static_cast<Tok>(n.op);
        const u32 right = p->nodes.data[n.first].next;
        if (op == Tok::Comma || op == Tok::PeriodStar || op == Tok::ArrowStar || !number(n.first) || right == 0 || !number(right)) return false;
        // (Not the second operand of "&&" or "||", which may not be reached.)
        return reads_runtime_object(s, n.first, env, depth + 1) || (op != Tok::AmpAmp && op != Tok::PipePipe && reads_runtime_object(s, right, env, depth + 1));
    }
    return false;
}

bool never_constant_initializer(Sema* s, u32 node, Env env, bool pointer) {
    const Parser* p = s->p;
    const NodeKind form = p->nodes.data[node].kind;
    if ((form == NodeKind::InitList || form == NodeKind::ParenInit) && p->nodes.data[node].first != 0 && p->nodes.data[p->nodes.data[node].first].next == 0) node = p->nodes.data[node].first;
    if (pointer && to_passing_variable(s, node, env, 0)) return true;
    if (const NodeKind kind = p->nodes.data[node].kind; kind == NodeKind::Subscript || kind == NodeKind::Member) {
        // ("l.a", "l[1]" of a variable of the function: read.)
        const QualType type = known_type(s, node, env);
        const TypeKind read = type != 0 && !(qt_quals(canonical(s, type)) & kQualConst) ? canonical_type(s, type).kind : TypeKind::None;
        if ((read == TypeKind::Pointer || read == TypeKind::Enum || read == TypeKind::Builtin) && in_passing_variable(s, node, env, 0)) return true;
    }
    Eval e = {s, env, Why::None, nullptr, 0};
    const Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, eval_cells(s));
    e.cells = &own;
    Value out = {};
    const bool ok = eval(&e, node, &out, 0);
    if (!ok) note_read(&e, node);
    bool outside = false;
    if (ok && pointer && !is_record_value(s, out) && !is_closure_value(s, out) && opaque_variable_block(s, out.object) && (out.bits < kLostPlace || static_cast<i64>(out.bits) < 0)) {
        // ("&a[5]" of an int[4], which the initializer of a variable that is no constant may be, as an address.)
        const QualType whole = s->const_cells.data[(out.object & ~kValuePersist) - 1].type;
        u64 room = 0;
        u32 align = 0;
        Why why = Why::None;
        outside = canonical_type(s, whole).kind == TypeKind::Array && sema_size_align(s, whole, &room, &align, &why) && out.bits > room;
    }
    temp_end(temp);
    return outside || (!ok && e.never == kNeverConstant);
}

bool calls_runtime_function(Sema* s, u32 node, Env env, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 32) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Paren || n.kind == NodeKind::Unary || n.kind == NodeKind::Binary) {
        for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
            // (Not past "&&" or "||", whose second operand may not be reached.)
            if (child != n.first && (n.op == static_cast<u16>(Tok::AmpAmp) || n.op == static_cast<u16>(Tok::PipePipe))) break;
            if (calls_runtime_function(s, child, env, depth + 1)) return true;
        }
        return false;
    }
    if (n.kind != NodeKind::Call) return false;
    u32 fn = 0;
    u32 inst = 0;
    if (!operator_function(s, node, env, &fn, &inst, nullptr) || inst != 0 || fn == 0) return false;
    const Decl& d = p->decls.data[fn];
    if (d.kind != DeclKind::Function || (d.flags & (kDeclTemplated | kDeclSpecialization)) || decl_is_dependent(s, fn)) return false;
    const ScopeKind home = p->scopes.data[d.scope].kind;
    if ((home != ScopeKind::Namespace && home != ScopeKind::Class) || syntax_or_null(s, fn) == nullptr) return false;
    const u32 defined = definition_of(s, fn, 0);
    return !is_constexpr_function(s, fn) && (defined == 0 || !is_constexpr_function(s, defined));
}

bool eval_number_node(Sema* s, u32 node, Env env, Value* out, Why* why) {
    if (!eval_node(s, node, env, out, why)) return false;
    if (!is_record_value(s, *out)) return true;
    Eval e = {s, env, Why::None, nullptr, 0};
    const Value object = *out;
    if (number_of_object(&e, object, node, Tok::None, out, 0) && !own_kind(s, *out)) return true;
    *why = e.why == Why::None ? Why::Constant : e.why;
    return false;
}

bool eval_truth_node(Sema* s, u32 node, Env env, Value* out, Why* why) {
    if (!eval_node(s, node, env, out, why)) {
        Eval of_object = {s, env, Why::None, nullptr, 0};
        return param_or_variable(s->p, s->p->nodes.data[node]) && convert_operand(&of_object, node, nullptr, Tok::Question, out, 0) && !own_kind(s, *out) && out->object == 0;
    }
    if (!is_record_value(s, *out)) {
        // (A data member's offset may be 0, and -0.0's bits are not.)
        if (data_member_value(s, *out) || is_floating(s, *out)) *out = bool_value(s, is_true(s, *out));
        return true;
    }
    Eval e = {s, env, Why::None, nullptr, 0};
    bool truth = false;
    if (condition_value(&e, *out, node, &truth, 0)) {
        *out = bool_value(s, truth);
        return true;
    }
    *why = e.why == Why::None ? Why::Constant : e.why;
    return false;
}

bool object_arg_converted(Sema* s, const TArg& in, QualType to, TArg* out) {
    // An object kept in Sema::const_cells, "constexpr auto index = integral_constant<size_t, I>();"
    // given to a parameter of a number's type: what its conversion function gives.
    if (in.reserved != kArgObject || in.type == 0 || to == 0 || is_unresolved(s, to)) return false;
    const TypeKind kind = canonical_type(s, to).kind;
    if (kind != TypeKind::Builtin && kind != TypeKind::Enum) return false;
    Eval e = {s, Env{}, Why::None, nullptr, 0};
    Value object = {};
    object.object = static_cast<u32>(in.value);
    object.type = in.type;
    Value v = {};
    if (!cast_by_conversion(&e, object, 0, canonical(s, to) & ~kQualMask, true, &v, 0) || v.object != 0 || own_kind(s, v)) return false;
    *out = {};
    out->kind = ArgKind::Value;
    out->type = v.type != 0 ? v.type : canonical(s, to) & ~kQualMask;
    out->value = v.width == 64 || v.is_unsigned ? v.bits : static_cast<u64>(value_signed(v));
    if (function_address_value(s, v)) out->reserved = kArgFunction;  // (a function's address)
    return true;
}

bool object_condition(Sema* s, QualType type, QualType to, Env env, bool* value) {
    Eval e = {s, env, Why::None, nullptr, 0};
    Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, eval_cells(s));
    e.cells = &own;
    Value object = {};
    Value result = {};
    bool ok = local_object(&e, canonical(s, type) & ~kQualMask, 0, &object, 0) && is_record_value(s, object) &&
              cast_by_conversion(&e, object, 0, to, true, &result, 0) && result.object == 0 && !own_kind(s, result);
    if (ok) *value = result.bits != 0;
    temp_end(temp);
    return ok;
}

bool eval_node_converted(Sema* s, u32 node, Env env, Value* out, Why* why) {
    if (!param_or_variable(s->p, s->p->nodes.data[node])) {
        *why = Why::Constant;
        return false;
    }
    Eval e = {s, env, Why::None, nullptr, 0};
    if (convert_operand(&e, node, nullptr, Tok::None, out, 0) && !own_kind(s, *out) && out->object == 0) return true;
    *why = e.why == Why::None ? Why::Constant : e.why;
    return false;
}

bool eval_object_as(Sema* s, u32 node, Env env, QualType type, Value* out) {
    Eval e = {s, env, Why::None, nullptr, 0};
    const Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, eval_cells(s));
    e.cells = &own;
    Value object = {};
    const QualType to = canonical(s, type) & ~kQualMask;
    bool ok = eval(&e, node, &object, 1) && is_record_value(s, object);
    if (ok) {
        u32 inst = 0;
        u32 direct_inst = 0;
        const u32 function = conversion_function(&e, object, node, to, false, &inst);
        ok = function != 0 && conversion_function(&e, object, node, to, true, &direct_inst) == function && inst == direct_inst;
    }
    ok = ok && scalar_value(&e, object, node, to, false, out, 1) && !is_record_value(s, *out) && !is_closure_value(s, *out) && keep_result(&e, out, ~0u);
    temp_end(temp);
    return ok;
}

// "&C::operator+", "&C::operator int": the member function of class C the name is of.
static bool operator_member_named(Sema* s, const Node& n, Env env, u32* decl, u32* inst, bool* conversion) {
    if (n.extra == 0 || n.extra == n.tok) return false;
    u32 end = n.tok;
    while (end > n.extra && !tok_is(s, end - 1, Tok::ColonColon)) --end;
    if (end <= n.extra + 1) return false;
    const u32 ident = operator_name_at(s, n.tok);
    *conversion = ident == 0 && kw_at(s, end) == Kw::operator_ && n.tok >= end && n.tok - end <= 8 && operator_name_at(s, end) == 0;
    if (ident == 0 && !*conversion) return false;
    QualType type = 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (!read_qualifier(s, n.extra, end - 1, env, &type, &is_namespace, &why) || is_namespace || type == 0 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Record) return false;
    if (*conversion) return conversion_written(s, env, end, Entity{c.a, c.d}, decl, inst);
    return lookup_in_class(s, c.a, c.d, ident, decl, inst, &why, 0) == Found::Yes;
}

// "f" of "using N::f;" in a namespace or a block, where function templates of one namespace alone go by the name: that template, whose
// instances are named as "N::f" names them. *decl and *inst are left alone otherwise.
static void through_template_using(Sema* s, u32 name_tok, u32* decl, u32* inst) {
    const Parser* p = s->p;
    const u32 target = brought_function(p, *decl);
    if (target == 0 || p->decls.data[target].kind != DeclKind::FunctionTemplate) return;
    u32 heads[kMostNamespaces] = {};
    const u32 count = function_chains(s, *decl, name_tok, heads);
    for (u32 h = 0, steps = 0; h < count; ++h) {
        for (u32 x = heads[h]; x != 0; x = p->decls.data[x].prev_named) {
            const Decl& d = p->decls.data[x];
            if (++steps > 256) return;
            if (d.scope != p->decls.data[heads[h]].scope || d.kind == DeclKind::UsingDecl) continue;
            if (d.scope != p->decls.data[target].scope || (d.kind != DeclKind::FunctionTemplate && !(d.flags & kDeclSpecialization))) return;
        }
    }
    *decl = target;
    *inst = 0;
}

bool overloads_arg(Sema* s, u32 node, Env env, bool one_read, TArg* out) {
    const Parser* p = s->p;
    bool address_of = false;
    for (u32 steps = 0; node != 0 && steps < 4; ++steps) {
        const Node& at = p->nodes.data[node];
        bool around = (at.kind == NodeKind::Paren || (at.kind == NodeKind::Unary && static_cast<Tok>(at.op) == Tok::Amp)) && at.first != 0;
        if (!around) break;
        if (at.kind == NodeKind::Unary) address_of = true;
        node = at.first;
    }
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Name) return false;
    const Node n = p->nodes.data[node];
    const bool written_args = tok_is(s, n.tok + 1, Tok::Less);
    if (written_args && (one_read || skip_template_args(s, n.tok + 1) == 0)) return false;
    Eval e = {s, env, Why::None, nullptr, 0};
    u32 decl = 0;
    u32 inst = 0;
    bool conversion = false;
    // ("&C::operator+" of several: no plain name to look up.)
    if (address_of && operator_member_named(s, n, env, &decl, &inst, &conversion)) {
        if (conversion) return false;
    } else if (!resolve_name(&e, n, &decl, &inst) || decl == 0) {
        return false;
    }
    through_template_using(s, qualified_tok(n), &decl, &inst);
    if (written_args) {
        // ("h<f<short>>()" of several templates f: with the arguments written, which the set keeps after the template.)
        const DeclKind kind = p->decls.data[decl].kind;
        if ((kind != DeclKind::FunctionTemplate && kind != DeclKind::Function && kind != DeclKind::UsingDecl) || p->scopes.data[p->decls.data[decl].scope].kind == ScopeKind::Class) return false;
        Temp temp = temp_begin(&s->scratch);
        Array<TArg> written = {};
        written.init(&s->scratch, 8);
        Why why = Why::None;
        bool ok = read_template_args(s, n.tok + 1, env, &written, &why);
        for (u32 i = 0; ok && i < written.count; ++i) ok = !arg_is_dependent(s, written.data[i]);
        ok = ok && written.count < 64;
        if (ok) {
            TArg only = {};
            only.kind = ArgKind::Value;
            only.reserved = kArgFunction;
            only.value = (u64{inst} << 32) | decl;
            only.type = qualified_tok(n);
            only.reserved2 = static_cast<u16>(1 + written.count);
            *out = {};
            out->kind = ArgKind::Dependent;
            out->reserved = kArgOverloads;
            out->value = static_cast<u64>(Why::Dependent);
            out->type = s->targs.count;
            s->targs.push(only);
            for (u32 i = 0; i < written.count; ++i) s->targs.push(written.data[i]);
        }
        temp_end(temp);
        return ok;
    }
    if (p->decls.data[decl].kind == DeclKind::FunctionTemplate || (p->decls.data[decl].kind == DeclKind::Function && (p->decls.data[decl].flags & kDeclTemplated))) {
        // (A template among them, "template <A1, A2> static auto Atan2(A1, A2)" beside the
        // float and double ones: one of those that are not templates stands for the set.)
        u32 scope = p->decls.data[decl].scope;
        u32 plain = 0;
        const u32* named = p->names.find((u64{scope} << 32) | p->decls.data[decl].name);
        for (u32 x = named != nullptr ? *named : 0; x != 0 && plain == 0; x = p->decls.data[x].prev_named) {
            if (p->decls.data[x].scope == scope && p->decls.data[x].kind == DeclKind::Function && !(p->decls.data[x].flags & (kDeclTemplated | kDeclSpecialization))) plain = x;
        }
        if (plain == 0) {
            // (Only templates: "A<int, int, f>" of a function template f, for a parameter of a function's type: the
            // specialization its type deduces, [temp.deduct.funcaddr].)
            if (p->decls.data[decl].kind != DeclKind::FunctionTemplate) return false;
            TArg only = {};
            only.kind = ArgKind::Value;
            only.reserved = kArgFunction;
            only.value = (u64{inst} << 32) | decl;
            *out = {};
            out->kind = ArgKind::Dependent;
            out->reserved = kArgOverloads;
            out->value = static_cast<u64>(Why::Dependent);
            out->type = s->targs.count;
            s->targs.push(only);
            return true;
        }
        decl = plain;
    }
    const Decl& d = p->decls.data[decl];
    // (A using-declaration of a namespace stands for what it names, and what goes by the name beside it.)
    const u32 brought = brought_function(p, decl);
    if (brought == 0 && (d.kind != DeclKind::Function || (d.flags & (kDeclTemplated | kDeclSpecialization)))) return false;
    // (A non-static member beside a static one of its name, "F<f>" in the class's own member: the one
    // of the parameter's type is the static one, found by overload_of_type.)
    // (Of one name: those beside it are told apart by their types.)
    u32 heads[kMostNamespaces] = {};
    const u32 head_count = function_chains(s, decl, qualified_tok(n), heads);
    u32 others = brought;
    for (u32 h = 0; h < head_count; ++h) {
        const u32 scope = p->decls.data[heads[h]].scope;
        for (u32 x = heads[h]; x != 0 && others == 0; x = p->decls.data[x].prev_named) {
            if (x != decl && p->decls.data[x].scope == scope) others = x;
        }
    }
    if (others == 0) return false;
    TArg one = {};
    one.type = qualified_tok(n);  // (for overload_of_type's lookup)
    one.kind = ArgKind::Value;
    one.reserved = kArgFunction;
    one.value = (u64{inst} << 32) | decl;
    *out = {};
    out->kind = ArgKind::Dependent;
    out->reserved = kArgOverloads;
    out->value = static_cast<u64>(Why::Dependent);
    out->type = s->targs.count;
    s->targs.push(one);
    return true;
}

// A pointer to the member function `decl` of instance `inst`, not a static one, as a template's argument.
static bool member_function_arg(Sema* s, u32 decl, u32 inst, TArg* out) {
    const u32 owner = s->p->scopes.data[s->p->decls.data[decl].scope].owner;
    if (owner == 0) return false;
    bool outside = false;
    u32 owner_instance = owner_inst(s, decl, inst, &outside);
    if (outside) return false;
    bool unknown = false;
    bool is_virtual = (function_facts(s, decl, owner_instance, &unknown) & kFactVirtual) != 0;
    if (unknown) return false;
    if (is_virtual) {
        // (A virtual one: the address of the function that calls what the object's table
        // has at its slot, a slot of the class's first table.)
        u64 table = 0;
        u32 slot = 0;
        if (!sema_vtable_place(s, member_declaration(s, decl, owner_instance), owner_instance, &table, &slot) || table != 0) return false;
    }
    QualType type = decl_type(s, decl, inst);
    if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Function) return false;
    QualType cls = type_record(s, tag_key(s, owner), owner_instance);
    QualType pointer = type_member_pointer(s, canonical(s, type) & ~kQualMask, canonical(s, cls) & ~kQualMask);
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    if (!sema_size_align(s, pointer, &size, &align, &why)) return false;
    if (size != 8) {
        // (Of a class with more than one base and no virtual one: the function and a "this"
        // adjustment, which the generator works out, "&T::Reset" of a class with two bases. And two fields more, both zero, in the
        // unspecified inheritance model.)
        const RecordLayout* layout = size == 16 || size == 24 ? sema_type_layout(s, cls, &why) : nullptr;
        if (layout == nullptr || layout->vbase_count != 0) return false;
    }
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgFunction;
    out->type = pointer;
    out->value = (u64{inst} << 32) | decl;
    return true;
}

bool overload_of_type(Sema* s, TArg set, QualType target, bool member, TArg* out) {
    const Parser* p = s->p;
    if (set.kind != ArgKind::Dependent || set.reserved != kArgOverloads || set.type == 0 || set.type >= s->targs.count) return false;
    if (target == 0 || is_unresolved(s, target) || canonical_type(s, target).kind != TypeKind::Function) return false;
    const TArg one = s->targs.data[set.type];
    u32 decl = static_cast<u32>(one.value);
    u32 inst = static_cast<u32>(one.value >> 32);
    const Decl& d = p->decls.data[decl];
    if (one.reserved2 != 0) {
        // ("M::f<short>" of templates a using-declaration names, or beside plain functions: the one of that type.)
        Temp temp = temp_begin(&s->scratch);
        Array<TArg> written = {};
        written.init(&s->scratch, 8);
        for (u32 i = 0; i + 1 < one.reserved2; ++i) written.push(s->targs.data[set.type + 1 + i]);
        u32 fn = 0;
        u32 made = 0;
        const bool chosen = !member && template_function_for(s, decl, inst, canonical(s, target) & ~kQualMask, &fn, &made, one.type, written.data, written.count);
        temp_end(temp);
        if (chosen) {
            *out = {};
            out->kind = ArgKind::Value;
            out->reserved = kArgFunction;
            out->type = type_pointer(s, canonical(s, decl_type(s, fn, made)) & ~kQualMask);
            out->value = (u64{made} << 32) | fn;
            return true;
        }
        if (d.kind != DeclKind::FunctionTemplate) return false;
    }
    if (d.kind == DeclKind::FunctionTemplate) {
        if (member) return false;
        // The templates of the name, the one specialization that the target type deduces.
        const u32* named = p->names.find((u64{d.scope} << 32) | d.name);
        Expr to = {};
        to.type = target;
        u32 made = 0;
        u32 fn = 0;
        QualType made_type = 0;
        u32 steps = 0;
        // (Of a namespace: the more specialized of two, "f<T>(T*)" beside "f<T>(T)".)
        // (With the arguments written, "f<short>", which stand after the template in the set.)
        Temp temp = temp_begin(&s->scratch);
        Array<TArg> written = {};
        written.init(&s->scratch, 8);
        for (u32 i = 0; i + 1 < one.reserved2; ++i) written.push(s->targs.data[set.type + 1 + i]);
        const bool ordered = one.reserved2 == 0 && p->scopes.data[d.scope].kind == ScopeKind::Namespace && template_function_for(s, decl, inst, canonical(s, target) & ~kQualMask, &fn, &made);
        if (ordered) made_type = canonical(s, decl_type(s, fn, made)) & ~kQualMask;
        for (u32 x = ordered ? 0 : named != nullptr ? *named : decl; x != 0; x = named != nullptr ? p->decls.data[x].prev_named : 0) {
            if (p->decls.data[x].scope != d.scope) continue;
            if (p->decls.data[x].kind == DeclKind::Function && (p->decls.data[x].flags & kDeclSpecialization)) continue;  // (found by its template)
            if (p->decls.data[x].kind != DeclKind::FunctionTemplate || ++steps > 16) {
                temp_end(temp);
                return false;
            }
            u32 got = 0;
            int r = deduce_call(s, x, inst, written.data, written.count, &to, kDeduceAddress, &got);
            if (r < 0) {
                temp_end(temp);
                return false;
            }
            u32 target_fn = p->decls.data[x].target;
            if (r != 1 || target_fn == 0) continue;
            QualType type = decl_type(s, target_fn, got);
            const bool typed = type != 0 && !is_unresolved(s, type);
            type = typed ? canonical(s, type) & ~kQualMask : 0;
            if (!typed || (made != 0 && (type != made_type || (p->decls.data[fn].init != 0 && p->decls.data[target_fn].init != 0)))) {
                temp_end(temp);
                return false;
            }
            if (made == 0 || p->decls.data[fn].init == 0) {
                made = got;
                fn = target_fn;
                made_type = type;
            }
        }
        temp_end(temp);
        if (fn == 0 || (made == 0 && !ordered)) {
            *out = {};
            out->kind = ArgKind::Dependent;
            out->value = static_cast<u64>(Why::Substitution);
            return false;
        }
        *out = {};
        out->kind = ArgKind::Value;
        out->reserved = kArgFunction;
        out->type = type_pointer(s, made_type);
        out->value = (u64{made} << 32) | fn;
        return true;
    }
    u32 heads[kMostNamespaces] = {};
    const u32 head_count = function_chains(s, decl, one.type, heads);
    if (head_count == 0) return false;
    u32 matching = 0;
    bool templates = false;
    for (u32 h = 0, steps = 0; h < head_count; ++h) {
        const u32 scope = p->decls.data[heads[h]].scope;
        for (u32 x = heads[h]; x != 0; x = p->decls.data[x].prev_named) {
            if (p->decls.data[x].scope != scope || p->decls.data[x].kind == DeclKind::UsingDecl) continue;
            if (++steps > 16) return false;
            // (A template's specialization is taken only where no function that is not one is of
            // that type, [over.over]/4: those are looked at first.)
            if (p->decls.data[x].kind == DeclKind::FunctionTemplate || (p->decls.data[x].kind == DeclKind::Function && (p->decls.data[x].flags & kDeclTemplated))) {
                templates = true;
                continue;
            }
            if (p->decls.data[x].kind == DeclKind::Function && (p->decls.data[x].flags & kDeclSpecialization)) continue;  // (found by its template)
            if (p->decls.data[x].kind != DeclKind::Function) return false;
            // (A function pointer is not to a non-static member, and a pointer to a member is to nothing else.)
            if (member != (p->scopes.data[scope].kind == ScopeKind::Class && !is_static_member(s, x))) continue;
            QualType type = decl_type(s, x, inst);
            if (type == 0 || is_unresolved(s, type)) return false;
            // (One that is noexcept is given to a pointer that need not be, too.)
            const QualType wanted = canonical(s, target) & ~kQualMask;
            if ((canonical(s, type) & ~kQualMask) != wanted && type_without_noexcept(s, canonical(s, type) & ~kQualMask) != wanted) continue;
            if (matching == 0 || p->decls.data[x].init != 0) matching = x;  // (of one declared again, the one with the body)
                }
    }
    if (matching == 0 && templates) {
        // (A template's specialization, of a namespace's or a static one of a class: a pointer to a member is not followed.)
        u32 fn = 0;
        u32 made = 0;
        if (member || !template_function_for(s, decl, inst, type_pointer(s, canonical(s, target) & ~kQualMask), &fn, &made, one.type)) return false;
        *out = {};
        out->kind = ArgKind::Value;
        out->reserved = kArgFunction;
        out->type = type_pointer(s, canonical(s, decl_type(s, fn, made)) & ~kQualMask);
        out->value = (u64{made} << 32) | fn;
        return true;
    }
    if (matching == 0) {
        // (None of that type: the arguments do not fit, which is an answer.)
        *out = {};
        out->kind = ArgKind::Dependent;
        out->value = static_cast<u64>(Why::Substitution);
        return false;
    }
    if (member) return member_function_arg(s, matching, inst, out);
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgFunction;
    out->type = type_pointer(s, canonical(s, target) & ~kQualMask);
    out->value = (u64{inst} << 32) | matching;
    return true;
}

// A pointer to the conversion function `decl`, whose type has no result of its own: it gives what
// the function converts to.
static bool conversion_member_arg(Sema* s, u32 decl, u32 inst, TArg* out) {
    if (s->p->decls.data[decl].kind != DeclKind::Function || !member_function_arg(s, decl, inst, out)) return false;
    const QualType to = conversion_target(s, decl, inst);
    const Type pointer = canonical_type(s, out->type);
    const Type function = canonical_type(s, pointer.a);
    if (to == 0 || is_unresolved(s, to) || function.kind != TypeKind::Function) return false;
    out->type = type_member_pointer(s, type_function(s, to, nullptr, 0, function.flags), pointer.b);
    return true;
}

bool function_address_arg(Sema* s, u32 node, Env env, TArg* out, u32 depth) { return function_address_to(s, node, env, 0, out, depth); }

bool function_address_to(Sema* s, u32 node, Env env, QualType target, TArg* out, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 8) return false;
    bool address_of = false;
    for (u32 steps = 0; steps < 4; ++steps) {
        const Node& at = p->nodes.data[node];
        bool around = (at.kind == NodeKind::Paren || (at.kind == NodeKind::Unary && static_cast<Tok>(at.op) == Tok::Amp)) && at.first != 0;
        if (!around) break;
        if (at.kind == NodeKind::Unary) address_of = true;
        node = at.first;
    }
    const Node n = p->nodes.data[node];
    if (n.kind != NodeKind::Name) return false;
    Eval e = {s, env, Why::None, nullptr, 0};
    u32 decl = 0;
    u32 inst = 0;
    bool conversion = false;
    if (address_of && operator_member_named(s, n, env, &decl, &inst, &conversion)) {
        // ("&C::operator T" names one function of its several.)
        if (conversion) return conversion_member_arg(s, decl, inst, out);
    } else if (!resolve_name(&e, n, &decl, &inst) || decl == 0) {
        // (A member of a class that is no template, named in that class's own body before it
        // is complete, "&UStruct::SuperStruct": the one the parser found.)
        u32 found = n.ref;
        if (found == 0 && n.extra != 0 && n.extra < n.tok && tok_is(s, n.tok - 1, Tok::ColonColon)) {
            // (Looked up in the class the qualifier names, in its own scope.)
            QualType qualifier = 0;
            bool is_namespace = false;
            Why why = Why::None;
            const PpToken& name = tok_at(s, n.tok);
            if (read_qualifier(s, n.extra, n.tok - 1, env, &qualifier, &is_namespace, &why) && qualifier != 0 && !is_unresolved(s, qualifier) &&
                canonical_type(s, qualifier).kind == TypeKind::Record && name.kind == Tok::Identifier) {
                u32 def = tag_definition(s, canonical_type(s, qualifier).a);
                u32 scope = def != 0 ? p->decls.data[def].own_scope : 0;
                const u32* named = scope != 0 ? p->names.find((u64{scope} << 32) | name.ident) : nullptr;
                if (named != nullptr) found = *named;
            }
        }
        if (found == 0 || p->decls.data[found].kind != DeclKind::Field || decl_is_dependent(s, found)) return false;
        decl = found;
        inst = 0;
    }
    // ("&D::m" where D has "using Base::m;": the base's member.)
    base_members_of_using(s, &decl, &inst);
    through_template_using(s, qualified_tok(n), &decl, &inst);
    if (p->decls.data[decl].kind == DeclKind::FunctionTemplate && target == 0 && !tok_is(s, n.tok + 1, Tok::Less)) {
        // (A function template named with no arguments, beside a function of that name: the
        // function, as nothing could deduce the template's arguments, [temp.deduct.funcaddr].)
        const u32* latest = p->names.find((u64{p->decls.data[decl].scope} << 32) | p->decls.data[decl].name);
        u32 plain = 0;
        for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 32; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& other = p->decls.data[x];
            if (other.scope != p->decls.data[decl].scope || other.name != p->decls.data[decl].name || other.kind != DeclKind::Function) continue;
            if (other.flags & (kDeclTemplated | kDeclSpecialization)) continue;
            if (plain == 0) plain = x;
        }
        if (plain == 0) return false;
        decl = plain;
    }
    const Decl& d = p->decls.data[decl];
    if (d.kind == DeclKind::Field && address_of && n.extra != 0 && n.extra != n.tok) {
        // "&C::m" of a data member: its offset in its class, and a pointer to a member of that
        // class. (Of a class with no virtual base: its pointer is that number.)
        u32 owner = p->scopes.data[d.scope].owner;
        if (owner == 0) return false;
        bool outside = false;
        u32 owner_instance = owner_inst(s, decl, inst, &outside);
        if (outside) return false;
        QualType cls = type_record(s, tag_key(s, owner), owner_instance);
        Why why = Why::None;
        const RecordLayout* layout = sema_type_layout(s, cls, &why);
        if (layout == nullptr || layout->vbase_count != 0) return false;
        i64 offset = -1;
        for (u32 i = 0; i < layout->field_count; ++i) {
            if (s->field_decls.data[layout->first_field + i] == decl) offset = static_cast<i64>(s->field_offsets.data[layout->first_field + i] / 8);
        }
        // (Of a member of an unnamed union or struct, "&FProperty::NextRef" of "union {
        // FProperty* NextRef; ... };": its place in the named class around it, which the
        // pointer is a member of.)
        for (u32 hops = 0; offset >= 0 && p->decls.data[owner].kind == DeclKind::Class && p->decls.data[owner].name == 0; ++hops) {
            u32 outer = p->scopes.data[p->decls.data[owner].scope].owner;
            if (hops == 8 || outer == 0) return false;
            cls = type_record(s, tag_key(s, outer), owner_instance);
            layout = sema_type_layout(s, cls, &why);
            if (layout == nullptr || layout->vbase_count != 0) return false;
            i64 at = -1;
            for (u32 i = 0; i < layout->field_count; ++i) {
                if (s->field_decls.data[layout->first_field + i] == owner) at = static_cast<i64>(s->field_offsets.data[layout->first_field + i] / 8);
            }
            offset = at < 0 ? -1 : offset + at;
            owner = outer;
        }
        QualType field_type = decl_type(s, decl, owner_instance);
        if (offset < 0 || field_type == 0 || is_unresolved(s, field_type)) return false;
        *out = {};
        out->kind = ArgKind::Value;
        out->reserved = kArgMember;
        out->type = type_member_pointer(s, canonical(s, field_type), canonical(s, cls) & ~kQualMask);
        out->value = static_cast<u64>(offset);
        return true;
    }
    // (A namespace's using-declaration stands for what it names, and what goes by the name beside it.)
    const u32 one_brought = brought_function(p, decl);
    const bool brought = one_brought != 0 && p->decls.data[one_brought].kind == DeclKind::Function;
    // ("f<A>" names a template's, whatever goes by the name beside it.)
    const bool written_args = tok_is(s, n.tok + 1, Tok::Less) && skip_template_args(s, n.tok + 1) != 0;
    if (brought || (!written_args && d.kind == DeclKind::Function && !(d.flags & kDeclSpecialization) && (p->scopes.data[d.scope].kind != ScopeKind::Class || is_static_member(s, decl)))) {
        // "&T::Create" of a static member function, found through a parameter's class
        // ("Helper<F*, &T::Create>"): its address, where it is the only one of that name.
        const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
        if (target != 0 && canonical_type(s, target).kind == TypeKind::Function) {
            // (Given to a pointer to a function of `target`'s type: the one of that type, of
            // those of that name. "Check<void (*)(A&), &T::Free>" of overloaded Frees.)
            u32 matching = 0;
            u32 heads[kMostNamespaces] = {};
            const u32 head_count = function_chains(s, decl, qualified_tok(n), heads);
            if (head_count == 0) return false;
            for (u32 h = 0, steps = 0; h < head_count; ++h) {
                const u32 scope = p->decls.data[heads[h]].scope;
                for (u32 x = heads[h]; x != 0; x = p->decls.data[x].prev_named) {
                    if (p->decls.data[x].scope != scope || p->decls.data[x].kind == DeclKind::UsingDecl) continue;
                    if (++steps > 16 || p->decls.data[x].kind != DeclKind::Function || (p->decls.data[x].flags & (kDeclTemplated | kDeclSpecialization))) return false;
                    if (p->scopes.data[scope].kind == ScopeKind::Class && !is_static_member(s, x)) return false;
                    QualType type = decl_type(s, x, inst);
                    if (type == 0 || is_unresolved(s, type)) return false;
                    if ((canonical(s, type) & ~kQualMask) != (canonical(s, target) & ~kQualMask)) continue;
                    if (matching == 0 || p->decls.data[x].init != 0) matching = x;  // (of one declared again, the one with the body)
                }
            }
            if (matching == 0) {
                // (None of that type: the arguments do not fit, which is an answer.)
                *out = {};
                out->kind = ArgKind::Dependent;
                out->value = static_cast<u64>(Why::Substitution);
                return false;
            }
            *out = {};
            out->kind = ArgKind::Value;
            out->reserved = kArgFunction;
            out->type = type_pointer(s, canonical(s, decl_type(s, matching, inst)) & ~kQualMask);
            out->value = (u64{inst} << 32) | matching;
            return true;
        }
        // (Which of several is meant only a type says: those of an inline namespace or a using-declaration beside it too.)
        if (brought) {
            u32 all[kMostNamespaces] = {};
            const u32 all_count = function_chains(s, decl, qualified_tok(n), all);
            u32 only = 0;
            u32 functions = 0;
            for (u32 h = 0; h < all_count; ++h) {
                for (u32 x = all[h]; x != 0 && functions < 2; x = p->decls.data[x].prev_named) {
                    if (p->decls.data[x].scope != p->decls.data[all[h]].scope || p->decls.data[x].kind == DeclKind::UsingDecl) continue;
                    only = x;
                    ++functions;
                }
            }
            if (functions != 1 || p->decls.data[only].kind != DeclKind::Function || (p->decls.data[only].flags & (kDeclTemplated | kDeclSpecialization))) return false;
            const QualType type = decl_type(s, only, 0);
            if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Function) return false;
            *out = {};
            out->kind = ArgKind::Value;
            out->reserved = kArgFunction;
            out->type = type_pointer(s, canonical(s, type) & ~kQualMask);
            out->value = only;
            return true;
        }
        u32 all[kMostNamespaces] = {};
        const u32 all_count = p->scopes.data[d.scope].kind == ScopeKind::Namespace ? function_chains(s, decl, qualified_tok(n), all) : 0;
        for (u32 h = 0; h < all_count; ++h) {
            const u32 scope = p->decls.data[all[h]].scope;
            for (u32 x = all[h], steps = 0; scope != d.scope && x != 0 && steps < 16; x = p->decls.data[x].prev_named, ++steps) {
                if (p->decls.data[x].scope != scope || p->decls.data[x].kind != DeclKind::Function || (p->decls.data[x].flags & kDeclTemplated)) continue;
                const QualType other = decl_type(s, x, inst);
                if (other == 0 || is_unresolved(s, other) || canonical(s, other) != canonical(s, decl_type(s, decl, inst))) return false;
            }
        }
        QualType type = decl_type(s, decl, inst);
        if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Function) return false;
        for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0; x = p->decls.data[x].prev_named) {
            const Decl& other = p->decls.data[x];
            if (x == decl || other.scope != d.scope) continue;
            // (A function template of that name, "template <bool> static const char*
            // MiniParse(...)" beside protobuf's MiniParse: nothing it could be deduced from, so
            // no candidate, [temp.deduct.funcaddr].)
            if (other.kind == DeclKind::FunctionTemplate && !(d.flags & kDeclTemplated)) continue;
            if (++steps > 16 || other.kind != DeclKind::Function) return false;
            // (Declared again, with the same type, is the same function.)
            QualType again = decl_type(s, x, inst);
            if (again == 0 || is_unresolved(s, again) || canonical(s, again) != canonical(s, type)) return false;
        }
        *out = {};
        out->kind = ArgKind::Value;
        out->reserved = kArgFunction;
        out->type = type_pointer(s, canonical(s, type) & ~kQualMask);
        out->value = (u64{inst} << 32) | decl;
        return true;
    }
    if (!written_args && d.kind == DeclKind::Function && address_of && n.extra != 0 && n.extra != n.tok && p->scopes.data[d.scope].kind == ScopeKind::Class &&
        !(d.flags & (kDeclTemplated | kDeclSpecialization)) && !is_static_member(s, decl)) {
        // "&C::f" of a member function that is not virtual, the only one of that name in its
        // class, of a class with one line of bases: a pointer to it is the function's address.
        // (Or, given to a pointer to a member function of `target`'s type, the one of that
        // type: "Helper<void (T::*)(const FResetParams&), &T::Reset>" of overloaded Resets.)
        const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
        if (target != 0 && canonical_type(s, target).kind == TypeKind::Function) {
            u32 matching = 0;
            for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0; x = p->decls.data[x].prev_named) {
                if (p->decls.data[x].scope != d.scope) continue;
                if (++steps > 16 || p->decls.data[x].kind != DeclKind::Function || (p->decls.data[x].flags & kDeclTemplated)) return false;
                QualType type = decl_type(s, x, inst);
                if (type == 0 || is_unresolved(s, type)) return false;
                if ((canonical(s, type) & ~kQualMask) != (canonical(s, target) & ~kQualMask)) continue;
                if (matching == 0 || p->decls.data[x].init != 0) matching = x;  // (of one declared again, the one with the body)
            }
            if (matching == 0) {
                // (None of that type: the arguments do not fit, which is an answer.)
                *out = {};
                out->kind = ArgKind::Dependent;
                out->value = static_cast<u64>(Why::Substitution);
                return false;
            }
            decl = matching;
        }
        for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && target == 0; x = p->decls.data[x].prev_named) {
            if (x == decl || p->decls.data[x].scope != d.scope) continue;
            if (++steps > 8 || p->decls.data[x].kind != DeclKind::Function) return false;
            // (Declared again, with the same type, is the same function.)
            QualType again = decl_type(s, x, inst);
            QualType type = decl_type(s, decl, inst);
            if (again == 0 || type == 0 || is_unresolved(s, again) || is_unresolved(s, type) || canonical(s, again) != canonical(s, type)) return false;
        }
        return member_function_arg(s, decl, inst, out);
    }
    if ((d.kind == DeclKind::FunctionTemplate || (written_args && d.kind == DeclKind::Function && !(d.flags & kDeclTemplated))) && (written_args || (target != 0 && !tok_is(s, n.tok + 1, Tok::Less)))) {
        // "f<A>": the function of the instance the arguments make. Of the templates of that name
        // ("requires A" one, "requires B" another), the one that takes the arguments; one
        // declared again gives a function of the same type, the same function.
        const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
        Temp temp = temp_begin(&s->scratch);
        Array<TArg> written = {};
        written.init(&s->scratch, 8);
        Why why = Why::None;
        bool ok = !written_args || read_template_args(s, n.tok + 1, env, &written, &why);
        for (u32 i = 0; ok && i < written.count; ++i) ok = !arg_is_dependent(s, written.data[i]);
        // (Given to a pointer to a function of `target`'s type: deduced from that too.)
        Expr to = {};
        to.type = target;
        u32 made = 0;
        u32 fn = 0;
        QualType made_type = 0;
        u32 steps = 0;
        const bool ordered = ok && !written_args && p->scopes.data[d.scope].kind == ScopeKind::Namespace && !is_unresolved(s, target) &&
                             template_function_for(s, decl, inst, canonical(s, target) & ~kQualMask, &fn, &made);
        for (u32 x = ordered ? 0 : latest != nullptr ? *latest : decl; ok && x != 0; x = latest != nullptr ? p->decls.data[x].prev_named : 0) {
            if (p->decls.data[x].scope != d.scope) continue;
            // (One found by its template; and with arguments written, "f<A>", one that is no template's has no part.)
            if (p->decls.data[x].kind == DeclKind::Function && (written_args || (p->decls.data[x].flags & kDeclSpecialization))) continue;
            if (p->decls.data[x].kind != DeclKind::FunctionTemplate || ++steps > 16) {
                ok = false;
                break;
            }
            u32 one = 0;
            int r = deduce_call(s, x, inst, written.data, written.count, target != 0 ? &to : nullptr, kDeduceAddress, &one);
            if (r < 0) ok = false;
            u32 target_fn = p->decls.data[x].target;
            if (r != 1 || !ok || target_fn == 0) continue;
            QualType type = decl_type(s, target_fn, one);
            if (type == 0 || is_unresolved(s, type)) {
                ok = false;
                break;
            }
            type = canonical(s, type) & ~kQualMask;
            // (Two functions: not chosen here. Two with bodies are two templates, one perhaps
            // more constrained than the other.)
            if (made != 0 && (type != made_type || (p->decls.data[fn].init != 0 && p->decls.data[target_fn].init != 0))) ok = false;
            // (Of one declared again, the declaration with the body.)
            if (made == 0 || p->decls.data[fn].init == 0) {
                made = one;
                fn = target_fn;
                made_type = type;
            }
        }
        temp_end(temp);
        if (!ok || fn == 0 || (made == 0 && !ordered)) return false;
        QualType type = decl_type(s, fn, made);
        if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Function) return false;
        if (p->scopes.data[p->decls.data[fn].scope].kind == ScopeKind::Class && !is_static_member(s, fn)) {
            // A member function template's instance, "&Q::Pop<T>" with the class named: a pointer
            // to that member function, which is its address (of a class with one line of bases).
            if (!address_of || n.extra == 0 || n.extra == n.tok) return false;
            u32 owner = p->scopes.data[p->decls.data[fn].scope].owner;
            if (owner == 0) return false;
            bool outside = false;
            u32 owner_instance = owner_inst(s, fn, made, &outside);
            if (outside) return false;
            QualType cls = type_record(s, tag_key(s, owner), owner_instance);
            QualType pointer = type_member_pointer(s, canonical(s, type) & ~kQualMask, canonical(s, cls) & ~kQualMask);
            u64 size = 0;
            u32 align = 0;
            Why size_why = Why::None;
            if (!sema_size_align(s, pointer, &size, &align, &size_why) || size != 8) return false;
            *out = {};
            out->kind = ArgKind::Value;
            out->reserved = kArgFunction;
            out->type = pointer;
            out->value = (u64{made} << 32) | fn;
            return true;
        }
        *out = {};
        out->kind = ArgKind::Value;
        out->reserved = kArgFunction;
        out->type = type_pointer(s, canonical(s, type) & ~kQualMask);
        out->value = (u64{made} << 32) | fn;
        return true;
    }
    if (d.kind == DeclKind::Var && d.init != 0) {
        // A constant that is a function's address, "inline static constexpr F* Value = &f<T>;":
        // what its initializer names, in its own instance.
        QualType type = decl_type(s, decl, inst);
        if (type == 0 || is_unresolved(s, type)) return false;
        const Type pt = canonical_type(s, type);
        // (Or a member function's, "constexpr static void (S::*Function)() = &S::Put;".)
        if ((pt.kind != TypeKind::Pointer && pt.kind != TypeKind::MemberPointer) || canonical_type(s, pt.a).kind != TypeKind::Function) return false;
        if (p->nodes.data[d.init].kind == NodeKind::InitList) return false;
        if (!function_address_to(s, d.init, Env{inst, decl}, canonical(s, pt.a) & ~kQualMask, out, depth + 1)) return false;
        // (The variable's type: "int (D::*f)() = &B::g" holds B's function as a pointer into D.)
        if (pt.kind == TypeKind::MemberPointer && out->kind == ArgKind::Value && out->reserved == kArgFunction) out->type = canonical(s, type) & ~kQualMask;
        return true;
    }
    return false;
}

bool eval_floating_node(Sema* s, u32 node, Env env, double* out) {
    Eval e = {s, env, Why::None, nullptr, 0};
    Value v = {};
    if (!eval(&e, node, &v, 0) || v.object != 0 || v.width == 0) return false;
    *out = number_double(s, v);
    return true;
}

bool decl_floating(Sema* s, u32 decl, u32 inst, double* out) {
    Value v = {};
    Why why = Why::None;
    if (!decl_value_any(s, decl, inst, &v, &why) || v.object != 0 || v.width == 0) return false;
    *out = number_double(s, v);
    return true;
}

bool decl_value(Sema* s, u32 decl, u32 inst, Value* out, Why* why) {
    if (!decl_value_any(s, decl, inst, out, why)) return false;
    if (!own_kind(s, *out)) return true;
    *why = Why::Constant;  // (see eval_node)
    return false;
}

bool decl_value_any(Sema* s, u32 decl, u32 inst, Value* out, Why* why) {
    switch (s->p->decls.data[decl].kind) {
        case DeclKind::Enumerator: return enumerator_value(s, decl, inst, out, why);
        case DeclKind::Var: return variable_value(s, decl, inst, out, why);
        default:
            *why = Why::Constant;
            return false;
    }
}

bool character_value(Sema* s, u32 tok, Value* out) { return eval_char(s, tok, out); }

bool string_arg_unit(Sema* s, const TArg& arg, u32 index, u64* out) {
    Eval e = {};
    e.s = s;
    u64 length = 0;
    const Value* units = block_slots(&e, static_cast<u32>(arg.value), &length);
    if (units == nullptr || index >= length) return false;
    *out = units[index].bits;
    return true;
}

bool string_arg(Sema* s, const Node& n, Env env, bool suffixed, TArg* out) {
    if (n.kind != NodeKind::String) return false;
    Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, 4096);
    Eval e = {s, env, Why::None, nullptr, 0, &own};
    e.without_suffix = suffixed;
    Value v = {};
    // (Kept among the constants' objects already, as a string is.)
    bool ok = eval_string(&e, n, &v, 0) && (v.object & kValuePersist);
    u64 length = 0;
    ok = ok && block_slots(&e, v.object, &length) != nullptr;
    // (Of the element its prefix says, as string_type has it: L"..." of wchar_t.)
    Builtin element = Builtin::Char;
    for (u32 t = n.tok; t < n.extra; ++t) {
        switch (tok_at(s, t).kind) {
            case Tok::WideStringLiteral: element = Builtin::WChar; break;
            case Tok::Utf8StringLiteral: element = Builtin::Char8; break;
            case Tok::Utf16StringLiteral: element = Builtin::Char16; break;
            case Tok::Utf32StringLiteral: element = Builtin::Char32; break;
            default: break;
        }
    }
    QualType type = ok ? type_array(s, type_builtin(s, element) | kQualConst, length, false) : 0;
    u32 at = ok ? v.object : 0;
    temp_end(temp);
    if (at == 0) return false;
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgObject;
    out->type = type;
    out->value = at;
    return true;
}

bool object_value_arg(Sema* s, u32 node, Env env, TArg* out) {
    Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, 4096);
    Eval e = {s, env, Why::None, nullptr, 0, &own};
    Value v = {};
    bool ok = eval(&e, node, &v, 0) && v.object != 0 && v.type != 0 && is_record_value(s, v) && keep_result(&e, &v, ~0u) && v.bits == 0;
    temp_end(temp);
    if (!ok) return false;
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgObject;
    out->type = canonical(s, v.type) & ~kQualMask;
    out->value = v.object;
    return true;
}

// Whether the lambda `lambda` names a parameter of a template it is written in (not one of its own, "[]<class T>").
// *known: every one it names is bound in instance `inst`, to an argument that depends on nothing.
static bool names_outer_template_param(Sema* s, u32 lambda, u32 inst, bool* known) {
    *known = false;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[lambda];
    u32 body = n.first;
    while (body != 0 && p->nodes.data[body].next != 0) body = p->nodes.data[body].next;
    if (body == 0) return true;
    const u32 end = skip_group(s, p->nodes.data[body].tok, p->toks.count);
    bool any = false;
    for (u32 tok = n.tok; tok < end && tok < p->tok_ref.count; ++tok) {
        const u32 named = tok_at(s, tok).kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
        if (named == 0) continue;
        const Decl& d = p->decls.data[named];
        const bool param = d.kind == DeclKind::TemplateTypeParam || d.kind == DeclKind::TemplateValueParam || d.kind == DeclKind::TemplateTemplateParam;
        if (!param || d.tok >= n.tok) continue;
        any = true;
        TArg given = {};
        if (inst == 0 || !find_binding(s, inst, named, &given) || given.kind == ArgKind::Pack || arg_is_dependent(s, given)) return true;
    }
    *known = any;
    return any;
}

// The closure `closure` (a kArgObject) as the pointer to a function it converts to, of type
// `pointer` (0: its own function's, "+[] { return 4; }"): a kArgLambda. False if it does not.
bool lambda_pointer_arg(Sema* s, const TArg& closure, QualType pointer, TArg* out) {
    const QualType own = closure_function_type(s, closure.type);
    if (pointer == 0) {
        if (own == 0) return false;
        pointer = type_pointer(s, own);
    } else {
        const Type to = canonical_type(s, pointer);
        if (to.kind != TypeKind::Pointer || canonical_type(s, to.a).kind != TypeKind::Function) return false;
        if (own == 0 ? lambda_generic(s, canonical_type(s, closure.type).a, canonical_type(s, closure.type).d) != 1
                     : (canonical(s, own) & ~kQualMask) != (canonical(s, to.a) & ~kQualMask)) {
            return false;
        }
    }
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgLambda;
    out->type = canonical(s, pointer) & ~kQualMask;
    out->value = u64{closure.type} | (closure.value << 32);
    return true;
}

bool closure_value_arg(Sema* s, u32 node, Env env, TArg* out) {
    const Parser* p = s->p;
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    if (node == 0) return false;
    if (p->nodes.data[node].kind == NodeKind::Unary && static_cast<Tok>(p->nodes.data[node].op) == Tok::Plus) {
        // ("+[] { return 4; }": the pointer it converts to.)
        TArg closure = {};
        return closure_value_arg(s, p->nodes.data[node].first, env, &closure) && closure.reserved == kArgObject && lambda_pointer_arg(s, closure, 0, out);
    }
    const Value nothing = make_value(0, 32, false);
    if (const Node& name = p->nodes.data[node]; name.kind == NodeKind::Name && name.ref != 0) {
        // (A parameter that is one, or a constexpr variable that holds one: that closure.)
        const DeclKind kind = p->decls.data[name.ref].kind;
        TArg given = {};
        if (kind == DeclKind::TemplateValueParam && name.extra == name.tok && find_binding(s, env.inst, name.ref, &given) && given.kind == ArgKind::Value &&
            (given.reserved == kArgLambda || (given.reserved == kArgObject && canonical_type(s, given.type).kind == TypeKind::Closure))) {
            *out = given;
            return true;
        }
        if (kind != DeclKind::Var || !(has_specifier(s, name.ref, Kw::constexpr_))) return false;
        u32 decl = 0;
        u32 inst = 0;
        if (p->decls.data[name.ref].flags & kDeclLocal) {
            decl = name.ref;
            inst = env.inst;
        } else if (!resolve_name_node(s, node, env, &decl, &inst)) {
            return false;
        }
        QualType held = expr_decl_type(s, decl, inst);
        if (held != 0 && is_unresolved(s, held) && (p->decls.data[decl].flags & kDeclLocal)) {
            // (A local of a template's instance: the lambda it is initialized with, as callee_closure has it.)
            u32 init = p->decls.data[decl].init;
            while (init != 0 && p->nodes.data[init].kind == NodeKind::Paren) init = p->nodes.data[init].first;
            if (init != 0 && p->nodes.data[init].kind == NodeKind::Lambda) held = type_closure(s, init, inst);
        }
        const Type c = held != 0 && !is_unresolved(s, held) ? canonical_type(s, held) : Type{};
        if (c.kind != TypeKind::Closure || !lambda_captures_nothing(s, c.a)) return false;
        *out = {};
        out->kind = ArgKind::Value;
        out->reserved = kArgObject;
        out->type = canonical(s, held) & ~kQualMask;
        out->value = persist_block(s, out->type, &nothing, 1);
        if (s->argument_lambdas.find(c.a) == nullptr) s->argument_lambdas.put(c.a, kLambdaOfVariable);
        return true;
    }
    if (p->nodes.data[node].kind != NodeKind::Lambda || env.of == 0 || !lambda_captures_nothing(s, node)) return false;
    u32 fn = env.of;
    while (fn != 0 && p->decls.data[fn].kind != DeclKind::Function) fn = p->decls.data[fn].parent;
    // (One that names a template's parameters is another lambda in each instance.)
    bool known = false;
    if (names_outer_template_param(s, node, env.inst, &known) && !known) return false;
    const u32 inst = known ? env.inst : 0;
    if (s->lambda_functions.find(node) == nullptr) s->lambda_functions.put(node, fn != 0 ? fn : env.of);
    const QualType type = type_closure(s, node, inst);
    type_argument_lambda(s, node, Env{inst, env.of});
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgObject;
    out->type = type;
    out->value = persist_block(s, type, &nothing, 1);
    s->argument_lambdas.put(node, kLambdaWrittenThere);
    return true;
}

bool empty_object_arg(Sema* s, QualType record, TArg* out) {
    if (record == 0 || is_unresolved(s, record)) return false;
    const Type rc = canonical_type(s, record);
    if (rc.kind != TypeKind::Record) return false;
    // (A class that holds nothing: copying an object of it reads no memory, so any one is the
    // same constant, "E g; W<g>".)
    Why layout_why = Why::None;
    const RecordLayout* layout = layout_of(s, rc.a, rc.d, &layout_why);
    if (layout == nullptr || !(layout->flags & kLayoutEmpty)) return false;
    Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, 4096);
    Eval e = {s, Env{}, Why::None, nullptr, 0, &own};
    Value object = {};
    bool ok = construct(&e, record, nullptr, nullptr, 0, &object, 0) && keep_result(&e, &object, ~0u);
    temp_end(temp);
    if (!ok) return false;
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgObject;
    out->type = canonical(s, record) & ~kQualMask;
    out->value = object.object;
    return true;
}

bool braced_object_arg(Sema* s, QualType record, const TArg& in, TArg* out) {
    const Parser* p = s->p;
    if (in.reserved != kArgBraced || record == 0 || is_unresolved(s, record) || canonical_type(s, record).kind != TypeKind::Record) return false;
    u32 node = static_cast<u32>(in.value);
    u32 inst = static_cast<u32>(in.value >> 32);
    if (p->nodes.data[node].kind != NodeKind::InitList) return false;
    constexpr u32 kMaxElements = 8;
    Value args[kMaxElements] = {};
    Expr typed[kMaxElements] = {};
    u32 argc = 0;
    Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, 4096);
    Eval e = {s, Env{inst, 0}, Why::None, nullptr, 0, &own};
    bool ok = true;
    Value object = {};
    // (An aggregate: its members from the list as a declaration's would, with designators, lists
    // of their own and braces left out.)
    bool aggregate = plain_aggregate(s, record);
    if (aggregate) {
        ok = aggregate_object(&e, record, node, p->nodes.data[node].first, &object, 0) && keep_result(&e, &object, ~0u);
    }
    for (u32 c = p->nodes.data[node].first; !aggregate && c != 0 && ok; c = p->nodes.data[c].next) {
        NodeKind kind = p->nodes.data[c].kind;
        if (argc == kMaxElements || kind == NodeKind::Designator || kind == NodeKind::InitList || kind == NodeKind::Pack) {
            ok = false;
            break;
        }
        ok = eval(&e, c, &args[argc], 0) && args[argc].object == 0;
        typed[argc].type = args[argc].type != 0 ? args[argc].type : type_builtin(s, Builtin::Int);
        typed[argc].category = kPrvalue;
        ++argc;
    }
    if (!aggregate) ok = ok && construct(&e, record, argc != 0 ? args : nullptr, argc != 0 ? typed : nullptr, argc, &object, 0) && keep_result(&e, &object, ~0u);
    temp_end(temp);
    if (!ok) return false;
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgObject;
    out->type = canonical(s, record) & ~kQualMask;
    out->value = object.object;
    return true;
}

bool object_arg(Sema* s, QualType record, const TArg& in, TArg* out) {
    // (An object, or a number the class's constructor takes: "B<42>" for "template <A a>".)
    if ((in.reserved != kArgObject && in.reserved != 0 && in.reserved != kArgFloating) || in.kind != ArgKind::Value || record == 0 || is_unresolved(s, record) || canonical_type(s, record).kind != TypeKind::Record) return false;
    Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, 4096);
    Eval e = {s, Env{}, Why::None, nullptr, 0, &own};
    Value arg = value_of_arg(s, in);
    Expr typed = {};
    typed.type = in.type != 0 ? in.type : type_builtin(s, Builtin::Int);
    // (One of the class itself is the object: no copy of it.)
    typed.category = in.reserved == kArgObject && (canonical(s, typed.type) & ~kQualMask) != (canonical(s, record) & ~kQualMask) ? kLvalue : kPrvalue;
    Value object = {};
    bool ok = construct(&e, record, &arg, &typed, 1, &object, 0) && keep_result(&e, &object, ~0u);
    temp_end(temp);
    if (!ok) return false;
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgObject;
    out->type = canonical(s, record) & ~kQualMask;
    out->value = object.object;
    return true;
}

namespace {

// Where the pointers write_object meets that are not null go: a pointer into a string literal's
// characters, kept as the characters and the element pointed at. Null where only bytes are
// written.
struct PointerSink {
    const Cells* cells;     // the cells of the evaluation the object was made in
    Arena* keep;            // where the characters are copied
    ConstString* strings;
    u32 cap;
    u32 count;
};

// The characters of the block a pointer `v` points into, where that block is a string literal's
// (every slot a character of one type): put in `sink`, at `offset`. False otherwise.
bool sink_string(Sema* s, PointerSink* sink, const Value& v, u64 offset) {
    if (sink == nullptr || sink->count == sink->cap) return false;
    const Value* block = nullptr;
    u64 length = 0;
    if (v.object & kValuePersist) {
        u32 base = (v.object & ~kValuePersist) - 1;
        if (base >= s->const_cells.count) return false;
        length = s->const_cells.data[base].bits;
        block = s->const_cells.data + base + 1;
    } else {
        if (sink->cells == nullptr || v.object > sink->cells->count) return false;
        length = sink->cells->data[v.object - 1].bits;
        block = sink->cells->data + v.object;
    }
    if (length == 0 || length > (1u << 20) || v.bits > length) return false;
    QualType unit_type = block[0].type;
    if (unit_type == 0 || canonical_type(s, unit_type).kind != TypeKind::Builtin) return false;
    Builtin b = canonical_type(s, unit_type).builtin;
    u32 unit = b == Builtin::Char || b == Builtin::SChar || b == Builtin::UChar || b == Builtin::Char8 ? 1u : b == Builtin::WChar || b == Builtin::Char16 ? 2u : b == Builtin::Char32 ? 4u : 0u;
    if (unit == 0) return false;
    for (u64 i = 0; i < length; ++i) {
        if (block[i].object != 0 || block[i].type == 0 || canonical(s, block[i].type) != canonical(s, unit_type)) return false;
    }
    // (A string ends with a zero.)
    if (block[length - 1].bits != 0) return false;
    u8* chars = static_cast<u8*>(arena_push(sink->keep, length * unit, 1));
    for (u64 i = 0; i < length; ++i) {
        for (u32 k = 0; k < unit; ++k) chars[i * unit + k] = static_cast<u8>(block[i].bits >> (8 * k));
    }
    ConstString& out = sink->strings[sink->count++];
    out.at = offset;
    out.element = v.bits;
    out.unit = unit;
    out.bytes = Str{reinterpret_cast<const char*>(chars), length * unit};
    return true;
}

// A pointer `v` into the storage of an array variable (persist_variable_block), at an element:
// put in `sink` at `offset` as that variable's address and the element's byte offset. False if
// it is no such pointer.
bool sink_variable(Sema* s, PointerSink* sink, const Value& v, QualType to, u64 offset) {
    if (sink == nullptr || sink->count == sink->cap || !(v.object & kValuePersist)) return false;
    u32 base = (v.object & ~kValuePersist) - 1;
    if (base >= s->const_cells.count) return false;
    const Value head = s->const_cells.data[base];
    if (head.width != kHeadVariable || head.object == 0 || head.type == 0 || is_unresolved(s, head.type)) return false;
    const Type array = canonical_type(s, head.type);
    if (head.bits == 0) {
        // (Another variable's address, or a member's in it, `bits` bytes on: variable_address.
        // Given to a pointer to a base of the class it points at, that base's.)
        u64 bytes = v.bits;
        Why why = Why::None;
        if (v.bits >= kLostPlace) return false;
        // (An array named whole, opaque_array_name: its first element.)
        bool whole = v.type != 0 && !is_unresolved(s, v.type) && canonical_type(s, v.type).kind == TypeKind::Array;
        if (v.type == 0 || is_unresolved(s, v.type) || (canonical_type(s, v.type).kind != TypeKind::Pointer && !whole) || canonical_type(s, to).kind != TypeKind::Pointer) return false;
        QualType from_class = canonical(s, canonical_type(s, v.type).a) & ~kQualMask;
        QualType to_class = canonical(s, canonical_type(s, to).a) & ~kQualMask;
        if (from_class != to_class && canonical_type(s, from_class).kind == TypeKind::Record && canonical_type(s, to_class).kind == TypeKind::Record) {
            const RecordLayout* derived = sema_type_layout(s, from_class, &why);
            const RecordLayout* to_layout = sema_type_layout(s, to_class, &why);
            u64 base_at = 0;
            if (derived == nullptr || to_layout == nullptr || !plain_base_offset(s, derived, to_layout, &base_at, 0)) return false;
            bytes += base_at;
        }
        ConstString& made = sink->strings[sink->count++];
        made = {};
        made.at = offset;
        made.variable = head.object;
        made.element = bytes;
        made.unit = 1;
        return true;
    }
    if (array.kind != TypeKind::Array || is_unresolved(s, array.a)) return false;
    u32 each = slot_count(s, array.a, 0);
    u64 element_size = 0;
    u32 element_align = 0;
    Why why = Why::None;
    if (each == 0 || v.bits / each > array.b || !sema_size_align(s, array.a, &element_size, &element_align, &why)) return false;
    u64 inside = 0;  // (of an element's member)
    if (v.bits % each != 0 && (v.type == 0 || is_unresolved(s, v.type) || canonical_type(s, v.type).kind != TypeKind::Pointer ||
                               !byte_at_slot(s, array.a, v.bits % each, canonical(s, canonical_type(s, v.type).a) & ~kQualMask, &inside, 0))) {
        return false;
    }
    ConstString& made = sink->strings[sink->count++];
    made = {};
    made.at = offset;
    made.variable = head.object;
    made.element = (v.bits / each) * element_size + inside;
    made.unit = 1;
    return true;
}

bool write_object_in(Sema* s, QualType t, const Value* slots, u32 length, u32* at, u8* out, u64 size, u64 offset, u32 depth, PointerSink* sink, bool as_base);

// The bytes of an object of type `t` at `offset` in `out`, from its slots from *at on.
bool write_object(Sema* s, QualType t, const Value* slots, u32 length, u32* at, u8* out, u64 size, u64 offset, u32 depth, PointerSink* sink) {
    return write_object_in(s, t, slots, length, at, out, size, offset, depth, sink, false);
}

// (`as_base`: a base's part of an object, whose tables of virtual functions are the whole
// object's.)
bool write_object_in(Sema* s, QualType t, const Value* slots, u32 length, u32* at, u8* out, u64 size, u64 offset, u32 depth, PointerSink* sink, bool as_base) {
    if (t == 0 || depth > 16 || is_unresolved(s, t)) return false;
    const Type c = canonical_type(s, t);
    switch (c.kind) {
        case TypeKind::LValueRef:
        case TypeKind::RValueRef: {
            // A member that is a reference: the address of the variable it is bound to.
            if (*at >= length || offset + 8 > size) return false;
            const Value v = slots[(*at)++];
            return v.object != 0 && sink_variable(s, sink, v, type_pointer(s, c.a), offset);
        }
        case TypeKind::Builtin:
        case TypeKind::Enum:
        case TypeKind::Pointer: {
            u64 bytes = 0;
            u32 align = 0;
            Why why = Why::None;
            if (*at >= length || !sema_size_align(s, t, &bytes, &align, &why) || bytes > 8 || offset + bytes > size) return false;
            const Value v = slots[(*at)++];
            if (c.kind == TypeKind::Pointer && v.object != 0 && bytes == 8 && sink_variable(s, sink, v, t, offset)) return true;  // (a variable's address)
            if (c.kind == TypeKind::Pointer && v.object != 0 && bytes == 8) return sink_string(s, sink, v, offset);  // (its bytes are the address's)
            if (c.kind == TypeKind::Pointer && function_address_value(s, v) && bytes == 8) {
                // A function's address: put in `sink` too, for the module to write.
                if (sink == nullptr || sink->count == sink->cap) return false;
                ConstString& made = sink->strings[sink->count++];
                made = {};
                made.at = offset;
                made.function = static_cast<u32>(v.bits);
                made.function_inst = static_cast<u32>(v.bits >> 32);
                return true;
            }
            if (c.kind == TypeKind::Pointer && (v.object != 0 || v.bits != 0)) return false;  // only a null pointer is bytes alone
            if (is_floating_type(s, t)) {
                // A float's four bytes, or a double's eight. (A slot never given a value is zero.)
                if (v.object != 0) return false;
                double d = v.width == 0 ? 0.0 : number_double(s, v);
                u64 bits = 0;
                if (bytes == 4) {
                    float f = static_cast<float>(d);
                    u32 b32 = 0;
                    std::memcpy(&b32, &f, sizeof(b32));
                    bits = b32;
                } else {
                    std::memcpy(&bits, &d, sizeof(bits));
                }
                for (u64 i = 0; i < bytes; ++i) out[offset + i] = static_cast<u8>(bits >> (8 * i));
                return true;
            }
            if (c.kind == TypeKind::Builtin && c.builtin != Builtin::Bool && !builtin_is_integer(c.builtin)) return false;
            if (v.object != 0) return false;
            u64 bits = c.kind == TypeKind::Builtin && c.builtin == Builtin::Bool ? (v.bits != 0 ? 1 : 0) : v.bits;
            if (!v.is_unsigned && v.width == 32) bits = static_cast<u64>(value_signed(v));
            for (u64 i = 0; i < bytes; ++i) out[offset + i] = static_cast<u8>(bits >> (8 * i));
            return true;
        }
        case TypeKind::MemberPointer: {
            // (Of a class with one base at most, whose pointers to members are an offset or an address alone.)
            u64 bytes = 0;
            u32 align = 0;
            Why why = Why::None;
            const bool function = canonical_type(s, c.a).kind == TypeKind::Function;
            if (*at >= length || !sema_size_align(s, t, &bytes, &align, &why) || bytes != (function ? 8u : 4u) || offset + bytes > size) return false;
            Value v = slots[(*at)++];
            if (v.object != 0) return false;
            if (v.width == 0 && v.type == 0) v = null_member_pointer(s, t);
            if (!function) {
                u64 bits = v.bits;
                if (!data_member_value(s, v) || ((canonical(s, v.type) ^ canonical(s, t)) & ~kQualMask) != 0) return false;
                if (bits == kNullDataMember) bits = null_data_member_is_zero(s, t) ? 0 : 0xFFFFFFFFu;
                for (u64 i = 0; i < bytes; ++i) out[offset + i] = static_cast<u8>(bits >> (8 * i));
                return true;
            }
            const u32 member = static_cast<u32>(v.bits);
            const u32 member_inst = static_cast<u32>(v.bits >> 32);
            if (member == 0) return v.bits == 0;
            if (v.type == 0 || ((canonical(s, v.type) ^ canonical(s, t)) & ~kQualMask) != 0 || sink == nullptr || sink->count == sink->cap) return false;
            ConstString& made = sink->strings[sink->count++];
            made = {};
            made.at = offset;
            made.function = member;
            made.function_inst = member_inst;
            made.member = canonical(s, t) & ~kQualMask;
            return true;
        }
        case TypeKind::Vector: {
            u64 each = 0;
            u32 align = 0;
            Why why = Why::None;
            u32 lanes = vector_lanes(s, c);
            if (lanes == 0 || !sema_size_align(s, c.a, &each, &align, &why)) return false;
            for (u32 i = 0; i < lanes; ++i) {
                if (!write_object(s, c.a, slots, length, at, out, size, offset + each * i, depth + 1, sink)) return false;
            }
            return true;
        }
        case TypeKind::Array: {
            u64 each = 0;
            u32 align = 0;
            Why why = Why::None;
            if ((c.flags & kTypeIncomplete) || !sema_size_align(s, c.a, &each, &align, &why)) return false;
            for (u32 i = 0; i < c.b; ++i) {
                if (!write_object(s, c.a, slots, length, at, out, size, offset + each * i, depth + 1, sink)) return false;
            }
            return true;
        }
        case TypeKind::Record: {
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
            if (layout == nullptr || layout->vbase_count != 0 || (layout->flags & kLayoutVbptr)) return false;
            if ((layout->flags & kLayoutPolymorphic) && !as_base) {
                // An object of a class with virtual functions, "Vertex(ConstantInitialized)"
                // of protobuf's default instances: the addresses of its tables, where its
                // constructor puts them, for the module to write. (Its slots hold its bases'
                // and members' values only.)
                if (sink == nullptr) return false;
                Array<VTableAt> tables = {};
                tables.init(&s->scratch);
                if (!sema_vtables(s, layout->decl, layout->inst, &tables) || tables.count == 0) return false;
                for (u32 i = 0; i < tables.count; ++i) {
                    if (sink->count == sink->cap || offset + tables.data[i].offset + 8 > size) return false;
                    ConstString& made = sink->strings[sink->count++];
                    made = {};
                    made.at = offset + tables.data[i].offset;
                    made.element = i;
                    made.table = canonical(s, t) & ~kQualMask;
                }
            }
            if (layout->flags & kLayoutUnion) {
                // The bytes of the member it has; the rest of it is zero.
                if (layout->field_count == 0) {
                    ++*at;
                    return true;
                }
                const u32 told = *at + union_slots(s, layout, 0);
                if (told >= length || slots[told].bits >= layout->field_count) return false;
                const QualType held = member_type(s, layout, s->field_decls.data[layout->first_field + static_cast<u32>(slots[told].bits)]);
                if (held == 0 || !write_object(s, held, slots, told, at, out, size, offset, depth + 1, sink)) return false;
                *at = told + 1;
                return true;
            }
            for (u32 i = 0; i < layout->base_count; ++i) {
                const BasePlace b = s->bases.data[layout->first_base + i];
                if (!write_object_in(s, type_record(s, b.decl, b.inst), slots, length, at, out, size, offset + b.offset, depth + 1, sink, true)) return false;
            }
            if (layout->field_count == 0 && layout->base_count == 0) {
                ++*at;  // (an empty class's one slot)
                return true;
            }
            for (u32 i = 0; i < layout->field_count; ++i) {
                u32 field = s->field_decls.data[layout->first_field + i];
                u64 bit = s->field_offsets.data[layout->first_field + i];
                QualType ft = member_type(s, layout, field);
                if (ft == 0) return false;
                bool is_bit_field = false;
                u32 width = s->p->decls.data[field].kind == DeclKind::Field ? field_bit_width(s, field, layout->inst, &is_bit_field) : 0;
                if (is_bit_field) {
                    // A bit-field: the low `width` bits of its value, at its bit.
                    if (*at >= length || width > 64 || (offset + bit / 8) >= size || offset * 8 + bit + width > size * 8) return false;
                    const Value v = slots[(*at)++];
                    if (v.object != 0) return false;
                    const Type fc = canonical_type(s, ft);
                    u64 bits = fc.kind == TypeKind::Builtin && fc.builtin == Builtin::Bool ? (v.bits != 0 ? 1 : 0) : v.bits;
                    if (!v.is_unsigned && v.width == 32) bits = static_cast<u64>(value_signed(v));
                    u64 first = offset * 8 + bit;
                    for (u32 k = 0; k < width; ++k) {
                        if ((bits >> k) & 1) out[(first + k) / 8] |= static_cast<u8>(1u << ((first + k) % 8));
                    }
                    continue;
                }
                if (bit % 8 != 0) return false;
                if (!write_object(s, ft, slots, length, at, out, size, offset + bit / 8, depth + 1, sink)) return false;
            }
            return true;
        }
        default: return false;
    }
}

}  // namespace

bool direct_initialized(const Sema* s, u32 init) {
    const Node& n = s->p->nodes.data[init];
    if (n.kind == NodeKind::ParenInit || n.kind == NodeKind::MemInit) return true;
    return n.kind == NodeKind::InitList && n.tok != 0 && !tok_is(s, n.tok - 1, Tok::Equal);
}

bool constant_pointer_for_void(Sema* s, u32 node, Env env, QualType to, Value* v) {
    Eval e = {s, env, Why::None, nullptr, 0};
    return move_for_void(&e, node, to, v, 1);
}

bool constant_pointer_address(Sema* s, const Value& v, QualType to, ConstString* out) {
    PointerSink sink = {nullptr, nullptr, out, 1, 0};
    return v.object != 0 && sink_variable(s, &sink, v, to, 0) && sink.count == 1;
}

bool constant_object_bytes(Sema* s, const Value& object, u8* out, u64 size) {
    if (!(object.object & kValuePersist) || object.type == 0 || is_unresolved(s, object.type)) return false;
    u32 base = (object.object & ~kValuePersist) - 1;
    if (base >= s->const_cells.count) return false;
    u32 length = static_cast<u32>(s->const_cells.data[base].bits);
    const Value* slots = s->const_cells.data + base + 1;
    u32 at = static_cast<u32>(object.bits);
    std::memset(out, 0, size);
    return write_object(s, object.type, slots, length, &at, out, size, 0, 0, nullptr);
}

u32 constant_address_of_variable(const Sema* s, const Value& pointer) {
    if (pointer.bits != 0 || !opaque_variable_block(s, pointer.object)) return 0;
    return s->const_cells.data[(pointer.object & ~kValuePersist) - 1].object;
}

const Value* constant_object_slots(const Sema* s, u32 object, u32* length) {
    if (!(object & kValuePersist)) return nullptr;
    u32 base = (object & ~kValuePersist) - 1;
    if (base >= s->const_cells.count) return nullptr;
    *length = static_cast<u32>(s->const_cells.data[base].bits);
    return s->const_cells.data + base + 1;
}

bool constant_variable_bytes(Sema* s, u32 decl, u32 inst, QualType type, u8* out, u64 size) {
    u32 count = 0;
    return constant_variable_image(s, decl, inst, type, out, size, nullptr, nullptr, 0, &count);
}

bool constant_variable_image(Sema* s, u32 decl, u32 inst, QualType type, u8* out, u64 size, Arena* keep, ConstString* strings, u32 cap, u32* count) {
    *count = 0;
    const Decl& d = s->p->decls.data[decl];
    QualType record = canonical(s, type) & ~kQualMask;
    TypeKind kind = canonical_type(s, record).kind;
    // (Or an array of them from a list, "static constexpr FPoolDesc AllPoolDesc[N] = {
    // MakePoolDesc<64>(224), ...}": its elements' bytes too.)
    // (Or one of objects given nothing, "constexpr Part Parts[4];": each made by its default constructor.)
    const TypeKind of = kind == TypeKind::Array && !is_unresolved(s, innermost_element(s, record)) ? canonical_type(s, innermost_element(s, record)).kind : TypeKind::None;
    bool array = d.init != 0 ? kind == TypeKind::Array && (s->p->nodes.data[d.init].kind == NodeKind::InitList || s->p->nodes.data[d.init].kind == NodeKind::ParenInit) : of == TypeKind::Record;
    // (Or a pointer that a function gives, "constexpr int* P = find(1);", or a pointer to a member: held as an object's only member would be.)
    const bool alone = d.init != 0 && keep != nullptr && (kind == TypeKind::Pointer || kind == TypeKind::MemberPointer || kind == TypeKind::LValueRef);
    if (kind != TypeKind::Record && kind != TypeKind::Vector && !array && !alone) return false;
    Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    // (Room for a slot for each of its bytes, and for what making it takes besides: a TArray
    // with TInlineAllocator<64> of FGuid holds 1024 bytes in place. A class whose bases each
    // make it in turn, TMap over TSortableMapBase over TMapBase, has a copy of its members for
    // each: a TMap with TInlineSetAllocator<32> takes some three times its slots, and one with
    // TInlineSetAllocator<64> and a key of FGuid, FStaticCustomVersionRegistry's, still more.)
    cells_make(&own, &s->scratch, static_cast<u32>(1024 + (size < (1u << 16) ? 32 * size : (2u << 20))) + text_cells(s));
    own.for_image = keep != nullptr;
    Eval e = {s, Env{inst, decl}, Why::None, nullptr, 0, &own};
    e.named_at = d.tok;
    Value v = {};
    u32 item = d.init;
    if (alone && s->p->nodes.data[item].kind == NodeKind::ParenInit) item = s->p->nodes.data[item].first;
    bool ok = alone ? item != 0 && new_block(&e, record, 1, &v) && fill_slots(&e, record, v.object, 0, &item, false, 1) && item == 0
              : array ? aggregate_object(&e, record, d.init, d.init != 0 ? s->p->nodes.data[d.init].first : 0, &v, 1)
                    : local_object(&e, record, d.init, &v, 1) && is_record_value(s, v) && (canonical(s, v.type) & ~kQualMask) == record;
    ok = ok && all_deleted(&e, v);
    u64 have = 0;
    const Value* slots = ok ? block_slots(&e, v.object, &have) : nullptr;
    u32 at = static_cast<u32>(v.bits);
    if (slots != nullptr) {
        std::memset(out, 0, size);
        PointerSink sink = {&own, keep, strings, cap, 0};
        ok = write_object(s, record, slots, static_cast<u32>(have), &at, out, size, 0, 0, keep != nullptr ? &sink : nullptr);
        *count = sink.count;
    } else {
        ok = false;
    }
    temp_end(temp);
    return ok;
}

bool constant_node_image(Sema* s, u32 node, Env env, QualType type, u8* out, u64 size, Arena* keep, ConstString* strings, u32 cap, u32* count) {
    *count = 0;
    QualType record = canonical(s, type) & ~kQualMask;
    bool pointer = canonical_type(s, record).kind == TypeKind::Pointer;
    if (node == 0 || (canonical_type(s, record).kind != TypeKind::Record && !pointer)) return false;
    Temp temp = temp_begin(&s->scratch);
    Cells own = {};
    cells_make(&own, &s->scratch, eval_cells(s));
    own.for_image = keep != nullptr;
    Eval e = {s, env, Why::None, nullptr, 0, &own};
    Value v = {};
    if (pointer) {
        // (A pointer: a string literal's characters or a variable's address a constexpr call
        // gave, "static const TCHAR* V = CHARTEXT(CharType, "{`");".)
        bool made = keep != nullptr && size == 8 && eval(&e, node, &v, 1) && v.object != 0 && move_for_void(&e, node, record, &v, 1) && all_deleted(&e, v);
        PointerSink sink = {&own, keep, strings, cap, 0};
        if (made) {
            std::memset(out, 0, size);
            made = sink_variable(s, &sink, v, record, 0) || sink_string(s, &sink, v, 0);
        }
        *count = sink.count;
        temp_end(temp);
        return made;
    }
    bool ok = local_object(&e, record, node, &v, 1) && is_record_value(s, v) && (canonical(s, v.type) & ~kQualMask) == record;
    ok = ok && all_deleted(&e, v);
    u64 have = 0;
    const Value* slots = ok ? block_slots(&e, v.object, &have) : nullptr;
    u32 at = static_cast<u32>(v.bits);
    if (slots != nullptr) {
        std::memset(out, 0, size);
        PointerSink sink = {&own, keep, strings, cap, 0};
        ok = write_object(s, record, slots, static_cast<u32>(have), &at, out, size, 0, 0, keep != nullptr ? &sink : nullptr);
        *count = sink.count;
    } else {
        ok = false;
    }
    temp_end(temp);
    return ok;
}

Value value_convert(const Sema* s, Value v, QualType to) {
    bool ok = false;
    return convert_to(s, v, to, &ok);
}

bool is_function_address(const Sema* s, const Value& v) { return function_address_value(s, v); }

bool floating_type(const Sema* s, QualType t) { return is_floating_type(s, t); }

}  // namespace uc
