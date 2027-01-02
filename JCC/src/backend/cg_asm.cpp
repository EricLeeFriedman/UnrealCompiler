// Inline assembly: where its operands are, and what goes around its text (which asm_text.cpp
// assembles).
//
// The constraints are read into Operands, and each operand that needs a register is given one that
// no other operand, output or clobber has. That much depends on the call alone, so scan_calls asks
// for it before anything is generated, to know which callee-saved registers the function uses.
// Around the text everything goes through the frame: the inputs are put there first, whatever holds
// them, then loaded into their registers; the outputs are stored, the registers of variables that
// the assembly changed are restored, and the outputs go where the values and pointers want them.
#include "backend/asm_text.h"
#include "backend/cg.h"
#include "backend/metadata.h"

#include <bit>

namespace uc::be {

namespace {

constexpr u32 ALL_GPRS = 0xFFFF & ~(reg_bit(RSP) | reg_bit(RBP)), ALL_XMMS = 0xFFFF0000u;
constexpr u32 MAX_OPERANDS = 40;

enum PieceKind : u8 { AP_INPUT = 0, AP_OUTPUT };
enum Place : u8 { PL_NONE = 0, PL_REG, PL_MEM, PL_CONST, PL_FLAG, PL_ST };

// One constraint that is not a clobber.
struct Piece {
    u8 kind;
    u8 place;
    bool indirect;   // the operand is a pointer to it
    bool early;      // written before the inputs are read
    bool allows_mem;
    bool allows_const;
    u8 st;           // PL_ST: which
    Cond cc;         // PL_FLAG
    i32 tied;        // an input that is in the place of this output, or -1
    u32 allowed;     // the registers it may have
    Reg reg;         // PL_REG: what it was given. PL_MEM of a pointer: what that is loaded into
    i32 arg;         // the call's argument it takes, or -1
    TypeId type;     // of the value itself
};

struct Plan {
    Piece pieces[MAX_OPERANDS];
    u32 count;
    u32 outputs;          // direct ones: parts of the result
    u32 clobbered;        // registers
    u32 st_clobbered;     // of the x87 stack, a bit each
    u32 changed;          // every register that does not keep its value
    Str body;
    bool intel;
};

bool has_text(Str s, const char* text) {
    u64 n = strlen(text);
    for (u64 k = 0; k + n <= s.len; k++) {
        if (memcmp(s.data + k, text, n) == 0) return true;
    }
    return false;
}

// Splits `asm sideeffect "body", "constraints"`.
bool split_text(Str text, Str* flags, Str* body, Str* constraints) {
    u64 at[4] = {};
    u32 n = 0;
    for (u64 k = 0; k < text.len && n < 4; k++) {
        if (text.data[k] == '"') at[n++] = k;
    }
    if (n < 4) return false;
    *flags = Str{text.data, at[0]};
    *body = Str{text.data + at[0] + 1, at[1] - at[0] - 1};
    *constraints = Str{text.data + at[2] + 1, at[3] - at[2] - 1};
    return true;
}

// The letters of a constraint after "=", "&" and "*".
bool read_letters(FnCg* c, Str s, Piece* p) {
    for (u64 k = 0; k < s.len; k++) {
        char l = s.data[k];
        switch (l) {
            case '|': return true;  // (the first alternative of each operand goes with that of the others)
            case '%': break;
            case 'r': case 'q': case 'l': case 'R': case 'p': p->allowed |= ALL_GPRS; break;
            case 'Q': p->allowed |= reg_bit(RAX) | reg_bit(RBX) | reg_bit(RCX) | reg_bit(RDX); break;
            case 'a': p->allowed |= reg_bit(RAX); break;
            case 'b': p->allowed |= reg_bit(RBX); break;
            case 'c': p->allowed |= reg_bit(RCX); break;
            case 'd': p->allowed |= reg_bit(RDX); break;
            case 'S': p->allowed |= reg_bit(RSI); break;
            case 'D': p->allowed |= reg_bit(RDI); break;
            case 'x': case 'v': p->allowed |= ALL_XMMS; break;
            case 'm': case 'o': case 'V': p->allows_mem = true; break;
            case 'i': case 'n': case 's': case 'e': case 'Z': case 'I': case 'J': case 'K': case 'L': case 'M': case 'N': case 'O': case 'E': case 'F': case 'G':
                p->allows_const = true;
                break;
            case 'g': case 'X':
                p->allowed |= ALL_GPRS;
                p->allows_const = p->allows_mem = true;
                break;
            case '{': {
                u64 end = k + 1;
                while (end < s.len && s.data[end] != '}') end++;
                Str name = {s.data + k + 1, end - k - 1};
                k = end;
                if (name.len > 3 && memcmp(name.data, "@cc", 3) == 0) {
                    p->place = PL_FLAG;
                    if (asm_find_condition(Str{name.data + 3, name.len - 3}, &p->cc)) break;
                } else {
                    AsmReg r = asm_find_register(name);
                    if (r.cls == ARC_GPR || r.cls == ARC_XMM) {
                        p->allowed |= reg_bit(r.reg);
                        break;
                    }
                    if (r.cls == ARC_ST) {
                        p->place = PL_ST;
                        p->st = r.reg;
                        break;
                    }
                }
                cg_fail(c, "inline assembly: an operand in `%.*s`", static_cast<int>(min_of<u64>(name.len, 40)), name.data);
                return false;
            }
            default:
                cg_fail(c, "inline assembly: the constraint `%.*s`", static_cast<int>(min_of<u64>(s.len, 40)), s.data);
                return false;
        }
    }
    return true;
}

bool is_const_operand(FnCg* c, Operand o, TypeId t) {
    i64 value = 0;
    if (const_int(c, o, t, &value) || op_kind(o) == OPK_GLOBAL) return true;
    if (op_kind(o) != OPK_CONST) return false;
    const Const k = c->m->consts[op_payload(o)];
    if (k.kind != CK_ADDR) return false;
    const ConstAddr& addr = c->m->addrs[static_cast<u32>(k.bits)];
    return addr.symbol && !addr.minus && !addr.block;
}

// The first of `order` that is allowed and not in `used`.
Reg pick(u32 allowed, u32 used) {
    static constexpr Reg order[] = {RAX, RCX, RDX, R8, R9, R10, R11, RBX, RSI, RDI, R14, R15, R12, R13};
    for (Reg r : order) {
        if (allowed & ~used & reg_bit(r)) return r;
    }
    u32 xmms = allowed & ~used & ALL_XMMS;
    return xmms ? static_cast<Reg>(std::countr_zero(xmms)) : NO_REG;
}

bool make_plan(FnCg* c, const Inst& inst, const CallWords* call, const CallArg* args, Str text, Plan* plan) {
    Module* m = c->m;
    Str flags = {}, constraints = {};
    if (!split_text(text, &flags, &plan->body, &constraints)) {
        cg_fail(c, "inline assembly");
        return false;
    }
    plan->intel = has_text(flags, "inteldialect");
    u32 arg = 0;
    for (u64 at = 0; at < constraints.len;) {
        u64 end = at;
        while (end < constraints.len && constraints.data[end] != ',') end++;
        Str one = {constraints.data + at, end - at};
        at = end + 1;
        if (one.len > 1 && one.data[0] == '~') {
            Str name = one.data[1] == '{' && one.len > 2 ? Str{one.data + 2, one.len - 3} : Str{one.data + 1, one.len - 1};
            // (memory, cc, dirflag, fpsr, flags and registers we have no names for: nothing here keeps anything in them)
            AsmReg r = asm_find_register(name);
            if (r.cls == ARC_GPR) plan->clobbered |= reg_bit(r.reg);
            if (r.cls == ARC_HIGH) plan->clobbered |= reg_bit(static_cast<Reg>(r.reg - 4));
            if (r.cls == ARC_XMM) plan->clobbered |= reg_bit(r.reg);
            if (r.cls == ARC_ST) plan->st_clobbered |= 1u << r.reg;
            continue;
        }
        if (plan->count == MAX_OPERANDS) {
            cg_fail(c, "inline assembly with more than %u operands", MAX_OPERANDS);
            return false;
        }
        Piece* p = &plan->pieces[plan->count++];
        p->reg = NO_REG;
        p->tied = p->arg = -1;
        u64 k = 0;
        for (; k < one.len; k++) {
            if (one.data[k] == '=') p->kind = AP_OUTPUT;
            else if (one.data[k] == '*') p->indirect = true;
            else if (one.data[k] == '&') p->early = true;
            else break;
        }
        Str letters = {one.data + k, one.len - k};
        if (p->kind == AP_INPUT || p->indirect) {
            if (arg == call->arg_count) {
                cg_fail(c, "inline assembly with fewer arguments than operands");
                return false;
            }
            p->arg = static_cast<i32>(arg++);
            p->type = args[p->arg].type;
            if (p->indirect) p->type = args[p->arg].attrs ? m->param_attrs[args[p->arg].attrs].type : 0;
            if (p->indirect && !p->type) {
                cg_fail(c, "inline assembly with a pointer to an operand of no type");
                return false;
            }
        } else {
            p->type = plan->outputs++;  // (its number, until they are counted)
        }
        if (p->kind == AP_INPUT && letters.len && letters.data[0] >= '0' && letters.data[0] <= '9') {
            u32 to = 0;
            for (u64 n = 0; n < letters.len && letters.data[n] >= '0' && letters.data[n] <= '9'; n++) to = min_of(to * 10 + static_cast<u32>(letters.data[n] - '0'), 1000u);
            if (to >= plan->count - 1 || plan->pieces[to].kind != AP_OUTPUT || plan->pieces[to].place == PL_FLAG || p->indirect) {
                cg_fail(c, "inline assembly: an operand in the place of one that is not an output");
                return false;
            }
            p->tied = static_cast<i32>(to);
            continue;
        }
        if (!read_letters(c, letters, p)) return false;
    }
    // Its result's parts.
    if (plan->outputs && inst.type == T_VOID) {
        cg_fail(c, "inline assembly whose outputs are not its result");
        return false;
    }
    u32 used_outputs = plan->clobbered, used_inputs = plan->clobbered;
    for (u32 k = 0; k < plan->count; k++) {
        Piece* p = &plan->pieces[k];
        if (p->kind == AP_OUTPUT && !p->indirect) p->type = plan->outputs == 1 ? inst.type : type_member(m, inst.type, p->type);
        if (p->tied >= 0 || p->place) continue;
        if (p->kind == AP_INPUT && !p->indirect && p->allows_const && is_const_operand(c, args[p->arg].value, p->type)) {
            p->place = PL_CONST;
        } else if (!p->indirect && !p->allowed && p->allows_const && !p->allows_mem) {
            cg_fail(c, "inline assembly: an operand that must be a constant");
            return false;
        } else if (p->allowed && !(p->indirect && p->allows_mem)) {
            p->place = PL_REG;
        } else {
            p->place = PL_MEM;
            if (p->indirect) p->allowed = ALL_GPRS;
            else if (p->kind == AP_OUTPUT) p->allowed = ALL_GPRS;  // (a pointer to the slot is not needed)
        }
        if (p->place != PL_REG) continue;
        const TyInfo ti = type_info(c, p->type);
        if (ti.store > ((p->allowed & ALL_XMMS) ? 16u : 8u)) {
            cg_fail(c, "inline assembly: an operand of %u bytes in a register", ti.store);
            return false;
        }
        // Those that name their register.
        if (std::popcount(p->allowed) != 1) continue;
        p->reg = static_cast<Reg>(std::countr_zero(p->allowed));
        u32* used = p->kind == AP_OUTPUT ? &used_outputs : &used_inputs;
        if (*used & ~plan->clobbered & reg_bit(p->reg)) {
            cg_fail(c, "inline assembly with two operands in one register");
            return false;
        }
        *used |= reg_bit(p->reg);
        if (p->early) used_inputs |= reg_bit(p->reg);
    }
    // An input that is tied is in its output's register, so no other input may be. Outputs that
    // choose do so first, and all others then avoid them when they can.
    for (u32 pass = 0; pass < 2; pass++) {
        for (u32 k = 0; k < plan->count; k++) {
            Piece* p = &plan->pieces[k];
            if (p->tied >= 0) {
                if (pass == 0) continue;
                const Piece& to = plan->pieces[p->tied];
                if (to.place == PL_REG) used_inputs |= reg_bit(to.reg);
                p->place = to.place;
                p->reg = to.reg;
                p->st = to.st;
                continue;
            }
            bool pointer = p->place == PL_MEM && p->indirect;
            if (p->reg != NO_REG || (p->place != PL_REG && !pointer) || (p->kind == AP_OUTPUT && !pointer) != (pass == 0)) continue;
            Reg r = pick(p->allowed, used_outputs | used_inputs);
            if (pass == 0) {
                if (r == NO_REG) r = pick(p->allowed, used_outputs | (p->early ? used_inputs : 0));
                used_outputs |= r == NO_REG ? 0 : reg_bit(r);
                if (p->early && r != NO_REG) used_inputs |= reg_bit(r);
            } else {
                if (r == NO_REG) r = pick(p->allowed, used_inputs);
                used_inputs |= r == NO_REG ? 0 : reg_bit(r);
            }
            if (r == NO_REG && p->allows_mem && !p->indirect && p->kind == AP_INPUT) {
                p->place = PL_MEM;
                continue;
            }
            if (r == NO_REG) {
                cg_fail(c, "inline assembly that needs more registers than there are");
                return false;
            }
            p->reg = r;
        }
        // (The inputs that are tied say so before the others choose.)
        for (u32 k = 0; k < plan->count && pass == 0; k++) {
            const Piece& p = plan->pieces[k];
            if (p.tied >= 0 && plan->pieces[p.tied].place == PL_REG) used_inputs |= reg_bit(plan->pieces[p.tied].reg);
        }
    }
    plan->changed = used_outputs | used_inputs;
    return true;
}

// Assembly with nothing in it, which is how a program hides a value from the optimiser: an output
// tied to an input is that input, and any other output is whatever is there. False: not that simple.
bool gen_empty(FnCg* c, u32 i, const Inst& inst, const CallWords* call, const CallArg* args, Str body, Str constraints) {
    if (body.len && !name_is(body, "nop")) return false;
    u32 outputs = 0, arg = 0;
    Operand tied = 0;
    TypeId tied_type = 0;
    for (u64 at = 0; at < constraints.len;) {
        u64 end = at;
        while (end < constraints.len && constraints.data[end] != ',') end++;
        char first = constraints.data[at];
        if (constraints.data[at + 1] == '*') return false;
        if (first == '=') {
            if (++outputs > 1) return false;
        } else if (first != '~') {
            if (first >= '1' && first <= '9') return false;
            if (first == '0' && arg < call->arg_count) {
                tied = args[arg].value;
                tied_type = args[arg].type;
            }
            arg++;
        }
        at = end + 1;
    }
    if (outputs && tied && type_info(c, tied_type).cls != type_info(c, inst.type).cls) return false;
    if (body.len) nops(&c->a, 1);
    if (inst.type != T_VOID) {
        Inst same = {};
        same.op = OP_FREEZE;
        same.type = inst.type;
        same.a = tied ? tied : op_const(C_ZERO);
        gen_freeze(c, i, same);
    }
    for (u32 k = 0; k < call->arg_count; k++) {
        if (inst.type != T_VOID && tied && args[k].value == tied) tied = 0;  // (gen_freeze used one of them)
        else consume(c, args[k].value);
    }
    return true;
}

// What the steps around one text share.
struct AsmCode {
    const Inst* inst;
    const CallWords* call;
    const CallArg* args;
    Plan plan;
    AsmOperand operands[MAX_OPERANDS];  // what the text calls them
    Mem inputs[MAX_OPERANDS];           // the values it reads
    u8 sizes[MAX_OPERANDS];             // of what is at inputs[]; 0: load the operand itself
    Mem results[MAX_OPERANDS];          // the outputs, before they go where they are wanted
    i32 kept[32];                       // by register: the slot that keeps its variable
    u32 keep;                           // the registers in kept[]
    u32 stacked;                        // of the x87 stack, a bit each: where there is an input
    bool looked_at;                     // something uses the result (set once the text is assembled)
};

// (Results that nothing looks at are left where they are: a crash report puts what it was called with in registers that way.)
bool goes_nowhere(const AsmCode& code, const Piece& p) {
    return !code.looked_at && !p.indirect && p.place != PL_ST;
}

// Every value the assembly reads goes to memory, unless it is a constant or an address that can
// be computed at any time.
void inputs_to_frame(FnCg* c, AsmCode* code) {
    const Plan& plan = code->plan;
    bool brackets = plan.intel && has_text(plan.body, "[");
    for (u32 k = 0; k < plan.count; k++) {
        const Piece& p = plan.pieces[k];
        if (p.arg < 0 || p.place == PL_CONST) continue;
        Operand o = code->args[p.arg].value;
        TypeId t = code->args[p.arg].type;
        bool computed = is_value(o) && (value_of(c, o)->flags & VF_LAZY);
        if (p.indirect && p.place == PL_MEM) {
            // (Intel's text may add registers to it in brackets, which an address relative to the instruction has no room for.)
            if ((computed || (op_kind(o) == OPK_GLOBAL && symbol_is_plain(c, op_payload(o)))) && !(brackets && use_address(c, o).kind != MEM_BASE)) {
                code->operands[k].mem = use_address(c, o);
                code->operands[k].kind = ASM_MEM;
                continue;
            }
        }
        const TyInfo ti = type_info(c, t);
        bool general = p.place == PL_MEM ? p.indirect : p.place == PL_REG && !is_xmm(p.reg);
        if (general && ti.cls == C_GPR && (computed || !is_value(o))) continue;
        code->inputs[k] = use_any_mem(c, o, t);
        code->sizes[k] = static_cast<u8>(ti.cls != C_MEM ? ti.size : ti.store <= 4 ? 4 : ti.store <= 8 ? 8 : 16);
        c->locked = c->taken = 0;
    }
}

// Stores the registers of variables that the assembly changes.
void keep_changed(FnCg* c, AsmCode* code) {
    const Plan& plan = code->plan;
    Asm* a = &c->a;
    for (const Var& v : c->vars) {
        if (v.reg == NO_REG || !(plan.changed & CALLEE_SAVED & reg_bit(v.reg)) || (code->keep & reg_bit(v.reg))) continue;
        code->keep |= reg_bit(v.reg);
        code->kept[v.reg] = temp_slot(c, 16);
        x_store(a, is_xmm(v.reg) ? 16 : 8, frame_mem(c, code->kept[v.reg]), v.reg);
    }
}

// Inputs in the place of outputs in memory are written there.
void store_tied_inputs(FnCg* c, AsmCode* code) {
    const Plan& plan = code->plan;
    Asm* a = &c->a;
    for (u32 k = 0; k < plan.count; k++) {
        const Piece& p = plan.pieces[k];
        if (p.tied < 0 || p.place != PL_MEM) continue;
        const Piece& to = plan.pieces[p.tied];
        Mem m = code->operands[p.tied].mem;
        if (!code->operands[p.tied].kind) {
            if (code->sizes[p.tied]) x_load(a, 8, RAX, code->inputs[p.tied]);
            else load_to(c, RAX, code->args[to.arg].value, code->args[to.arg].type);
            m = mem_base(RAX, 0);
        }
        // (No more than there is room for: the address of a number may be written where the number is.)
        copy_mem(c, m, code->inputs[k], min_of<u32>(type_info(c, p.type).store, type_info(c, to.type).store));
    }
}

// The registers get what they start with. (load_to may use SCRATCH: that one is last.)
void load_inputs(FnCg* c, AsmCode* code) {
    const Plan& plan = code->plan;
    Asm* a = &c->a;
    for (u32 last = 0; last < 2; last++) {
        for (u32 k = 0; k < plan.count; k++) {
            const Piece& p = plan.pieces[k];
            if (p.arg < 0 || p.place == PL_CONST || p.reg == NO_REG || code->operands[k].kind || code->sizes[k] || (p.reg == SCRATCH) != (last == 1)) continue;
            if (p.kind == AP_OUTPUT && p.place == PL_REG) continue;  // (its pointer waits)
            load_to(c, p.reg, code->args[p.arg].value, code->args[p.arg].type);
        }
    }
    for (u32 k = 0; k < plan.count; k++) {
        const Piece& p = plan.pieces[k];
        if (p.place != PL_REG && p.place != PL_MEM) continue;
        if (p.reg == NO_REG || !code->sizes[k] || (p.kind == AP_OUTPUT && p.place == PL_REG)) continue;
        x_load(a, code->sizes[k], p.reg, code->inputs[k]);
        if (p.indirect && p.place == PL_REG) {
            // (An input in a register, read through its pointer.)
            x_load(a, max_of<u32>(type_info(c, p.type).store > 4 ? 8 : 4, is_xmm(p.reg) ? type_info(c, p.type).store : 4), p.reg, mem_base(p.reg, 0));
        }
    }
}

// Loads the inputs that go on the x87 stack, the deepest first. False when it failed.
bool push_x87_inputs(FnCg* c, AsmCode* code) {
    const Plan& plan = code->plan;
    Asm* a = &c->a;
    for (u32 st = 8; st-- > 0;) {
        for (u32 k = 0; k < plan.count; k++) {
            const Piece& p = plan.pieces[k];
            if (p.kind != AP_INPUT || p.place != PL_ST || p.st != st) continue;
            u32 store = type_info(c, p.type).store;
            if (p.indirect || (store != 4 && store != 8 && store != 10)) {
                cg_fail(c, "inline assembly: an operand of %u bytes in st", store);
                return false;
            }
            if (store == 10) x_rm(a, 0xDB, 5, code->inputs[k]);
            else x_rm(a, store == 4 ? 0xD9 : 0xDD, 0, code->inputs[k]);
            code->stacked |= 1u << st;
        }
    }
    return true;
}

// What the text calls its operands.
void name_operands(FnCg* c, AsmCode* code) {
    const Plan& plan = code->plan;
    for (u32 k = 0; k < plan.count; k++) {
        const Piece& p = plan.pieces[k];
        AsmOperand* o = &code->operands[k];
        o->reg = p.reg;
        u32 store = type_info(c, p.type).store;
        o->size = static_cast<u8>(store <= 1 ? 1 : store <= 2 ? 2 : store <= 4 ? 4 : 8);
        if (p.place == PL_REG) {
            o->kind = ASM_REG;
        } else if (p.place == PL_MEM) {
            if (p.tied >= 0) o->mem = code->operands[p.tied].mem;
            else if (o->kind != ASM_MEM) o->mem = p.indirect ? mem_base(p.reg, 0) : code->inputs[k];
            o->kind = ASM_MEM;
        } else if (p.place == PL_CONST) {
            Operand value = code->args[p.arg].value;
            o->kind = ASM_IMM;
            if (!const_int(c, value, p.type, &o->imm)) {
                u32 symbol = op_kind(value) == OPK_GLOBAL ? op_payload(value) : 0;
                if (!symbol) {
                    const ConstAddr& addr = c->m->addrs[static_cast<u32>(c->m->consts[op_payload(value)].bits)];
                    symbol = addr.symbol;
                    o->imm = addr.addend;
                }
                o->kind = ASM_SYMBOL;
                o->ref = ref_make(REF_SYMBOL, symbol);
            }
        }
    }
}

// Stores what the text leaves behind: flags first, for a store does not change them; then everything goes to the frame (what is on
// the x87 stack only gets its slot here). Returns the output that is the whole result and stays in its register instead, or -1.
i32 outputs_to_frame(FnCg* c, AsmCode* code) {
    const Plan& plan = code->plan;
    Asm* a = &c->a;
    for (u32 k = 0; k < plan.count; k++) {
        const Piece& p = plan.pieces[k];
        if (p.kind != AP_OUTPUT || p.place == PL_MEM || goes_nowhere(*code, p)) continue;
        const TyInfo ti = type_info(c, p.type);
        if (p.place == PL_REG && !code->keep && plan.outputs == 1 && !p.indirect && plan.count - code->call->arg_count == 1 && p.reg != SCRATCH && p.reg != XSCRATCH &&
            !(reg_bit(p.reg) & CALLEE_SAVED) && ti.cls == (is_xmm(p.reg) ? C_XMM : C_GPR)) {
            return static_cast<i32>(k);
        }
        code->results[k] = frame_mem(c, temp_slot(c, 16));
        if (p.place == PL_FLAG) x_rm(a, E_0F | (0x90u + u32{p.cc}) | E_BRM, 0, code->results[k]);
        else if (p.place == PL_REG) x_store(a, is_xmm(p.reg) ? 16 : 8, code->results[k], p.reg);
    }
    return -1;
}

// The outputs on the x87 stack go to the frame, and nothing of the assembly's stays on it. False when it failed.
bool pop_x87(FnCg* c, AsmCode* code) {
    const Plan& plan = code->plan;
    Asm* a = &c->a;
    u32 st_outputs = 0;
    for (u32 st = 0; st < 8; st++) {
        for (u32 k = 0; k < plan.count; k++) {
            const Piece& p = plan.pieces[k];
            if (p.kind != AP_OUTPUT || p.place != PL_ST || p.st != st) continue;
            if (st != st_outputs) {
                cg_fail(c, "inline assembly: an output in st(%u) and none above it", st);
                return false;
            }
            u32 store = type_info(c, p.type).store;
            if (store == 10) x_rm(a, 0xDB, 7, code->results[k]);
            else if (store == 4 || store == 8) x_rm(a, store == 4 ? 0xD9 : 0xDD, 3, code->results[k]);
            else {
                cg_fail(c, "inline assembly: an operand of %u bytes in st", store);
                return false;
            }
            st_outputs++;
        }
    }
    for (u32 left = code->stacked & ~plan.st_clobbered & ~((1u << st_outputs) - 1); left; left &= left - 1) {
        // (An input that is still there: fstp st(0).)
        static constexpr u8 pop[] = {0xDD, 0xD8};
        x_bytes(a, pop, 2);
    }
    return true;
}

// The outputs go from the frame where the values and pointers want them.
void define_outputs(FnCg* c, u32 i, AsmCode* code) {
    const Plan& plan = code->plan;
    Asm* a = &c->a;
    Reg pointer = RAX, value = RCX;
    c->taken = c->locked = reg_bit(RAX) | reg_bit(RCX) | reg_bit(XMM0);
    u32 part = 0;
    for (u32 k = 0; k < plan.count; k++) {
        const Piece& p = plan.pieces[k];
        if (p.kind != AP_OUTPUT || p.place == PL_MEM) continue;
        if (goes_nowhere(*code, p)) {
            part++;
            continue;
        }
        const TyInfo ti = type_info(c, p.type);
        Mem to = {};
        if (p.indirect) {
            if (code->sizes[k]) x_load(a, 8, pointer, code->inputs[k]);
            else load_to(c, pointer, code->args[p.arg].value, code->args[p.arg].type);
            to = mem_base(pointer, 0);
        } else if (plan.outputs > 1) {
            u64 offset = type_member_offset(c->m, code->inst->type, part++);
            to = mem_plus(def_mem(c, i), static_cast<i32>(offset));
        } else if (ti.cls == C_MEM) {
            to = def_mem(c, i);
        }
        if (ti.cls == C_MEM) {
            copy_mem(c, to, code->results[k], ti.store);
            continue;
        }
        Reg via = ti.cls == C_XMM ? XMM0 : value;
        if (p.place == PL_FLAG) x_rm(a, X_MOVZX8, via, code->results[k]);
        else x_load(a, ti.size, via, code->results[k]);
        if (p.indirect || plan.outputs > 1) store_scalar(c, to, via, p.type);
        else def_from(c, i, via);
    }
}

}  // namespace

void scan_inline_asm(FnCg* c, const Inst& inst, const CallWords* call, const CallArg* args, Str text) {
    Str flags = {}, body = {}, constraints = {};
    if (!split_text(text, &flags, &body, &constraints) || body.len == 0) return;
    c->keeps_places |= !name_is(body, "nop");
    Plan plan = {};
    if (!make_plan(c, inst, call, args, text, &plan)) return;
    c->saved |= plan.changed & CALLEE_SAVED;
    // Text that moves the stack pointer must not move the operands.
    if (has_text(body, "push") || has_text(body, "pop") || has_text(body, "sp,") || has_text(body, "%rsp") || has_text(body, "%esp")) c->dynamic_stack = true;
}

bool inline_asm_calls(Str text) {
    return has_text(text, "call") || has_text(text, "CALL");
}

void gen_inline_asm(FnCg* c, u32 i, const Inst& inst, const CallWords* call, const CallArg* args, Str text) {
    Asm* a = &c->a;
    Str flags = {}, body = {}, constraints = {};
    if (split_text(text, &flags, &body, &constraints) && gen_empty(c, i, inst, call, args, body, constraints)) {
        gen_invoke_end(c, inst, call);
        return;
    }
    AsmCode code = {};
    code.inst = &inst;
    code.call = call;
    code.args = args;
    const Plan& plan = code.plan;
    if (!make_plan(c, inst, call, args, text, &code.plan)) return;
    if (plan.clobbered & reg_bit(RBP) && frame_base(c) == RBP) return cg_fail(c, "inline assembly that changes rbp in a function that needs it for its frame");
    inputs_to_frame(c, &code);
    for (u32 k = 0; k < call->arg_count; k++) consume(c, args[k].value);
    spill_volatile(c);
    keep_changed(c, &code);
    store_tied_inputs(c, &code);
    load_inputs(c, &code);
    if (!push_x87_inputs(c, &code)) return;
    name_operands(c, &code);
    AsmText in = {};
    in.text = md_string(c->scratch, plan.body);
    in.intel = plan.intel;
    in.operands = Slice<const AsmOperand>{code.operands, plan.count};
    in.scratch = c->scratch;
    in.user = c;
    in.symbol_ref = [](void* user, Str name) {
        FnCg* cg = static_cast<FnCg*>(user);
        for (u32 s = 1; s < cg->m->symbols.count; s++) {
            if (str_eq(symbol_name(cg->m, s), name)) return ref_make(REF_SYMBOL, s);
        }
        return extern_ref(cg, name);
    };
    char error[200] = {};
    if (!assemble(a, in, error, sizeof(error))) return cg_fail(c, "inline assembly: %s", error);

    code.looked_at = c->values[i].uses != 0;
    const i32 direct = outputs_to_frame(c, &code);
    if (!pop_x87(c, &code)) return;
    for (u32 left = code.keep; left; left &= left - 1) {
        Reg r = static_cast<Reg>(std::countr_zero(left));
        x_load(a, is_xmm(r) ? 16 : 8, r, frame_mem(c, code.kept[r]));
    }
    c->locked = c->taken = 0;
    if (direct >= 0) {
        c->taken = c->locked = reg_bit(plan.pieces[direct].reg);
        def_from(c, i, plan.pieces[direct].reg);
    } else {
        define_outputs(c, i, &code);
    }
    gen_invoke_end(c, inst, call);
}

}  // namespace uc::be
