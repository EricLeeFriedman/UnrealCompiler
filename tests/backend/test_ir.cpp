// Unit tests for the backend's IR: what the reader builds from LLVM IR text, what the printer
// writes back, and what the verifier refuses. (Whole modules are covered by `ucc-backend roundtrip`
// over tests/ir/cases and by the printed-O2 runs of the backend suites: docs/backend-testing.md.)
#include "backend/blake3.h"
#include "backend/ir.h"
#include "backend/ir_print.h"
#include "backend/ir_read.h"
#include "backend/ir_verify.h"
#include "backend/metadata.h"
#include "base/thread_arenas.h"
#include "test.h"

#include <cstdio>

using namespace uc;
using namespace uc::be;

namespace {

struct Fixture {
    Arena arena;
    Module module;
    ReadError read_error;
    VerifyError verify_error;
};

// Reads `source` into the fixture's module. False when the reader refuses it.
bool read(Fixture* fx, const char* source) {
    if (!fx->arena.base) {
        if (!thread_arenas_ready() && !thread_arenas_init()) return false;
        if (!arena_init(&fx->arena, {.reserve_size = megabytes(256), .name = "backend test"}) || !module_init(&fx->module)) return false;
    } else {
        module_reset(&fx->module);
    }
    u64 len = strlen(source);
    char* copy = push_array<char>(&fx->arena, len + 16);
    memcpy(copy, source, len);
    memset(copy + len, 0, 16);
    return ir_read(&fx->module, Str{copy, len}, &fx->arena, &fx->read_error);
}

bool verify(Fixture* fx) { return ir_verify(&fx->module, &fx->arena, &fx->verify_error); }

void end(Fixture* fx) {
    module_destroy(&fx->module);
    arena_destroy(&fx->arena);
    thread_arenas_shutdown();
}

bool contains(const char* text, const char* part) { return strstr(text, part) != nullptr; }

const char* const SUM = R"(target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@table = dso_local global [3 x i32] [i32 1, i32 2, i32 3], align 4
@second = dso_local global ptr getelementptr (i8, ptr @table, i64 4), align 8

define dso_local i32 @sum(i32 %n) {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %total = phi i32 [ 0, %entry ], [ %added, %loop ]
  %wide = sext i32 %i to i64
  %scaled = shl i64 %wide, 2
  %at = getelementptr i8, ptr @table, i64 %scaled
  %value = load i32, ptr %at, align 4
  %added = add nsw i32 %total, %value
  %next = add i32 %i, 1
  %more = icmp slt i32 %next, %n
  br i1 %more, label %loop, label %done
done:
  ret i32 %added
}
)";

}  // namespace

TEST(ir_sizes_are_the_ones_the_layout_states) {
    CHECK_EQ(sizeof(Inst), 16u);
    CHECK_EQ(sizeof(Block), 8u);
    CHECK_EQ(sizeof(Reloc), 16u);
    CHECK_EQ(sizeof(Type), 24u);
    CHECK_EQ(sizeof(Operand), 4u);
}

