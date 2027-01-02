// The preprocessor: translation phase 4. It reads the main file and everything it includes,
// runs the directives, expands macros, and hands out the token stream the parser will see.
//
// It follows clang 20's preprocessor in clang-cl mode (C++20, Microsoft extensions and
// compatibility), because that is what Unreal's command lines select. tests/pp and
// tools/pp/compare_with_clang.py check the output token for token against `clang -E`.
//
// Two objects:
//
//   PpSession   what does not depend on the translation unit and is shared by all of them: the
//               file tree, every file's text and its prepared tables, the identifier table.
//   Pp          one translation unit: macro definitions, the include stack, output.
//
//   PpSession session = {};
//   pp_session_init(&session);
//   Pp pp = {};
//   pp_init(&pp, &session);
//   if (pp_begin(&pp, options)) pp_run(&pp);     // tokens are in pp.out, errors in pp.diags
//   pp_begin(&pp, other_options) ...             // the next translation unit reuses the memory
//
// A file is read and lexed once per session. Preparing it (pp_prepare.cpp) also finds its
// directives, links each #if to its #elif/#else/#endif so a skipped block is one jump, and
// parses its #define lines, so defining a macro at run time is storing two indices and the
// macro's body is the file's own token table.
//
// Not thread-safe: one thread per session for now.
#pragma once

#include "base/array.h"
#include "base/hash_map.h"
#include "base/string_table.h"
#include "lex/token.h"
#include "pp/file_tree.h"

