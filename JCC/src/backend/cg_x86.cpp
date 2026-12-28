// The intrinsics of the x86 instruction set (llvm.x86.*): most are one instruction.
#include "backend/cg.h"

namespace uc::be {

namespace {

enum X86Shape : u8 {
    XI_TWO,             // x = x op y (y may be a count in a general register)
    XI_ONE,             // op of x
    XI_ONE_BYTE,        // op of x and a constant byte
    XI_TWO_BYTE,        // x = x op y, with a constant byte
    XI_PCMPISTRI,       // the index pcmpistri finds
    XI_PCMPISTRI_CC,    // code: a Cond of it
    XI_PCMPISTRM,       // the mask pcmpistrm makes
    XI_BLEND,           // x = x op y, with the third in xmm0
    XI_TO_GENERAL,      // op of x, to a general register
    XI_COMPARE_FLOAT,   // of the lowest elements; code: a Predicate
    XI_COMPARE_DOUBLE,
    XI_PTEST,  // code: a Cond
    XI_ADDCARRY,
    XI_SUBBORROW,
    XI_RDTSC,
    XI_STMXCSR,
    XI_LDMXCSR,
    XI_CLFLUSH,
    XI_CRC,
    XI_CRC16,  // the same, of 16 bits: with one more prefix
    XI_PS2PH,
    XI_BYTES,  // an instruction without operands: its bytes, first one highest
    XI_UMONITOR,
    XI_WAIT,   // tpause, umwait: (what to do, the deadline's high half, its low half), and whether it passed
};

struct X86Entry {
    const char* name;  // after "llvm.x86."
    u8 shape;
    u32 code;          // an Enc
};

constexpr X86Entry X86_ENTRIES[] = {
    {"aesni.aesenc", XI_TWO, E_66 | E_0F38 | 0xDC}, {"aesni.aesenclast", XI_TWO, E_66 | E_0F38 | 0xDD},
    {"aesni.aesdec", XI_TWO, E_66 | E_0F38 | 0xDE}, {"aesni.aesdeclast", XI_TWO, E_66 | E_0F38 | 0xDF},
    {"aesni.aesimc", XI_ONE, E_66 | E_0F38 | 0xDB}, {"aesni.aeskeygenassist", XI_ONE_BYTE, E_66 | E_0F3A | 0xDF},
    {"pclmulqdq", XI_TWO_BYTE, E_66 | E_0F3A | 0x44}, {"sha1rnds4", XI_TWO_BYTE, E_0F3A | 0xCC}, {"sse.min.ps", XI_TWO, E_0F | 0x5D},
    {"sse.max.ps", XI_TWO, E_0F | 0x5F}, {"sse2.min.pd", XI_TWO, E_66 | E_0F | 0x5D}, {"sse2.max.pd", XI_TWO, E_66 | E_0F | 0x5F},
    {"sse.min.ss", XI_TWO, E_F3 | E_0F | 0x5D}, {"sse.max.ss", XI_TWO, E_F3 | E_0F | 0x5F}, {"sse2.min.sd", XI_TWO, E_F2 | E_0F | 0x5D},
    {"sse2.max.sd", XI_TWO, E_F2 | E_0F | 0x5F}, {"sse.cmp.ss", XI_TWO_BYTE, E_F3 | E_0F | 0xC2}, {"sse2.cmp.sd", XI_TWO_BYTE, E_F2 | E_0F | 0xC2},
    {"sse.cmp.ps", XI_TWO_BYTE, E_0F | 0xC2}, {"sse2.cmp.pd", XI_TWO_BYTE, E_66 | E_0F | 0xC2}, {"sse2.packssdw.128", XI_TWO, E_66 | E_0F | 0x6B},
    {"sse2.packsswb.128", XI_TWO, E_66 | E_0F | 0x63}, {"sse2.packuswb.128", XI_TWO, E_66 | E_0F | 0x67},
    {"sse41.packusdw", XI_TWO, E_66 | E_0F38 | 0x2B}, {"sse2.pmadd.wd", XI_TWO, E_66 | E_0F | 0xF5}, {"sse2.pmulhu.w", XI_TWO, E_66 | E_0F | 0xE4},
    {"sse2.pmulh.w", XI_TWO, E_66 | E_0F | 0xE5}, {"sse2.psad.bw", XI_TWO, E_66 | E_0F | 0xF6}, {"sse2.pavg.b", XI_TWO, E_66 | E_0F | 0xE0},
    {"sse2.pavg.w", XI_TWO, E_66 | E_0F | 0xE3}, {"sse2.pslli.w", XI_TWO, E_66 | E_0F | 0xF1}, {"sse2.pslli.d", XI_TWO, E_66 | E_0F | 0xF2},
    {"sse2.pslli.q", XI_TWO, E_66 | E_0F | 0xF3}, {"sse2.psrli.w", XI_TWO, E_66 | E_0F | 0xD1}, {"sse2.psrli.d", XI_TWO, E_66 | E_0F | 0xD2},
    {"sse2.psrli.q", XI_TWO, E_66 | E_0F | 0xD3}, {"sse2.psrai.w", XI_TWO, E_66 | E_0F | 0xE1}, {"sse2.psrai.d", XI_TWO, E_66 | E_0F | 0xE2},
    {"sse2.psll.w", XI_TWO, E_66 | E_0F | 0xF1}, {"sse2.psll.d", XI_TWO, E_66 | E_0F | 0xF2}, {"sse2.psll.q", XI_TWO, E_66 | E_0F | 0xF3},
    {"sse2.psrl.w", XI_TWO, E_66 | E_0F | 0xD1}, {"sse2.psrl.d", XI_TWO, E_66 | E_0F | 0xD2}, {"sse2.psrl.q", XI_TWO, E_66 | E_0F | 0xD3},
    {"sse2.psra.w", XI_TWO, E_66 | E_0F | 0xE1}, {"sse2.psra.d", XI_TWO, E_66 | E_0F | 0xE2}, {"ssse3.phadd.w.128", XI_TWO, E_66 | E_0F38 | 0x01},
    {"ssse3.phadd.d.128", XI_TWO, E_66 | E_0F38 | 0x02}, {"ssse3.phadd.sw.128", XI_TWO, E_66 | E_0F38 | 0x03},
    {"ssse3.pmadd.ub.sw.128", XI_TWO, E_66 | E_0F38 | 0x04}, {"ssse3.phsub.w.128", XI_TWO, E_66 | E_0F38 | 0x05},
    {"ssse3.phsub.d.128", XI_TWO, E_66 | E_0F38 | 0x06}, {"ssse3.phsub.sw.128", XI_TWO, E_66 | E_0F38 | 0x07},
    {"ssse3.psign.b.128", XI_TWO, E_66 | E_0F38 | 0x08}, {"ssse3.psign.w.128", XI_TWO, E_66 | E_0F38 | 0x09},
    {"ssse3.psign.d.128", XI_TWO, E_66 | E_0F38 | 0x0A}, {"ssse3.pmul.hr.sw.128", XI_TWO, E_66 | E_0F38 | 0x0B},
    {"ssse3.pshuf.b.128", XI_TWO, E_66 | E_0F38 | 0x00}, {"sse2.cvtpd2ps", XI_ONE, E_66 | E_0F | 0x5A}, {"sse2.cvtps2dq", XI_ONE, E_66 | E_0F | 0x5B},
    {"sse2.cvttpd2dq", XI_ONE, E_66 | E_0F | 0xE6}, {"sse2.cvttps2dq", XI_ONE, E_F3 | E_0F | 0x5B}, {"sse2.cvtpd2dq", XI_ONE, E_F2 | E_0F | 0xE6},
    {"sse.rcp.ps", XI_ONE, E_0F | 0x53}, {"sse.rsqrt.ps", XI_ONE, E_0F | 0x52}, {"sse.rcp.ss", XI_ONE, E_F3 | E_0F | 0x53},
    {"sse.rsqrt.ss", XI_ONE, E_F3 | E_0F | 0x52}, {"sse41.round.pd", XI_ONE_BYTE, E_66 | E_0F3A | 0x09},
    {"sse41.round.ps", XI_ONE_BYTE, E_66 | E_0F3A | 0x08}, {"sse41.round.sd", XI_TWO_BYTE, E_66 | E_0F3A | 0x0B},
    {"sse41.round.ss", XI_TWO_BYTE, E_66 | E_0F3A | 0x0A}, {"sse41.dpps", XI_TWO_BYTE, E_66 | E_0F3A | 0x40},
    {"sse41.dppd", XI_TWO_BYTE, E_66 | E_0F3A | 0x41}, {"sse41.mpsadbw", XI_TWO_BYTE, E_66 | E_0F3A | 0x42},
    {"sse41.blendvpd", XI_BLEND, E_66 | E_0F38 | 0x15}, {"sse41.blendvps", XI_BLEND, E_66 | E_0F38 | 0x14},
    {"sse41.pblendvb", XI_BLEND, E_66 | E_0F38 | 0x10}, {"sse.cvtss2si", XI_TO_GENERAL, E_F3 | E_0F | 0x2D},
    {"sse.cvttss2si", XI_TO_GENERAL, E_F3 | E_0F | 0x2C}, {"sse.cvtss2si64", XI_TO_GENERAL, E_F3 | E_W | E_0F | 0x2D},
    {"sse.cvttss2si64", XI_TO_GENERAL, E_F3 | E_W | E_0F | 0x2C}, {"sse2.cvtsd2si", XI_TO_GENERAL, E_F2 | E_0F | 0x2D},
    {"sse2.cvttsd2si", XI_TO_GENERAL, E_F2 | E_0F | 0x2C}, {"sse2.cvtsd2si64", XI_TO_GENERAL, E_F2 | E_W | E_0F | 0x2D},
    {"sse2.cvttsd2si64", XI_TO_GENERAL, E_F2 | E_W | E_0F | 0x2C}, {"sse.movmsk.ps", XI_TO_GENERAL, E_0F | 0x50},
    {"sse2.movmsk.pd", XI_TO_GENERAL, E_66 | E_0F | 0x50}, {"sse2.pmovmskb.128", XI_TO_GENERAL, E_66 | E_0F | 0xD7},
    {"sse42.pcmpistri128", XI_PCMPISTRI, 0}, {"sse42.pcmpistria128", XI_PCMPISTRI_CC, CC_A}, {"sse42.pcmpistric128", XI_PCMPISTRI_CC, CC_B},
    {"sse42.pcmpistrio128", XI_PCMPISTRI_CC, CC_O}, {"sse42.pcmpistris128", XI_PCMPISTRI_CC, CC_S}, {"sse42.pcmpistriz128", XI_PCMPISTRI_CC, CC_E},
    {"sse42.pcmpistrm128", XI_PCMPISTRM, 0}, {"sse41.insertps", XI_TWO_BYTE, E_66 | E_0F3A | 0x21}, {"sha1nexte", XI_TWO, E_0F38 | 0xC8},
    {"sha1msg1", XI_TWO, E_0F38 | 0xC9}, {"sha1msg2", XI_TWO, E_0F38 | 0xCA}, {"sha256rnds2", XI_BLEND, E_0F38 | 0xCB},
    {"sha256msg1", XI_TWO, E_0F38 | 0xCC}, {"sha256msg2", XI_TWO, E_0F38 | 0xCD}, {"sse.comieq.ss", XI_COMPARE_FLOAT, P_OEQ},
    {"sse.comilt.ss", XI_COMPARE_FLOAT, P_OLT}, {"sse.comile.ss", XI_COMPARE_FLOAT, P_OLE}, {"sse.comigt.ss", XI_COMPARE_FLOAT, P_OGT},
    {"sse.comige.ss", XI_COMPARE_FLOAT, P_OGE}, {"sse.comineq.ss", XI_COMPARE_FLOAT, P_UNE}, {"sse.ucomieq.ss", XI_COMPARE_FLOAT, P_OEQ},
    {"sse.ucomilt.ss", XI_COMPARE_FLOAT, P_OLT}, {"sse.ucomile.ss", XI_COMPARE_FLOAT, P_OLE}, {"sse.ucomigt.ss", XI_COMPARE_FLOAT, P_OGT},
    {"sse.ucomige.ss", XI_COMPARE_FLOAT, P_OGE}, {"sse.ucomineq.ss", XI_COMPARE_FLOAT, P_UNE}, {"sse2.comieq.sd", XI_COMPARE_DOUBLE, P_OEQ},
    {"sse2.comilt.sd", XI_COMPARE_DOUBLE, P_OLT}, {"sse2.comile.sd", XI_COMPARE_DOUBLE, P_OLE}, {"sse2.comigt.sd", XI_COMPARE_DOUBLE, P_OGT},
    {"sse2.comige.sd", XI_COMPARE_DOUBLE, P_OGE}, {"sse2.comineq.sd", XI_COMPARE_DOUBLE, P_UNE}, {"sse2.ucomieq.sd", XI_COMPARE_DOUBLE, P_OEQ},
    {"sse2.ucomilt.sd", XI_COMPARE_DOUBLE, P_OLT}, {"sse2.ucomile.sd", XI_COMPARE_DOUBLE, P_OLE}, {"sse2.ucomigt.sd", XI_COMPARE_DOUBLE, P_OGT},
    {"sse2.ucomige.sd", XI_COMPARE_DOUBLE, P_OGE}, {"sse2.ucomineq.sd", XI_COMPARE_DOUBLE, P_UNE}, {"sse41.ptestz", XI_PTEST, CC_E}, {"sse41.ptestc", XI_PTEST, CC_B}, {"sse41.ptestnzc", XI_PTEST, CC_A},
    {"addcarry.32", XI_ADDCARRY, 0}, {"addcarry.64", XI_ADDCARRY, 0}, {"subborrow.32", XI_SUBBORROW, 0}, {"subborrow.64", XI_SUBBORROW, 0},
    {"rdtsc", XI_RDTSC, 0}, {"sse.stmxcsr", XI_STMXCSR, 0}, {"sse.ldmxcsr", XI_LDMXCSR, 0}, {"umonitor", XI_UMONITOR, 0}, {"tpause", XI_WAIT, E_66 | E_0F | 0xAE}, {"umwait", XI_WAIT, E_F2 | E_0F | 0xAE},
    {"sse42.crc32.32.8", XI_CRC, E_F2 | E_0F38 | 0xF0 | E_BRM}, {"sse42.crc32.32.32", XI_CRC, E_F2 | E_0F38 | 0xF1},
    {"sse42.crc32.64.64", XI_CRC, E_F2 | E_0F38 | 0xF1 | E_W}, {"sse.sfence", XI_BYTES, 0x0FAEF8}, {"sse2.lfence", XI_BYTES, 0x0FAEE8},
    {"sse2.mfence", XI_BYTES, 0x0FAEF0}, {"sse2.pause", XI_BYTES, 0xF390}, {"sse2.clflush", XI_CLFLUSH, 0}, {"vcvtps2ph.128", XI_PS2PH, 0},
    {"sse42.crc32.32.16", XI_CRC16, E_F2 | E_0F38 | 0xF1}, {"sse41.phminposuw", XI_ONE, E_66 | E_0F38 | 0x41},
    {"sse2.cvtsd2ss", XI_TWO, E_F2 | E_0F | 0x5A}, {"sse3.addsub.ps", XI_TWO, E_F2 | E_0F | 0xD0}, {"sse3.addsub.pd", XI_TWO, E_66 | E_0F | 0xD0},
    {"sse3.hadd.ps", XI_TWO, E_F2 | E_0F | 0x7C}, {"sse3.hadd.pd", XI_TWO, E_66 | E_0F | 0x7C}, {"sse3.hsub.ps", XI_TWO, E_F2 | E_0F | 0x7D},
    {"sse3.hsub.pd", XI_TWO, E_66 | E_0F | 0x7D},
};

}  // namespace

namespace {

// The VShift that does by a constant what this instruction does by a register, or 0.
u32 shift_by_constant(Enc e) {
    switch (e) {
        case X_PSLLW: return VS_PSLLW;
        case X_PSLLD: return VS_PSLLD;
        case X_PSLLQ: return VS_PSLLQ;
        case X_PSRLW: return VS_PSRLW;
        case X_PSRLD: return VS_PSRLD;
        case X_PSRLQ: return VS_PSRLQ;
        case X_PSRAW: return VS_PSRAW;
        case X_PSRAD: return VS_PSRAD;
        default: return 0;
    }
}

}  // namespace

u32 find_x86_intrinsic(Str name) {
    for (u32 k = 0; k < sizeof(X86_ENTRIES) / sizeof(X86_ENTRIES[0]); k++) {
        if (name_is(name, X86_ENTRIES[k].name)) return k;
    }
    return ~0u;
}

u32 x86_registers(u32 entry) {
    switch (X86_ENTRIES[entry].shape) {
        case XI_TWO: case XI_ONE: case XI_ONE_BYTE: case XI_TWO_BYTE: case XI_TO_GENERAL: case XI_COMPARE_FLOAT: case XI_COMPARE_DOUBLE: case XI_PTEST: case XI_BYTES: return 0;
        case XI_BLEND: return reg_bit(XMM0);
        default: return ~0u;
    }
}

bool x86_in_place(u32 entry) {
    const u8 shape = X86_ENTRIES[entry].shape;
    return shape == XI_BLEND || shape == XI_TWO || shape == XI_TWO_BYTE || shape == XI_ONE || shape == XI_ONE_BYTE;
}

bool x86_takes_signs(u32 entry) {
    const X86Entry& e = X86_ENTRIES[entry];
    return e.shape == XI_TO_GENERAL && (e.code == (E_0F | 0x50) || e.code == (E_66 | E_0F | 0x50) || e.code == (E_66 | E_0F | 0xD7));
}

bool x86_gives_number(u32 entry) { return X86_ENTRIES[entry].shape == XI_TO_GENERAL; }

bool gen_x86_intrinsic(FnCg* c, u32 i, const Inst& inst, const CallWords* call, const CallArg* args, u32 entry) {
    Asm* a = &c->a;
    const X86Entry* e = &X86_ENTRIES[entry];
    auto consume_all = [&]() {
        for (u32 k = 0; k < call->arg_count; k++) consume(c, args[k].value);
    };
    auto byte_of = [&](u32 k) {
        i64 v = 0;
        if (!const_int(c, args[k].value, args[k].type, &v)) cg_fail(c, "an instruction whose constant is not one");
        return static_cast<u8>(v);
    };
    auto store_mxcsr = [&](Reg extension) {
        x_rm(a, E_0F | 0xAE, extension, use_address(c, args[0].value));
        consume_all();
    };
    switch (e->shape) {
        case XI_TWO: case XI_TWO_BYTE: {
            i64 by = 0;
            if (const u32 shift = shift_by_constant(e->code); shift && type_info(c, args[1].type).cls == C_GPR && const_int(c, args[1].value, args[1].type, &by)) {
                Reg from = use_reg(c, args[0].value, args[0].type);
                consume_all();
                Reg to = def_reg(c, i, from);
                move_x(c, to, from);
                // (By more than there are bits is by all of them.)
                x_vshift(a, static_cast<VShift>(shift), to, static_cast<u8>(min_of<u32>(static_cast<u32>(by), 255)));
                def_done(c, i);
                return true;
            }
            Reg x = use_reg(c, args[0].value, args[0].type), y = XSCRATCH;
            if (e->shape == XI_TWO && type_info(c, args[1].type).cls == C_XMM && args[1].value != args[0].value) {
                const XmmOrMem other = use_xmm_or_mem(c, args[1].value, args[1].type);
                consume_all();
                Reg to = def_reg(c, i, x);
                if (other.reg == NO_REG) {
                    move_x(c, to, x);
                    x_rm(a, e->code, to, other.m);
                } else {
                    sse_three(c, e->code, to, x, other.reg);
                }
                def_done(c, i);
                return true;
            }
            if (type_info(c, args[1].type).cls == C_GPR) x_rr(a, X_MOVD_TO_XMM, XSCRATCH, use_reg(c, args[1].value, args[1].type));
            else y = use_reg(c, args[1].value, args[1].type);
            u8 byte = e->shape == XI_TWO_BYTE ? byte_of(2) : u8{0};
            consume_all();
            Reg to = def_reg(c, i, x);
            if (to == y && to != x) {
                x_rr(a, X_MOVAPS, XSCRATCH, y);
                y = XSCRATCH;
            }
            if (to != x) x_rr(a, X_MOVAPS, to, x);
            if (e->shape == XI_TWO) x_rr(a, e->code, to, y);
            else x_rri(a, e->code, to, y, byte);
            def_done(c, i);
            return true;
        }
        case XI_ONE: case XI_ONE_BYTE: {
            Reg x = use_reg(c, args[0].value, args[0].type);
            u8 byte = e->shape == XI_ONE_BYTE ? byte_of(1) : u8{0};
            consume_all();
            Reg to = def_reg(c, i, x);
            // (An instruction of one element keeps the others of its destination, which are x's.)
            if (to != x && (e->code & E_PREFIX) >= E_F3 && e->shape == XI_ONE) x_rr(a, X_MOVAPS, to, x);
            if (e->shape == XI_ONE) x_rr(a, e->code, to, x);
            else x_rri(a, e->code, to, x, byte);
            def_done(c, i);
            return true;
        }
        case XI_PCMPISTRI: case XI_PCMPISTRI_CC: {
            claim(c, RCX);
            Reg x = use_reg(c, args[0].value, args[0].type), y = use_reg(c, args[1].value, args[1].type);
            x_rri(a, E_66 | E_0F3A | 0x63, x, y, byte_of(2));
            consume_all();
            Reg to = def_reg(c, i);
            if (e->shape == XI_PCMPISTRI) {
                mov_rr(a, 4, to, RCX);
            } else {
                setcc(a, static_cast<Cond>(e->code), to);
                x_rr(a, X_MOVZX8, to, to);
            }
            def_done(c, i, VF_ZX);
            return true;
        }
        case XI_PCMPISTRM: {
            claim(c, XMM0);
            Reg x = use_reg(c, args[0].value, args[0].type), y = use_reg(c, args[1].value, args[1].type);
            x_rri(a, E_66 | E_0F3A | 0x62, x, y, byte_of(2));
            consume_all();
            Reg to = def_reg(c, i);
            if (to != XMM0) x_rr(a, X_MOVAPS, to, XMM0);
            def_done(c, i);
            return true;
        }
        case XI_BLEND: {
            load_fixed(c, XMM0, args[2].value, args[2].type);
            Reg x = use_reg(c, args[0].value, args[0].type);
            const XmmOrMem y = args[1].value == args[0].value ? XmmOrMem{{}, x} : use_xmm_or_mem(c, args[1].value, args[1].type);
            consume_all();
            Reg to = def_reg(c, i, x);
            const Reg in = to == XMM0 || (to == y.reg && to != x) ? XSCRATCH : to;
            move_x(c, in, x);
            x_ro(c, e->code, in, y);
            move_x(c, to, in);
            def_done(c, i);
            return true;
        }
        case XI_TO_GENERAL: {
            Reg x = use_reg(c, args[0].value, args[0].type);
            consume_all();
            Reg to = def_reg(c, i);
            x_rr(a, e->code, to, x);
            def_done(c, i, VF_ZX);
            return true;
        }
        case XI_COMPARE_FLOAT: case XI_COMPARE_DOUBLE: {
            Reg x = use_reg(c, args[0].value, args[0].type), y = use_reg(c, args[1].value, args[1].type);
            consume_all();
            Flags fl = fp_compare_flags(c, e->code, e->shape == XI_COMPARE_FLOAT ? 4 : 8, x, y);
            Reg to = def_reg(c, i);
            flags_to_reg(c, fl, to);
            def_done(c, i, VF_ZX);
            return true;
        }
        case XI_PTEST: {
            x_rr(a, E_66 | E_0F38 | 0x17, use_reg(c, args[0].value, args[0].type), use_reg(c, args[1].value, args[1].type));
            consume_all();
            Reg to = def_reg(c, i);
            setcc(a, static_cast<Cond>(e->code), to);
            x_rr(a, X_MOVZX8, to, to);
            def_done(c, i, VF_ZX);
            return true;
        }
        case XI_ADDCARRY: case XI_SUBBORROW: {
            // { i8 carry out, the sum } of (i8 carry in, x, y).
            u32 size = type_info(c, args[1].type).size;
            Reg sum = take_g(c);
            Reg carry = use_reg(c, args[0].value, args[0].type), y = use_reg(c, args[2].value, args[2].type);
            load_to(c, sum, args[1].value, args[1].type);
            mov_rr(a, 4, SCRATCH, carry);
            alu_ri(a, ALU_ADD, 1, SCRATCH, -1);  // (the carry flag, when it was not 0)
            alu_rr(a, e->shape == XI_ADDCARRY ? ALU_ADC : ALU_SBB, size, sum, y);
            setcc(a, CC_B, SCRATCH);
            consume_all();
            Mem to = def_mem(c, i);
            mov_mr(a, 1, to, SCRATCH);
            mov_mr(a, size, mem_plus(to, static_cast<i32>(type_member_offset(c->m, inst.type, 1))), sum);
            return true;
        }
        case XI_RDTSC: {
            static constexpr u8 rdtsc[] = {0x0F, 0x31};
            claim(c, RAX);
            claim(c, RDX);
            x_bytes(a, rdtsc, 2);
            shift_ri(a, SH_SHL, 8, RDX, 32);
            alu_rr(a, ALU_OR, 8, RAX, RDX);
            def_from(c, i, RAX);
            return true;
        }
        case XI_STMXCSR: store_mxcsr(3); return true;
        case XI_LDMXCSR: store_mxcsr(2); return true;
        case XI_CLFLUSH: store_mxcsr(7); return true;
        case XI_CRC: case XI_CRC16: {
            Reg sum = take_g(c), y = use_reg(c, args[1].value, args[1].type);
            load_to(c, sum, args[0].value, args[0].type);
            static constexpr u8 of_16_bits = 0x66;
            if (e->shape == XI_CRC16) x_bytes(a, &of_16_bits, 1);
            x_rr(a, e->code, sum, y);
            consume_all();
            def_from(c, i, sum);
            return true;
        }
        case XI_PS2PH: {
            load_fixed(c, XMM1, args[0].value, args[0].type);
            claim(c, XMM0);
            vcvtps2ph(a, XMM0, XMM1, byte_of(1));
            consume_all();
            def_from(c, i, XMM0);
            return true;
        }
        case XI_BYTES: {
            u8 bytes[4] = {};
            u32 n = 0;
            for (u32 k = 4; k-- > 0;) {
                if (n || e->code >> (8 * k) & 0xFF) bytes[n++] = static_cast<u8>(e->code >> (8 * k));
            }
            x_bytes(a, bytes, n);
            return true;
        }
        case XI_UMONITOR:
            x_rr(a, E_F3 | E_0F | 0xAE, 6, use_reg(c, args[0].value, args[0].type));
            consume_all();
            return true;
        case XI_WAIT: {
            Reg how = use_reg(c, args[0].value, args[0].type);
            if (how == RAX || how == RDX) {
                mov_rr(a, 4, SCRATCH, how);
                how = SCRATCH;
            }
            load_fixed(c, RDX, args[1].value, args[1].type);
            load_fixed(c, RAX, args[2].value, args[2].type);
            x_rr(a, e->code, 6, how);
            consume_all();
            Reg to = def_reg(c, i);
            setcc(a, CC_B, to);
            x_rr(a, X_MOVZX8, to, to);
            def_done(c, i, VF_ZX);
            return true;
        }
        default: return false;
    }
}

}  // namespace uc::be
