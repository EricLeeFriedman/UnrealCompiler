// Unit tests for the wire protocol, the config parser and the argument reader. Any platform.
#include "base/arena.h"
#include "server/args.h"
#include "server/cc_args.h"
#include "server/config.h"
#include "server/protocol.h"

#include <cstdio>
#include <cstring>
#include <initializer_list>

using namespace uc;
using namespace uc::ucc;

static int g_failures;
#define CHECK(x)                                                    \
    do {                                                            \
        if (!(x)) {                                                 \
            printf("FAILED %s:%d: %s\n", __FILE__, __LINE__, #x); \
            ++g_failures;                                           \
        }                                                           \
    } while (0)

static Bytes str(const char* s) { return {reinterpret_cast<const u8*>(s), strlen(s) + 1}; }
static Bytes raw(const char* s) { return {reinterpret_cast<const u8*>(s), strlen(s)}; }
static bool same(Bytes a, Bytes b) { return a.size == b.size && (a.size == 0 || !memcmp(a.data, b.data, a.size)); }
static bool same(Bytes a, const char* text) { return same(a, raw(text)); }

static RequestFields sample_fields() {
    RequestFields f = {};
    f.kind = RequestKind::Compile;
    f.char_size = 1;
    f.compiler = str("/usr/bin/clang");
    f.cwd = str("/work");
    f.args = {reinterpret_cast<const u8*>("-c\0a b.cpp\0"), 11};
    f.env = {reinterpret_cast<const u8*>("A=1\0B=two\0"), 10};
    f.stdout_handle = 0x1234;
    f.stderr_handle = 0x5678;
    f.client_pid = 42;
    f.priority_class = 0x4000;
    return f;
}

static void test_request_round_trip(Arena* arena) {
    RequestFields f = sample_fields();
    Bytes wire = encode_request(arena, f);
    CHECK(wire.size == sizeof(RequestHeader) + f.compiler.size + f.cwd.size + f.args.size + f.env.size);

    RequestHeader header = {};
    memcpy(&header, wire.data, sizeof(header));
    CHECK(validate_request_header(header, 1) == Status::Ok);
    CHECK(header.total_size == wire.size);
    CHECK(header.env_hash == hash_bytes(f.env));

    Request request = {};
    Bytes payload = {wire.data + sizeof(header), wire.size - sizeof(header)};
    CHECK(decode_request(header, payload, &request) == Status::Ok);
    CHECK(same(request.compiler, f.compiler));
    CHECK(same(request.cwd, f.cwd));
    CHECK(same(request.args, f.args));
    CHECK(same(request.env, f.env));
    CHECK(request.header.stdout_handle == 0x1234 && request.header.stderr_handle == 0x5678);
    CHECK(request.header.client_pid == 42 && request.header.priority_class == 0x4000);
}

static void test_request_rejects(Arena* arena) {
    Bytes wire = encode_request(arena, sample_fields());
    RequestHeader good = {};
    memcpy(&good, wire.data, sizeof(good));
    Bytes payload = {wire.data + sizeof(good), wire.size - sizeof(good)};
    Request request = {};

    RequestHeader h = good;
    h.magic ^= 1;
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    h = good;
    h.version = kProtocolVersion + 1;
    CHECK(validate_request_header(h, 1) == Status::BadVersion);

    h = good;
    CHECK(validate_request_header(h, 2) == Status::BadRequest);  // char size of another platform

    h = good;
    h.total_size = kMaxRequestSize + 1;
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    h = good;
    h.total_size = sizeof(RequestHeader) - 1;
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    h = good;
    h.args_size += 1;  // sections no longer add up to total_size
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    h = good;
    h.compiler_size = 0xFFFFFFFFu;  // must not overflow the sum
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    h = good;
    h.kind = 0;
    CHECK(validate_request_header(h, 1) == Status::BadRequest);
    h.kind = 99;
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    h = good;  // a compile needs a compiler
    h.cwd_size += h.compiler_size;
    h.compiler_size = 0;
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    // Payload checks: wrong env hash, and a string section that is not NUL-terminated.
    h = good;
    h.env_hash ^= 1;
    CHECK(decode_request(h, payload, &request) == Status::BadRequest);

    u8* copy = push_array<u8>(arena, payload.size);
    memcpy(copy, payload.data, payload.size);
    copy[good.compiler_size - 1] = 'x';
    CHECK(decode_request(good, {copy, payload.size}, &request) == Status::BadRequest);

    CHECK(decode_request(good, {payload.data, payload.size - 1}, &request) == Status::BadRequest);
}

static void test_wide_sections(Arena* arena) {
    // Two-byte characters: a section must be a whole number of characters ending in a wide NUL.
    static const u8 wide_ok[] = {'c', 0, 'l', 0, 0, 0};
    static const u8 wide_half_nul[] = {'c', 0, 'l', 0, 0, 1};
    RequestFields f = {};
    f.kind = RequestKind::Compile;
    f.char_size = 2;
    f.compiler = {wide_ok, sizeof(wide_ok)};
    f.cwd = {wide_ok, sizeof(wide_ok)};
    Bytes wire = encode_request(arena, f);
    RequestHeader header = {};
    memcpy(&header, wire.data, sizeof(header));
    Request request = {};
    CHECK(validate_request_header(header, 2) == Status::Ok);
    CHECK(decode_request(header, {wire.data + sizeof(header), wire.size - sizeof(header)}, &request) == Status::Ok);

    f.cwd = {wide_half_nul, sizeof(wide_half_nul)};
    wire = encode_request(arena, f);
    memcpy(&header, wire.data, sizeof(header));
    CHECK(decode_request(header, {wire.data + sizeof(header), wire.size - sizeof(header)}, &request) ==
          Status::BadRequest);

    f.cwd = {wide_ok, sizeof(wide_ok) - 1};  // odd byte count
    wire = encode_request(arena, f);
    memcpy(&header, wire.data, sizeof(header));
    CHECK(decode_request(header, {wire.data + sizeof(header), wire.size - sizeof(header)}, &request) ==
          Status::BadRequest);
}

static void test_non_compile_requests(Arena* arena) {
    for (RequestKind kind : {RequestKind::Ping, RequestKind::Stats, RequestKind::Shutdown}) {
        RequestFields f = {};
        f.kind = kind;
        f.char_size = 1;
        Bytes wire = encode_request(arena, f);
        CHECK(wire.size == sizeof(RequestHeader));
        RequestHeader header = {};
        memcpy(&header, wire.data, sizeof(header));
        CHECK(validate_request_header(header, 1) == Status::Ok);
        Request request = {};
        CHECK(decode_request(header, {wire.data + sizeof(header), 0}, &request) == Status::Ok);
    }
}

static void test_response(Arena* arena) {
    Bytes wire = encode_response(arena, Status::Ok, 3, 0, raw("hello"), 1000, 900, 800);
    ResponseHeader header = {};
    memcpy(&header, wire.data, sizeof(header));
    CHECK(validate_response_header(header));
    CHECK(header.exit_code == 3 && header.text_size == 5 && header.server_ns == 1000 && header.child_ns == 900 &&
          header.child_cpu_ns == 800);
    CHECK(same({wire.data + sizeof(header), header.text_size}, "hello"));

    ResponseHeader h = header;
    h.magic = 0;
    CHECK(!validate_response_header(h));
    h = header;
    h.text_size += 1;
    CHECK(!validate_response_header(h));
    h = header;
    h.total_size = kMaxResponseSize + 1;
    CHECK(!validate_response_header(h));
    h = header;
    h.version = kProtocolVersion + 7;
    CHECK(!validate_response_header(h));
    h.status = static_cast<u16>(Status::BadVersion);  // a newer server can still say "wrong version"
    CHECK(validate_response_header(h));

    wire = encode_response(arena, Status::SpawnFailed, -1, 2, {}, 5, 0, 0);
    memcpy(&header, wire.data, sizeof(header));
    CHECK(validate_response_header(header) && header.status == static_cast<u16>(Status::SpawnFailed));
    CHECK(header.exit_code == -1 && header.os_error == 2 && header.total_size == sizeof(header));
}

static void test_config() {
    Config c = parse_config(raw("\xEF\xBB\xBF# comment\r\n"
                                "real_compiler = C:\\Program Files\\LLVM\\bin\\clang-cl.exe\r\n"
                                "\r\n"
                                "  server=D:\\x\\ucc-server.exe  \n"
                                "endpoint = \\\\.\\pipe\\p=q\n"
                                "start_timeout_ms = 250\n"
                                "pch_debug_info = 1\n"
                                "future_key = ignored\n"));
    CHECK(c.error_line == 0);
    CHECK(same(c.real_compiler, "C:\\Program Files\\LLVM\\bin\\clang-cl.exe"));
    CHECK(same(c.server, "D:\\x\\ucc-server.exe"));
    CHECK(same(c.endpoint, "\\\\.\\pipe\\p=q"));  // only the first '=' splits
    CHECK(c.start_timeout_ms == 250);
    CHECK(c.pch_debug_info == 1);

    c = parse_config(raw(""));
    CHECK(c.error_line == 0 && c.real_compiler.size == 0 && c.start_timeout_ms == 5000 && c.pch_debug_info == 0);

    c = parse_config(raw("pch_debug_info = yes\n"));
    CHECK(c.error_line == 1 && c.pch_debug_info == 0);

    c = parse_config(raw("real_compiler = a\nthis line has no equals sign\nserver = b"));
    CHECK(c.error_line == 2);
    CHECK(same(c.real_compiler, "a") && same(c.server, "b"));  // no trailing newline needed

    c = parse_config(raw("start_timeout_ms = soon\n"));
    CHECK(c.error_line == 1 && c.start_timeout_ms == 5000);

    c = parse_config(raw("= value\n"));
    CHECK(c.error_line == 1);

    c = parse_config(raw("frontend = 1\nclang = C:\\LLVM\\bin\\clang.exe\ncache_dir = D:\\c\nfrontend_log = D:\\f.log\n"
                         "frontend_timeout_s = 30\nfrontend_debug_info = 1\n"));
    CHECK(c.error_line == 0 && c.frontend == 1 && c.frontend_timeout_s == 30 && c.frontend_debug_info == 1);
    CHECK(same(c.clang, "C:\\LLVM\\bin\\clang.exe") && same(c.cache_dir, "D:\\c") && same(c.frontend_log, "D:\\f.log"));
    c = parse_config(raw("frontend = on\n"));
    CHECK(c.error_line == 1 && c.frontend == 0);
}

// Arguments in the form the shim captures them on this platform.
static Bytes make_args(Arena* arena, std::initializer_list<const char*> list) {
    u64 total = 0;
    for (const char* s : list) total += strlen(s) + 1;
    os_char* out = push_array<os_char>(arena, total + 1);
    os_char* at = out;
    for (const char* s : list) {
#ifdef _WIN32
        if (at != out) *at++ = L' ';
#endif
        for (; *s; ++s) *at++ = static_cast<os_char>(*s);
#ifndef _WIN32
        *at++ = 0;
#endif
    }
#ifdef _WIN32
    *at++ = 0;
#endif
    return {reinterpret_cast<const u8*>(out), static_cast<u64>(at - out) * kOsCharSize};
}

static void write_file(const char* path, const char* text) {
    FILE* f = fopen(path, "wb");
    CHECK(f != nullptr);
    if (!f) return;
    fwrite(text, 1, strlen(text), f);
    fclose(f);
}

static void test_args(Arena* arena) {
    CHECK(!args_create_pch(arena, {}));
    CHECK(!args_create_pch(arena, make_args(arena, {})));
    CHECK(!args_create_pch(arena, make_args(arena, {"/c", "a.cpp", "/Yupch.h", "/DX=/Yc", "/Y-"})));
    CHECK(args_create_pch(arena, make_args(arena, {"/c", "a.cpp", "/Ycpch.h"})));
    CHECK(args_create_pch(arena, make_args(arena, {"-Ycpch.h", "/c"})));
    CHECK(args_create_pch(arena, make_args(arena, {"/Yc"})));
#ifdef _WIN32
    CHECK(args_create_pch(arena, make_args(arena, {"/c", "\"/Ycdir with space/pch.h\""})));
    CHECK(!args_create_pch(arena, make_args(arena, {"/c", "\"/DTEXT=a /Ycb\""})));
#endif

    // Response files the way UBT writes them: one argument per line, paths in quotes.
    write_file("ucc_args_test_plain.rsp",
               "\"Private/a.cpp\"\r\n@\"ucc_args_test_pch.rsp\"\r\n/Yu\"pch.h\"\r\n/D\"X=/Yc\"\r\n");
    write_file("ucc_args_test_pch.rsp", "\xEF\xBB\xBF\"Private/pch.cpp\"\n/Yc\"pch.h\"\n/Fp\"pch.h.pch\"\n");
    write_file("ucc_args_test space.rsp", "/c -Ycpch.h");
    CHECK(!args_create_pch(arena, make_args(arena, {"@ucc_args_test_plain.rsp", "/nologo"})));  // nested files are not read
    CHECK(args_create_pch(arena, make_args(arena, {"/nologo", "@ucc_args_test_pch.rsp"})));
    CHECK(!args_create_pch(arena, make_args(arena, {"@ucc_args_test_missing.rsp"})));
#ifdef _WIN32
    CHECK(args_create_pch(arena, make_args(arena, {"@\"ucc_args_test_pch.rsp\"", "/nologo"})));
    CHECK(args_create_pch(arena, make_args(arena, {"@\"ucc_args_test space.rsp\""})));
#else
    CHECK(args_create_pch(arena, make_args(arena, {"@ucc_args_test space.rsp"})));
#endif
    remove("ucc_args_test_plain.rsp");
    remove("ucc_args_test_pch.rsp");
    remove("ucc_args_test space.rsp");

    Bytes one = args_append(arena, make_args(arena, {"/c", "a.cpp"}), "/extra");
    CHECK(same(one, make_args(arena, {"/c", "a.cpp", "/extra"})));
#ifndef _WIN32
    CHECK(same(args_append(arena, {}, "/extra"), make_args(arena, {"/extra"})));
#endif
    CHECK(args_create_pch(arena, args_append(arena, make_args(arena, {"/c"}), "/Ycpch.h")));
}

static bool same_list(Slice<Str> got, std::initializer_list<const char*> want) {
    if (got.count != want.size()) return false;
    u64 i = 0;
    for (const char* w : want)
        if (!str_eq(got[i++], str_from_cstr(w))) return false;
    return true;
}

// The frontend route's reading of clang-cl arguments (cc_args.h), checked against what
// tools/pp/clang_args.py and tools/sema/compile_suite.py write_job make of the same arguments.
static void test_cc_args(Arena* arena) {
    // clang_args.split_command_line.
    CHECK(same_list(cc_split(arena, str_lit("  /c  \"a b.cpp\"\t/DX=\"1 2\"\r\n/I\"inc\"")), {"/c", "a b.cpp", "/DX=1 2", "/Iinc"}));
    CHECK(same_list(cc_split(arena, str_lit("a\\\\b \"c\\\"d\" e\\\\\\\\\"f g\" \"\"")), {"a\\\\b", "c\"d", "e\\\\f g", ""}));
    CHECK(same_list(cc_split(arena, str_lit("")), {}));

    // cc_join quotes so that cc_split gives the same arguments back.
    const char* awkward[] = {"plain", "with space", "", "quote\"in", "trail\\", "trail space\\", "D:\\dir\\", "\\\\\"x"};
    Str list[8] = {};
    for (u32 i = 0; i < 8; ++i) list[i] = str_from_cstr(awkward[i]);
    Slice<Str> back = cc_split(arena, cc_join(arena, {list, 8}));
    CHECK(back.count == 8);
    for (u32 i = 0; i < 8 && i < back.count; ++i) CHECK(str_eq(back[i], list[i]));

    // A UBT compile: response file, then the outputs UBT adds outside it.
    write_file("ucc_cc_test.rsp", "\xEF\xBB\xBF\"Private/a.cpp\"\r\n/I \"Public\"\r\n/I\"Classes\"\r\n/imsvc \"C:/VS/include\"\r\n"
                                  "/FI\"SharedPCH.h\"\r\n/Yu\"SharedPCH.h\"\r\n/Fp\"SharedPCH.h.pch\"\r\n/DWITH_X=1\r\n/Zp8\r\n/MD\r\n"
                                  "-Xclang -fno-pch-timestamp\r\n-Xclang -ffp-contract=off\r\n-resource-dir=C:/LLVM/lib/clang/20\r\n");
    Slice<Str> expanded = {};
    Str bad = {};
    Str raw[] = {str_lit("@ucc_cc_test.rsp"), str_lit("/c"), str_lit("/Foout/a.cpp.obj"), str_lit("/clang:-MD"), str_lit("/clang:-MFout/a.cpp.d")};
    CHECK(cc_expand(arena, {raw, 5}, &expanded, &bad));
    CcCompile cc = cc_read(arena, expanded);
    CHECK(cc.not_ours == nullptr);
    CHECK(str_eq(cc.source, str_lit("Private/a.cpp")));
    CHECK(str_eq(cc.object, str_lit("out/a.cpp.obj")));
    CHECK(str_eq(cc.depfile, str_lit("out/a.cpp.d")));
    CHECK(same_list(cc.include_dirs, {"Public", "Classes"}));
#ifdef _WIN32
    CHECK(same_list(cc.system_dirs, {"C:/LLVM/lib/clang/20\\include", "C:/VS/include"}));
#else
    CHECK(same_list(cc.system_dirs, {"C:/LLVM/lib/clang/20/include", "C:/VS/include"}));
#endif
    CHECK(same_list(cc.forced_includes, {"SharedPCH.h"}));
    CHECK(same_list(cc.rest, {"/DWITH_X=1", "/Zp8", "/MD", "-Xclang", "-ffp-contract=off", "-resource-dir=C:/LLVM/lib/clang/20"}));
    CHECK(cc.pack == 8);
    CHECK(same_list(cc.default_libs, {"msvcrt", "oldnames"}));

    Str missing[] = {str_lit("@ucc_cc_test_missing.rsp")};
    CHECK(!cc_expand(arena, {missing, 1}, &expanded, &bad) && str_eq(bad, str_lit("ucc_cc_test_missing.rsp")));
    remove("ucc_cc_test.rsp");

    // What goes to clang-cl, and the defaults.
    auto read = [&](std::initializer_list<const char*> args) {
        Str* list_of = push_array<Str>(arena, args.size());
        u64 n = 0;
        for (const char* a : args) list_of[n++] = str_from_cstr(a);
        return cc_read(arena, {list_of, n});
    };
    cc = read({"/c", "a.cpp", "/Foa.obj", "/Zp", "/Zl"});
    CHECK(cc.not_ours == nullptr && cc.pack == 1 && cc.default_libs.count == 0);
    cc = read({"/c", "a.cpp", "/Foa.obj"});
    CHECK(cc.pack == 0 && cc.vtordisp == 0 && same_list(cc.default_libs, {"libcmt", "oldnames"}));
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/vd2"}).vtordisp == 3);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "-vd0"}).vtordisp == 1);
    CHECK(read({"/c", "pch.cpp", "/Ycpch.h", "/Fopch.obj"}).not_ours != nullptr);
    // C: a .c file, or /TC; /TP makes a .c file C++, and the last of the two counts.
    cc = read({"/c", "a.c", "/Foa.obj"});
    CHECK(cc.not_ours == nullptr && cc.lang_c);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/TC"}).lang_c);
    CHECK(!read({"/c", "a.c", "/Foa.obj", "/TP"}).lang_c);
    CHECK(read({"/c", "a.c", "/Foa.obj", "/TP", "/TC"}).lang_c);
    CHECK(!read({"/c", "a.cpp", "/Foa.obj"}).lang_c);
    CHECK(read({"/c", "a.c", "/Yca.h", "/Fpa.pch", "/Foa.obj"}).not_ours != nullptr);  // (a C precompiled header)
    CHECK(read({"/c", "/Tca.c", "/Foa.obj"}).not_ours != nullptr);
    CHECK(read({"/c", "a.m", "/Foa.obj"}).not_ours != nullptr);
    // C++ by any extension clang-cl reads as C++, or any file with /TP or /TC.
    for (const char* name : {"a.cc", "a.CXX", "a.cp", "a.c++"}) {
        cc = read({"/c", name, "/Foa.obj"});
        CHECK(cc.not_ours == nullptr && !cc.lang_c);
    }
    cc = read({"/c", "a.inl", "/TP", "/Foa.obj"});
    CHECK(cc.not_ours == nullptr && !cc.lang_c);
    cc = read({"/c", "a.inl", "/TC", "/Foa.obj"});
    CHECK(cc.not_ours == nullptr && cc.lang_c);
    CHECK(read({"/c", "a.cpp", "b.cpp", "/Foa.obj"}).not_ours != nullptr);
    CHECK(read({"a.cpp", "/Foa.obj"}).not_ours != nullptr);
    CHECK(read({"/c", "a.cpp", "/Foa.o"}).not_ours != nullptr);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/P"}).not_ours != nullptr);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/FAs", "/Faa.asm"}).not_ours != nullptr);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/showIncludes:user"}).not_ours != nullptr);
    // As CMake writes a compile for Ninja.
    cc = read({"/nologo", "-TP", "/DX=1", "/showIncludes", "/Fodir\\a.cpp.obj", "/Fddir\\", "-c", "--", "-a.cpp"});
    CHECK(cc.not_ours == nullptr && cc.show_includes && str_eq(cc.source, str_lit("-a.cpp")) && same_list(cc.rest, {"-TP", "/DX=1"}));
    // (CMake 4.3 and later: clang's dependency file. What is left names no output, as the list of predefined macros is kept by it.)
    cc = read({"-TP", "-clang:-MD", "-clang:-MTdir\\a.cpp.obj", "-clang:-MFdir\\a.cpp.obj.d", "/Fodir\\a.cpp.obj", "-c", "--", "a.cpp"});
    CHECK(cc.not_ours == nullptr && str_eq(cc.depfile, str_lit("dir\\a.cpp.obj.d")) && same_list(cc.rest, {"-TP"}));
    CHECK(read({"/c", "/Foa.obj", "--", "a.cpp", "b.cpp"}).not_ours != nullptr);
    CHECK(!read({"/c", "a.cpp", "/Foa.obj"}).show_includes);
    CHECK(read({"/c", "A.CPP", "/FoA.OBJ", "/TP"}).not_ours == nullptr);

    // The system directories: clang's own first unless -resource-dir names them, then the command
    // line's, then INCLUDE's and EXTERNAL_INCLUDE's unless /X; none repeated.
    Str res = str_lit("C:/LLVM/lib/clang/20/include");
    Str inc = str_lit("C:\\VS\\include;C:/SDK/ucrt;;");
    Str ext = str_lit("c:/vs/include;C:/SDK/um");
    cc = read({"/c", "a.cpp", "/Foa.obj", "/imsvc", "C:/VS/include"});
    CHECK(same_list(cc_system_dirs(arena, cc, res, inc, ext), {"C:/LLVM/lib/clang/20/include", "C:/VS/include", "C:/SDK/ucrt", "C:/SDK/um"}));
    cc = read({"/c", "a.cpp", "/Foa.obj", "/X", "/imsvc", "C:/VS/include"});
    CHECK(same_list(cc_system_dirs(arena, cc, res, inc, ext), {"C:/LLVM/lib/clang/20/include", "C:/VS/include"}));
    cc = read({"/c", "a.cpp", "/Foa.obj", "-resource-dir=C:/Other"});
    CHECK(cc_system_dirs(arena, cc, res, {}, {}).count == 1);  // (C:/Other\include, from cc_read)
    cc = read({"/c", "a.cpp", "/Foa.obj"});
    CHECK(cc_system_dirs(arena, cc, {}, {}, {}).count == 0);

    // os_args_from_list and os_args_prepend give the shim's own argument form back.
    Str two[] = {str_lit("/c"), str_lit("a b.cpp")};
    Bytes native = os_args_from_list(arena, {two, 2});
    CHECK(same_list(cc_args_from_native(arena, native), {"/c", "a b.cpp"}));
    CHECK(same_list(cc_args_from_native(arena, os_args_prepend(arena, native, "--first")), {"--first", "/c", "a b.cpp"}));
}

int main() {
    Arena arena = {};
    ArenaDesc desc = {16ull << 20, 64 * 1024, "protocol test"};
    if (!arena_init(&arena, desc)) return 2;
    test_request_round_trip(&arena);
    test_request_rejects(&arena);
    test_wide_sections(&arena);
    test_non_compile_requests(&arena);
    test_response(&arena);
    test_config();
    test_args(&arena);
    test_cc_args(&arena);
    if (g_failures) {
        printf("%d check(s) failed\n", g_failures);
        return 1;
    }
    printf("ok\n");
    return 0;
}