namespace uc {

// ---- tokens ----------------------------------------------------------------------------------

// Flags a preprocessed token can carry besides the lexer's (lex/token.h uses bits 0 to 3).
inline constexpr u16 kPpNoExpand = 1 << 4;           // an identifier that named a macro under expansion: never expanded again
inline constexpr u16 kPpFileLoc = 1 << 5;            // spelled in a file where it stands, not produced by a macro
inline constexpr u16 kPpIgnoredComma = 1 << 6;       // a lone comma from an argument: does not separate the arguments of the next call (MSVC)
inline constexpr u16 kPpCommaAfterElided = 1 << 7;   // the comma after this token was dropped with an empty __VA_ARGS__
inline constexpr u16 kPpStringified = 1 << 8;        // made by # in a macro
inline constexpr u16 kPpSplitGreater = 1 << 9;       // a '>' left of a ">>" the parser split: it closes two template argument lists

// A preprocessing token. `loc` says where its spelling is: an offset into one of the
// translation unit's files (each file gets a range of this 32-bit space, see PpTuFile) or into
// the scratch text that holds pasted and stringized spellings. In a file's own table `loc` is
// the offset inside that file.
struct PpToken {
    u32 loc;
    u32 length;  // bytes of spelling at `loc`, including any backslash-newlines
    u32 ident;   // Identifier: its id in PpSession::idents. MacroParam: the parameter's index.
    Tok kind;
    u8 reserved;
    u16 flags;
};
UC_ASSERT_PLAIN_DATA(PpToken);
static_assert(sizeof(PpToken) == 16);

// Locations at and above this are in the translation unit's scratch text.
inline constexpr u32 kPpScratchBase = 0xC0000000u;

// ---- names the preprocessor knows ------------------------------------------------------------

// Interned first, in this order, so each has a fixed id.
#define UC_PP_NAMES(X) \
    X(define, "define") X(undef, "undef") X(include, "include") X(include_next, "include_next") X(import, "import") X(embed, "embed") X(if_, "if") X(ifdef, "ifdef") X(ifndef, "ifndef") \
    X(elif, "elif") X(elifdef, "elifdef") X(elifndef, "elifndef") X(else_, "else") X(endif, "endif") X(line, "line") X(error, "error") X(warning, "warning") \
    X(pragma, "pragma") X(ident, "ident") X(sccs, "sccs") \
    X(defined, "defined") X(va_args, "__VA_ARGS__") X(va_opt, "__VA_OPT__") X(true_, "true") X(false_, "false") \
    X(once, "once") X(push_macro, "push_macro") X(pop_macro, "pop_macro") X(region, "region") X(endregion, "endregion") X(mark, "mark") X(include_alias, "include_alias") \
    X(system_header, "system_header") X(clang, "clang") X(GCC, "GCC") X(diagnostic, "diagnostic") X(message, "message") X(L, "L") \
    X(and_, "and") X(or_, "or") X(not_, "not") X(bitand_, "bitand") X(bitor_, "bitor") X(xor_, "xor") X(compl_, "compl") X(not_eq_, "not_eq") \
    /* built-in macros; kPpNameFirstBuiltin .. kPpNameLastBuiltin */ \
    X(line_, "__LINE__") X(file_, "__FILE__") X(date_, "__DATE__") X(time_, "__TIME__") \
    X(counter_, "__COUNTER__") X(include_level_, "__INCLUDE_LEVEL__") X(base_file_, "__BASE_FILE__") \
    X(file_name_, "__FILE_NAME__") X(timestamp_, "__TIMESTAMP__") \
    X(Pragma_, "_Pragma") X(pragma_, "__pragma") \
    X(has_include, "__has_include") X(has_include_next, "__has_include_next") \
    X(has_feature, "__has_feature") X(has_extension, "__has_extension") \
    X(has_builtin, "__has_builtin") X(has_constexpr_builtin, "__has_constexpr_builtin") \
    X(has_attribute, "__has_attribute") X(has_cpp_attribute, "__has_cpp_attribute") \
    X(has_c_attribute, "__has_c_attribute") X(has_declspec_attribute, "__has_declspec_attribute") \
    X(has_warning, "__has_warning") X(has_embed, "__has_embed") X(is_identifier, "__is_identifier") \
    X(is_target_arch, "__is_target_arch") X(is_target_vendor, "__is_target_vendor") \
    X(is_target_os, "__is_target_os") X(is_target_environment, "__is_target_environment") \
    X(is_target_variant_os, "__is_target_variant_os") \
    X(is_target_variant_environment, "__is_target_variant_environment") X(building_module, "__building_module")

#define UC_PP_NAME_ENUM(name, spelling) kPpName_##name,
enum PpName : u32 {
    kPpName_none,
    UC_PP_NAMES(UC_PP_NAME_ENUM)
    kPpNameCount,
    kPpNameFirstBuiltin = kPpName_line_,
    kPpNameLastBuiltin = kPpNameCount - 1,
};

// ---- a prepared file -------------------------------------------------------------------------

enum class Dir : u8 {
    Null,     // a lone #
    If, Ifdef, Ifndef, Elif, Elifdef, Elifndef, Else, Endif,
    Include, IncludeNext, Import, Embed, Define, Undef, Line, Error, Warning, Pragma, Ident,
    Unknown,  // # followed by something that is not a directive name
};

enum : u8 {
    kDirFunctionLike = 1 << 0,
    kDirVariadic = 1 << 1,   // the last parameter takes the rest of the arguments
    kDirHasPaste = 1 << 2,   // the body has a ## operator
    kDirHasVaOpt = 1 << 3,
    kDirBad = 1 << 4,        // malformed: a #define that does not parse, a conditional with no partner
    kDirAfterElse = 1 << 5,  // an #elif or #else after the #else of its conditional
    kDirHoldsAfterElse = 1 << 6,  // such a line is in a conditional inside this branch, which is told even if it is skipped
};

// One directive of a file, found when the file is prepared.
struct Directive {
    u32 hash_tok;     // token index of the #
    u32 end_tok;      // first token after the directive's line
    u32 body_tok;     // first token after the directive's name; for Define, the first body token
    u32 next_branch;  // conditionals: directive index of the next #elif/#else/#endif of the same #if; 0 if none
    u32 name;         // Define, Undef, Ifdef, Ifndef, Elifdef, Elifndef: the identifier's id
    u16 param_count;  // Define: parameters, counting a variadic one
    Dir kind;
    u8 flags;
};
UC_ASSERT_PLAIN_DATA(Directive);
static_assert(sizeof(Directive) == 24);

// A file's text and the tables made from it. They depend only on the text, so every
// translation unit shares them.
struct PpFile {
    Str text;               // followed by a zero byte
    PpToken* tokens;        // ends with one Eof; inside #define lines, parameters are marked
    u32 token_count;
    u32 directive_count;
    Directive* directives;
    u32* line_starts;       // offset of each line's first byte; made on first use
    u32 line_count;
    u32 node;               // in the session's file tree; 0 for text that is not a file
    const u32* comment_warnings;  // CommentWarnings::at of its comments
    u32 comment_warning_count;
};
UC_ASSERT_PLAIN_DATA(PpFile);

struct PpSession {
    FileTree tree;
    StringTable idents;       // every identifier seen; ids 1 .. kPpNameCount-1 are UC_PP_NAMES
    Arena text;               // file contents
    Arena tables;             // token, directive and line tables
    Arena files_arena;
    Array<PpFile> files;      // [0] is "no file"; FsNode::file indexes this
    Arena lex_arena;
    Array<Token> lex_tokens;  // reused for every file
    u64 files_read;
    u64 bytes_read;
};
UC_ASSERT_PLAIN_DATA(PpSession);

// Reserves the session's memory. Returns false if the OS refuses. `session` must be all-zero.
bool pp_session_init(PpSession* session);
void pp_session_destroy(PpSession* session);

// Adds a file that exists only in memory (tests, built-in headers). `absolute_path` must be
// absolute; `text` is copied.
void pp_session_add_file(PpSession* session, Str absolute_path, Str text);

// The prepared file for a tree node, reading and preparing it on first use. Returns 0 if the
// node is a directory or the file cannot be read.
u32 pp_session_file(PpSession* session, u32 node);

// Prepares text that is not a file of the tree (a translation unit's predefines). `text` must
// be followed by a zero byte and outlive `out`; the tables go on `tables`.
void pp_prepare_text(PpSession* session, Arena* tables, Str text, PpFile* out);

// 1-based line of the byte at `offset`.
u32 pp_file_line(PpSession* session, PpFile* file, u32 offset);

// ---- one translation unit --------------------------------------------------------------------

// The preprocessor's own warnings.
enum : u32 {
    kPpWarnUndef = 1,           // -Wundef
    kPpWarnMacroRedefined = 2,  // -Wmacro-redefined
    kPpWarnExtraTokens = 4,     // -Wextra-tokens
    kPpWarnDirective = 8,       // -W#warnings
    kPpWarnPragmaMessage = 16,  // -W#pragma-messages (told by the parser, which reads the pragmas that are not the preprocessor's own)
    kPpWarnComment = 32,        // -Wcomment
    kPpWarnIgnoredPragma = 64,  // -Wignored-pragmas (told by the parser too)
    kPpNoPasteError = 128,      // -Wno-invalid-token-paste: a "##" that makes no token is no error
    kPpWarnInvalidToken = 256,     // -Winvalid-pp-token
    kPpWarnBackslashSpace = 512,   // -Wbackslash-newline-escape
};

// When the body of a template is read.
enum : u8 {
    kTemplatesAsOfLanguage = 0,  // at the end of the file before C++20, as clang-cl does, and from then on where it is written
    kTemplatesAtOnce = 1,        // where it is written: /permissive-, /Zc:twoPhase
    kTemplatesAtEnd = 2,         // at the end of the file: /permissive, /Zc:twoPhase-
};

struct PpOptions {
    u32 warnings;  // the kPpWarn bits of the warnings that are on
    Str cwd;                     // absolute; relative paths below are relative to it
    Str main_file;
    Slice<Str> include_dirs;     // searched in order for both "x" and <x>
    Slice<Str> system_dirs;      // searched after include_dirs
    Slice<Str> embed_dirs;       // searched in order for #embed's resources, after a quoted name's own directory
    Slice<Str> forced_includes;  // read before the main file, as if #include "x" started it
    Str predefines;              // #define lines read before anything else: the target's and the command line's
    Str date;                    // __DATE__ without quotes, "Jan  1 1970"; empty gives "??? ?? ????"
    Str time;                    // __TIME__ without quotes; empty gives "??:??:??"
    bool prefix_only;            // only the predefines and the forced includes: the main file is
                                 //   entered later, by pp_enter_main (a precompiled prefix)
    u32 prefix_includes;         // with prefix_only, how many of the forced includes the prefix
                                 //   reads (the shared PCH header); pp_enter_main reads the rest.
                                 //   0: all of them
    bool lang_c;                 // the translation unit is C (a .c file, /TC), not C++: C17 with
                                 //   clang's GNU and Microsoft extensions
    u8 templates;                // when the body of a template is read, one of kTemplates...: Parser::templates_at_end
};
UC_ASSERT_PLAIN_DATA(PpOptions);

// Whether the translation unit is C23 or later: C, and the last "#define __STDC_VERSION__" of its predefines gives
// 202311 or more.
bool pp_is_c23(const PpOptions& options);

// Whether the translation unit is C++17 or earlier: C++, and the "#define _MSVC_LANG" of its predefines gives less than 202002. (Not
// __cplusplus, which is 199711 in every C++ unless /Zc:__cplusplus is given. With neither it is C++20.)
bool pp_before_cxx20(const PpOptions& options);
// Likewise for C++98. (clang-cl has no such standard, and clang defines no _MSVC_LANG in it: clang's own tests are read with 199711.)
bool pp_before_cxx11(const PpOptions& options);
bool pp_before_cxx17(const PpOptions& options);
bool pp_has_char8_t(const PpOptions& options);  // __cpp_char8_t is predefined: C++20, or /Zc:char8_t
bool pp_is_cxx17(const PpOptions& options);
bool pp_is_cxx23(const PpOptions& options);  // C++23 or later
bool pp_is_cxx26(const PpOptions& options);

enum : u8 { kPpUndefAsAsked, kPpUndefIgnored, kPpUndefWarning, kPpUndefError };  // (the first: by PpOptions::warnings)

struct PpDiag {
    u32 loc;
    u32 warning;  // the kPpWarn bit of a warning; 0 for an error
    u32 length;   // of the text at `loc` that a warning is about
    u32 note;     // the location of a second place it is about: a macro's definition before; 0 for none
    Str message;
};
UC_ASSERT_PLAIN_DATA(PpDiag);

struct PpMacro {
    u32 file;       // PpSession::files index of the file with the #define; 0 = the predefines
    u32 directive;  // index in that file's directives
    u32 loc_base;   // where that file's text sits in this translation unit's locations
    u8 builtin;     // not 0: a built-in macro, the PpName of its identifier
    u8 disabled;    // being expanded right now
    u16 reserved;
};
UC_ASSERT_PLAIN_DATA(PpMacro);

// What a "#line" says of the locations from `from` on. A file's earlier ones stay: a place is asked
// about after the whole file has been read ("__builtin_LINE()" as it is compiled).
struct PpLineMark {
    u32 from;    // the location of its "#"
    i32 delta;   // added to the line of the text
    Str name;    // empty: the file's own
    u32 system;  // a marker with flag 3: what follows it is from a system header
    const PpLineMark* before;  // the one written before it, or null
    const PpLineMark* jump;    // one further back, by which one of n is found in about 2 log n steps (null: none)
    u32 count;   // of the marks of the file up to this one
    u32 pad;
};
UC_ASSERT_PLAIN_DATA(PpLineMark);

// A file as this translation unit sees it.
struct PpTuFile {
    u32 file;        // PpSession::files index; 0 = the predefines
    u32 loc_base;    // its text occupies locations [loc_base, loc_base + text.len]
    u32 dir_node;    // the directory quoted includes in it are looked for in first
    u32 once;        // #pragma once was seen
    u32 system;      // found in a system directory, or included from such a file: its warnings are not shown
    u32 included_at; // the location of the first #include that read it; 0 for the main file and the forced includes
    Str name;        // as __FILE__ gives it: how the file was first named
    Str dir_name;    // `name` without its last component
    const PpLineMark* line;  // the last "#line" read in it, or null
};
UC_ASSERT_PLAIN_DATA(PpTuFile);

struct PpSearchDir {
    u32 node;  // 0 if the directory does not exist
    Str name;  // as written on the command line
};
UC_ASSERT_PLAIN_DATA(PpSearchDir);

struct PpIncludeCacheEntry {
    Str name;
    u32 node;       // 0: not found in any search directory
    u32 dir_index;  // which search directory it was found in
};
UC_ASSERT_PLAIN_DATA(PpIncludeCacheEntry);

struct PpSavedMacro {
    u32 ident;
    u32 macro;  // PpMacro index at the time of push_macro; 0 = was not defined
};
UC_ASSERT_PLAIN_DATA(PpSavedMacro);

// A __has_feature-style question the tables in pp_features.cpp had no answer for. It was
// answered 0; tools/pp/gen_feature_tables.py turns these into table entries.
struct PpUnknownQuery {
    u32 builtin;  // the PpName of the built-in
    Str name;
};
UC_ASSERT_PLAIN_DATA(PpUnknownQuery);

enum : u8 { kPpCtxFile, kPpCtxBody, kPpCtxBuffer, kPpCtxArg };

// From output token `tok` on, what is not spelled in a file where it stands (kPpFileLoc) comes from the macro
// call at `loc`: the outermost one, written in a file.
struct PpCall {
    u32 tok;  // in Pp::out; in Parser::calls, in Parser::toks
    u32 loc;  // of the macro's name
    u32 end;  // where the call ends: its ")", or the name again
};
UC_ASSERT_PLAIN_DATA(PpCall);

// One level of where tokens are coming from: a file, or a macro expansion or argument on top
// of it.
struct PpContext {
    u8 kind;
    u8 at_first;       // Body: the next token is the expansion's first
    u16 first_flags;   // Body: leading-space flag for the first token
    u32 macro;         // Body, Buffer: the macro to enable again when this level ends
    const PpToken* cur;
    const PpToken* end;
    u32 loc_add;       // Body: added to each token's loc
    u32 exp_mark;      // Buffer: Pp::exp is cut back to this when the level ends
    // File:
    const PpFile* file;
    u32 tu_file;
    u32 tok;           // next token
    u32 dir;           // next directive
    u32 stop;          // token index at which to stop and look: the next directive or line_limit
    u32 line_limit;    // inside a directive's line: its end_tok; else ~0
    u32 loc_base;
    u32 search_from;   // for #include_next: the search directory after the one this file came from
    u32 comment_next;  // the next of the file's comment warnings to say or pass over
    u8 in_pragma;      // the line being read is a #pragma passed to the output
    u8 no_expand;      // ... and its tokens are not macro expanded
};
UC_ASSERT_PLAIN_DATA(PpContext);

struct PpStats {
    u64 files_entered;
    u64 includes_skipped;  // #pragma once
    u64 macros_expanded;
    u64 directives;
    u64 include_lookups;
    u64 include_cache_hits;
};
UC_ASSERT_PLAIN_DATA(PpStats);

struct Pp {
    static constexpr u32 kMaxContexts = 4096;
    static constexpr u32 kMaxIncludeDepth = 200;