TEST(ir_reader_builds_flat_tables) {
    Fixture fx = {};
    REQUIRE(read(&fx, SUM));
    REQUIRE(verify(&fx));
    Module* m = &fx.module;
    // (Entry 0 of each table is the "none" entry.)
    REQUIRE(m->functions.count == 2);
    const Function* f = &m->functions.data[1];
    CHECK_EQ(f->arg_count, 1u);
    CHECK_EQ(f->block_count, 3u);
    // The parameter, then 1 + 10 + 1 instructions.
    CHECK_EQ(f->inst_count, 13u);
    Slice<Inst> insts = function_insts(m, f);
    Slice<Block> blocks = function_blocks(m, f);
    CHECK_EQ(insts[0].op, u8{OP_ARG});
    CHECK_EQ(blocks[1].first_inst, 2u);
    CHECK_EQ(blocks[1].inst_count, 10u);
    // `getelementptr i8` is a pointer plus a byte count, with no words on the side.
    CHECK_EQ(insts[6].op, u8{OP_PTRADD});
    CHECK_EQ(op_kind(insts[6].a), u32{OPK_GLOBAL});
    // A small integer sits in the operand itself.
    CHECK_EQ(insts[5].op, u8{OP_SHL});
    CHECK_EQ(op_kind(insts[5].b), u32{OPK_IMM});
    CHECK_EQ(op_imm_value(insts[5].b), i64{2});
    // A value is named by the index of the instruction that makes it, plus one.
    CHECK_EQ(insts[8].op, u8{OP_ADD});
    CHECK_EQ(insts[8].b, op_value(7 + 1));
    CHECK((insts[8].flags & F_NSW) != 0);
    // A variable's initializer is its bytes; an address in it is a relocation.
    REQUIRE(m->variables.count == 3);
    const Variable& table = m->variables.data[1];
    CHECK_EQ(table.size, u64{12});
    CHECK_EQ(m->data.data[table.data + 4], u8{2});
    const Variable& second = m->variables.data[2];
    REQUIRE(second.reloc_count == 1);
    CHECK_EQ(m->relocs.data[second.first_reloc].addend, i64{4});
    CHECK_EQ(m->relocs.data[second.first_reloc].symbol, table.symbol);
    end(&fx);
}

TEST(ir_print_reads_back_to_the_same_text) {
    Fixture fx = {};
    REQUIRE(read(&fx, SUM));
    Arena out = {};
    REQUIRE(arena_init(&out, {.reserve_size = megabytes(16), .name = "printed"}));
    Str first = ir_print(&fx.module, &out);
    memset(push_array<char>(&out, 16), 0, 16);
    CHECK(contains(first.data, "getelementptr i8, ptr @table, i64 %v"));
    CHECK(contains(first.data, "@second = dso_local global ptr getelementptr (i8, ptr @table, i64 4), align 8"));
    module_reset(&fx.module);
    REQUIRE(ir_read(&fx.module, first, &fx.arena, &fx.read_error));
    REQUIRE(verify(&fx));
    Str second = ir_print(&fx.module, &out);
    CHECK_EQ(first.len, second.len);
    CHECK(first.len == second.len && memcmp(first.data, second.data, first.len) == 0);
    arena_destroy(&out);
    end(&fx);
}

TEST(ir_reader_names_the_place_it_stopped) {
    Fixture fx = {};
    CHECK(!read(&fx, "define i32 @f() {\n  %x = frobnicate i32 1\n  ret i32 %x\n}\n"));
    CHECK_EQ(fx.read_error.line, 2u);
    CHECK(fx.read_error.message[0] != 0);
    CHECK(!read(&fx, "define i32 @f() {\n  br label %nowhere\n}\n"));
    CHECK(contains(fx.read_error.message, "never defined"));
    end(&fx);
}

TEST(ir_instructions_after_a_terminator_are_a_block_nothing_reaches) {
    Fixture fx = {};
    REQUIRE(read(&fx, "define void @f() {\nentry:\n  br label %out\n  br label %entry\nout:\n  ret void\n}\n"));
    REQUIRE(verify(&fx));
    CHECK_EQ(fx.module.functions.data[1].block_count, 3u);
    end(&fx);
}

TEST(ir_names_survive_the_name_table_growing) {
    // Each phi names a value defined after it, so the table of names gains an entry while the
    // phi's own name waits to be defined; with enough blocks the table grows at such a moment
    // (the two values in the entry block make the first growth fall on a phi).
    Fixture fx = {};
    Arena text = {};
    REQUIRE(arena_init(&text, {.reserve_size = megabytes(16), .name = "test text"}));
    char* source = push_array<char>(&text, 400 * 160 + 256);
    int at = snprintf(source, 256, "define i32 @f() {\nentry:\n  %%pad0 = add i32 0, 0\n  %%pad1 = add i32 0, 0\n  br label %%b0\n");
    const int blocks = 400;
    for (int i = 0; i < blocks; i++) {
        at += snprintf(source + at, 160, "b%d:\n  %%v%d = phi i32 [ %%w%d, %%b%d ]\n  %%w%d = add i32 %%v%d, 1\n  br label %%b%d\n", i, i, i, i, i, i, i + 1);
    }
    snprintf(source + at, 160, "b%d:\n  ret i32 %%w%d\n}\n", blocks, blocks - 1);
    REQUIRE(read(&fx, source));
    REQUIRE(verify(&fx));
    CHECK_EQ(fx.module.functions.data[1].block_count, u32{blocks + 2});
    arena_destroy(&text);
    end(&fx);
}

// Two lines, one of them of a call inlined into the other; a node numbered far above the rest, as the
// linker options of cc_compile.cpp are; and a name with escapes.
const char* const LINES = R"(declare void @llvm.dbg.declare(metadata, metadata, metadata)
define dso_local i32 @f(i32 %n) !dbg !4 {
  %x = alloca i32, align 4
  %"y y" = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %x, metadata !9, metadata !DIExpression()), !dbg !7
  #dbg_declare(ptr %"y y", !10, !DIExpression(DW_OP_deref), !7)
  #dbg_declare(ptr %x, !10, !DIExpression(DW_OP_plus_uconst, 8), !7)
  %a = add i32 %n, 1
  %b = add i32 %a, 2, !dbg !7
  %c = add i32 %b, 3, !dbg !8
  ret i32 %c, !dbg !7
}
!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!1}
!llvm.linker.options = !{!1073741824}
!8 = !DILocation(line: 90, scope: !5, inlinedAt: !7)
!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !2, producer: "uc")
!1 = !{i32 2, !"CodeView", i32 1}
!2 = !DIFile(filename: "a\5Cb, (c).cpp", directory: "/d")
!4 = distinct !DISubprogram(name: "f", scope: !2, file: !2, line: 3, flags: DIFlagPrototyped | DIFlagThunk, unit: !0)
!5 = distinct !DISubprogram(name: "g", scope: !2, file: !2, line: 80, unit: !0)
!7 = !DILocation(line: 12, column: 5, scope: !4)
!9 = !DILocalVariable(name: "x", arg: 1, scope: !4)
!10 = !DILocalVariable(name: "y", scope: !4)
!1073741824 = !{!"/DEFAULTLIB:libcmt.lib"}
)";

TEST(ir_reader_keeps_lines_and_metadata) {
    Fixture fx = {};
    CHECK(read(&fx, LINES));
    const Module& m = fx.module;
    CHECK_EQ(m.compile_unit, 1u);
    CHECK_EQ(m.functions.data[1].subprogram, 5u);
    CHECK_EQ(m.metadata.count, 11u);
    CHECK_EQ(m.inst_locs.count, m.insts.count);
    u32 first = m.functions.data[1].first_inst, count = m.functions.data[1].inst_count;
    const u32 wanted[4] = {0, 12, 90, 12};
    for (u32 i = 0; i < 4; i++) CHECK_EQ(m.debug_locs.data[m.inst_locs.data[first + count - 4 + i]].line, wanted[i]);
    const DebugLoc inlined = m.debug_locs.data[m.inst_locs.data[first + count - 2]];
    CHECK_EQ(inlined.scope, 6u);
    REQUIRE(inlined.site == 1 && m.debug_sites.count == 2);
    CHECK_EQ(m.debug_sites.data[1].function, 6u);
    CHECK_EQ(m.debug_sites.data[1].loc, m.inst_locs.data[first + count - 1]);
    CHECK_EQ(m.debug_locs.data[m.inst_locs.data[first + count - 1]].site, 0u);

    // The two variables; the third is not at the start of its slot.
    const Function& f = m.functions.data[1];
    REQUIRE(f.debug_var_count == 2 && m.debug_vars.count == 2);
    CHECK_EQ(m.debug_vars.data[0].slot, 1u);
    CHECK_EQ(m.debug_vars.data[0].node, 10u);
    CHECK_EQ(m.debug_vars.data[1].slot, 2u);
    CHECK_EQ(m.debug_vars.data[1].node, 11u | DEBUG_VAR_POINTER);

    Str file = md_line(&m, 3);
    CHECK(str_eq(md_kind(file), str_lit("DIFile")));
    CHECK(str_eq(md_string(&fx.arena, md_field(file, str_lit("filename"))), str_lit("a\\b, (c).cpp")));
    CHECK(str_eq(md_field(file, str_lit("directory")), str_lit("/d")));
    CHECK_EQ(md_field(file, str_lit("line")).len, 0u);
    Str flags = md_field(md_line(&m, 5), str_lit("flags"));
    CHECK(md_has_flag(flags, str_lit("DIFlagThunk")) && !md_has_flag(flags, str_lit("DIFlag")));
    CHECK_EQ(md_line(&m, 4).len, 0u);     // no such node
    CHECK_EQ(md_line(&m, 1000).len, 0u);  // nor this one

    // Not a module for CodeView: nothing is kept, in tables that were used before.
    CHECK(read(&fx, SUM));
    CHECK_EQ(m.compile_unit, 0u);
    CHECK_EQ(m.inst_locs.count + m.metadata.count + m.debug_locs.count + m.debug_vars.count, 0u);
    end(&fx);
}