    PpSession* session;
    PpOptions options;

    Arena misc;          // lives for the translation unit: names, diagnostics, small tables
    Arena out_arena;
    Array<PpToken> out;  // filled by pp_run
    Array<PpCall> calls; // ... and the macro calls it has tokens of
    Arena exp_arena;
    Array<PpToken> exp;  // macro expansions on the context stack, as a stack
    Arena work;          // arguments while a macro call is being expanded
    Arena scratch_text;  // spellings made by #, ## and built-in macros; location kPpScratchBase + offset
    Arena macros_arena;
    Array<PpMacro> macros;    // [0] unused
    Arena macro_of_arena;
    Array<u32> macro_of;      // by identifier id: PpMacro index, 0 = not a macro
    Arena tu_files_arena;
    Array<PpTuFile> tu_files; // in loc_base order; [0] is the predefines
    Arena contexts_arena;
    PpContext* contexts;
    u32 context_count;

    HashMap<u32, u32> tu_file_of;  // PpSession::files index to tu_files index
    Array<PpSearchDir> search_dirs;
    Array<u32> embed_dirs;         // nodes of PpOptions::embed_dirs; 0 for one that is not a directory
    u32 system_dirs_from;          // index of the first system directory
    Array<PpIncludeCacheEntry> include_cache;
    HashIndex include_cache_index;
    Array<PpSavedMacro> saved_macros;
    Array<PpDiag> diags;
    Array<PpDiag> warnings;   // -Wundef's, the first 64
    u32 warning_count;
    u32 condition_loc;        // of the "#if" or "#elif" being evaluated
    u32 warnings_off;         // the kPpWarn bits, other than -Wundef's, that "#pragma clang diagnostic ignored" has off
    u8 warnings_off_stack[32];  // warnings_off at each "push"
    u64 warnings_as_errors;   // a bit for each of `warnings` that "#pragma clang diagnostic error" makes an error
    u64 undef_stack;          // undef_says at each "push" of "#pragma clang diagnostic", two bits each
    u32 undef_depth;          // the "push"es
    u8 undef_says;            // kPpUndef...: what those pragmas say of -Wundef here
    Array<PpUnknownQuery> unknown_queries;
    PpFile predefines;