// The vectors of the BLAKE3 specification: bytes that count from 0 to 250 and start again.
TEST(blake3_is_the_one_of_its_specification) {
    u8 data[3072];  // plain-data-ok: filled below
    for (u32 i = 0; i < sizeof(data); i++) data[i] = static_cast<u8>(i % 251);
    struct Vector {
        u32 size;
        u8 hash[8];
    };
    const Vector vectors[] = {
        {0, {0xAF, 0x13, 0x49, 0xB9, 0xF5, 0xF9, 0xA1, 0xA6}},
        {1024, {0x42, 0x21, 0x47, 0x39, 0xF0, 0x95, 0xA4, 0x06}},
        {1025, {0xD0, 0x02, 0x78, 0xAE, 0x47, 0xEB, 0x27, 0xB3}},
        {2048, {0xE7, 0x76, 0xB6, 0x02, 0x8C, 0x7C, 0xD2, 0x2A}},
        {3072, {0xB9, 0x8C, 0xB0, 0xFF, 0x36, 0x23, 0xBE, 0x03}},
    };
    for (const Vector& v : vectors) {
        u64 hash = blake3_64(data, v.size);
        CHECK(memcmp(&hash, v.hash, 8) == 0);
    }
}

TEST(ir_verifier_refuses_broken_functions) {
    Fixture fx = {};
    REQUIRE(read(&fx, SUM));
    Module* m = &fx.module;
    const Function* f = &m->functions.data[1];
    Inst* insts = m->insts.data + f->first_inst;

    // An operand that names no instruction of the function.
    Inst saved = insts[8];
    insts[8].b = op_value(f->inst_count + 1);
    CHECK(!verify(&fx));
    CHECK(contains(fx.verify_error.message, "no value of the function"));
    CHECK(contains(fx.verify_error.message, "sum"));
    insts[8] = saved;

    // An operand of the wrong type: the i64 where the i32 belongs.
    insts[8].b = op_value(4 + 1);
    CHECK(!verify(&fx));
    CHECK(contains(fx.verify_error.message, "another type"));
    insts[8] = saved;

    // A terminator in the middle of a block.
    saved = insts[7];
    insts[7].op = OP_UNREACHABLE;
    insts[7].type = T_VOID;
    CHECK(!verify(&fx));
    insts[7] = saved;

    // A block with no terminator.
    saved = insts[11];
    insts[11] = insts[9];
    CHECK(!verify(&fx));
    insts[11] = saved;

    // A branch to a block the function does not have.
    saved = insts[1];
    insts[1].a = 3;
    CHECK(!verify(&fx));
    CHECK(contains(fx.verify_error.message, "block that does not exist"));
    insts[1] = saved;

    CHECK(verify(&fx));
    end(&fx);
}