    u32 cwd_node;
    u32 prefix_includes;   // how many forced includes the predefines read (all but after a prefix_only)
    u32 forced_tail_tu;    // the forced includes pp_enter_main read after a prefix (a second
                           //   predefines, as far as the search for quoted includes goes); 0: none
    u32 next_loc_base;
    u32 counter;           // __COUNTER__
    u32 in_condition;        // reading an #if's expression, where __has_include may stand
    u32 collecting_args;     // reading a macro call's arguments, where no "#pragma" may stand
    u32 date_time_expanded;  // how many times __DATE__ or __TIME__ was expanded (a precompiled
                             //   prefix that expanded them is only for the same date and time)
    u32 expansion_end;     // location __LINE__ reports inside a macro body: where the outermost call ends
    u32 call_loc;          // the last macro call written in a file: where its name is
    u32 near_file;         // in tu_files, the one pp_in_system_header was asked about last: the next is often in it too
    u32 include_depth;
    u32 arg_depth;         // > 0 while a macro argument is being expanded ahead of substitution
    u16 pending_flags;     // leading space owed to the next token, from an expansion that produced nothing
    u32 error_count;
    PpStats stats;
};
UC_ASSERT_PLAIN_DATA(Pp);

// Reserves the translation unit's memory. Returns false if the OS refuses. `pp` must be all-zero.
bool pp_init(Pp* pp, PpSession* session);
void pp_destroy(Pp* pp);

// Starts a translation unit, dropping everything from the previous one. The strings in
// `options` must stay valid until the next pp_begin. Returns false, with a diagnostic, if the
// main file cannot be read.
bool pp_begin(Pp* pp, const PpOptions& options);

// The next token of the translation unit. After the end it keeps returning Tok::Eof.
//
// A pragma that is not the preprocessor's own (once, push_macro, ...) comes out as
// Tok::PragmaBegin, the pragma's tokens, Tok::PragmaEnd.
void pp_next(Pp* pp, PpToken* out);

// Runs pp_next to the end, appending everything but the final Eof to pp->out.
void pp_run(Pp* pp);

// After a pp_begin with PpOptions::prefix_only has been run to its end: goes on with
// `options` (whose predefines and first prefix_includes forced includes must be the prefix's):
// its search directories, its main file (relative to the working directory) and, read before
// that, the forced includes the prefix did not read; pp_run then appends their tokens. The
// strings in `options` must stay valid until the next pp_begin. False if the main file cannot
// be read.
bool pp_enter_main(Pp* pp, const PpOptions& options);

// The token's spelling: its text with backslash-newlines removed. Points into the file or
// scratch text when it can; otherwise the cleaned copy is pushed on `arena`.
Str pp_spelling(const Pp* pp, Arena* arena, const PpToken& token);
// An identifier written with universal character names as its UTF-8 spelling, written into `out`; `spelling` itself if it has none.
Str ucn_identifier(Str spelling, char* out, u32 capacity);

// Where `loc` is: the file as __FILE__ would name it and the 1-based line, both after #line.
// Returns false for scratch locations.
bool pp_presumed(Pp* pp, u32 loc, Str* file, u32* line);
// The file alone, which takes no look at its lines; empty where pp_presumed is false. `near`, 0 at first, is where the last look
// ended: one location after the other is mostly in the same file.
Str pp_presumed_file(const Pp* pp, u32 loc, u32* near);
bool pp_in_system_header(const Pp* pp, u32 loc, u32* near);
// Whether the token at `loc` is one a macro wrote: its text is in a #define, or it was made by pasting.
bool pp_in_macro_definition(Pp* pp, u32 loc);
// Whether `loc` is in a system header: one found in a system directory (-isystem, /imsvc, /external:I,
// the compiler's own include directory), or included by one by a relative name.
bool pp_in_system_header(Pp* pp, u32 loc);
// How far into its line the place `loc` is, counted from 1. False for a place no file has.
bool pp_column(Pp* pp, u32 loc, u32* column);
// The line of its file that `loc` is in, as written, without what ends it. Empty for a place no file has.
Str pp_line_text(Pp* pp, u32 loc);
// The #include that read the file `loc` is in; 0 if there is none.
u32 pp_included_at(const Pp* pp, u32 loc);
// Reports a warning of the kind `which` (a kPpWarn bit) about the `length` bytes at `loc`, unless it is off or `loc` is in a
// system header. `note` is PpDiag's.
void pp_warn(Pp* pp, u32 loc, u32 length, u32 which, const char* before, Str name, const char* after, u32 note);

}  // namespace uc
