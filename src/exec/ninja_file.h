// Reads build.ninja files, the graph of commands CMake and other generators write for the Ninja build
// tool (https://ninja-build.org/manual.html#ref_ninja_file), so that our scheduler can run them
// (docs/ninja.md).
//
// Every file a build names is a node, with a dense 32-bit id. The id is found from the file's key: its
// path with "." and ".." folded, relative to the build's directory where it is inside it, and on Windows
// with forward slashes and in lower case. `a.h`, `./a.h` and the full path of a.h are so one node, however
// a compiler's list of included files spells it.
#pragma once

#include "base/array.h"
#include "base/hash_map.h"
#include "base/string_table.h"
#include "exec/graph.h"
#include "exec/text.h"

namespace uc::exec {

struct NinjaVar {
    StrId name;
    Str text;  // a rule's: as written, expanded for each edge. An edge's: its value
};
UC_ASSERT_PLAIN_DATA(NinjaVar);

// Rule 0 is `phony`.
struct NinjaRule {
    StrId name;
    Range vars;  // in NinjaFile::vars
};
UC_ASSERT_PLAIN_DATA(NinjaRule);

struct NinjaPool {
    StrId name;
    u32 depth;  // commands at once; 0 is no limit
};
UC_ASSERT_PLAIN_DATA(NinjaPool);

// A pool's place in NinjaFile::pools. 0 is no pool.
constexpr u32 kNinjaConsolePool = 1;

// The variables and rules of one file. `include` reads into its scope, `subninja` into a new one below it.
struct NinjaScope {
    u32 parent;  // scope index + 1, or 0
    HashMap<StrId, StrId> vars;
    HashMap<StrId, u32> rules;
};
UC_ASSERT_PLAIN_DATA(NinjaScope);

struct NinjaPath {
    u32 node;
    StrId text;  // as the file spells it, which is how commands get it
};
UC_ASSERT_PLAIN_DATA(NinjaPath);

// One `build` statement: a command and the files it makes and reads.
struct NinjaEdge {
    u32 rule;   // in NinjaFile::rules
    u32 scope;  // in NinjaFile::scopes
    u32 pool;   // in NinjaFile::pools
    Range vars;         // in NinjaFile::vars
    Range outputs;      // in NinjaFile::paths; $out is the first `explicit_outputs` of them
    u32 explicit_outputs;
    Range inputs;       // $in is the first `explicit_inputs`, and the last `order_only` only come before this
    u32 explicit_inputs;
    u32 order_only;
    Range validations;  // files to build whenever this edge is
};
UC_ASSERT_PLAIN_DATA(NinjaEdge);

struct NinjaError {
    const char* message;  // null on success; a string literal
    Str detail;           // the name or path it is about, if any
    Str file;             // the build file, and the line in it; empty where there is none
    u32 line;
};
UC_ASSERT_PLAIN_DATA(NinjaError);

struct NinjaFile {
    Arena arena;    // the files' text and every array below
    Arena scratch;
    StringTable strings;
    StringTable keys;  // node id = the id of its key; 0 is no node
    Str cwd;           // the build's directory as a key, without a trailing slash

    Array<StrId> node_text;  // per node: how it was first spelled
    Array<u32> producer;     // per node: the edge that makes it + 1, or 0
    Array<NinjaVar> vars;
    Array<NinjaRule> rules;
    Array<NinjaPool> pools;
    Array<NinjaScope> scopes;
    Array<NinjaPath> paths;
    Array<NinjaEdge> edges;
    Array<NinjaPath> defaults;
};
UC_ASSERT_PLAIN_DATA(NinjaFile);

// Reserves memory. The file must be all-zero. `cwd` is the directory relative paths start from.
bool ninja_init(NinjaFile* file, Str cwd);
void ninja_destroy(NinjaFile* file);

// Reads the build file at `path` and those it includes.
bool ninja_load(NinjaFile* file, Str path, NinjaError* error);

// The node for a path, added if it is new. 0 for an empty path.
u32 ninja_node(NinjaFile* file, Str path);
// The same, but 0 when the build does not name the file.
u32 ninja_find_node(NinjaFile* file, Str path);

inline u32 ninja_node_count(const NinjaFile* file) { return file->node_text.count; }
inline Str ninja_str(const NinjaFile* file, StrId id) { return strtab_get(&file->strings, id); }
inline Str ninja_node_text(const NinjaFile* file, u32 node) { return ninja_str(file, file->node_text[node]); }

inline bool ninja_is_phony(const NinjaEdge& edge) { return edge.rule == 0; }

// A variable of an edge, such as `command` or `depfile`: the edge's own, else its rule's, else the file's.
// Empty if there is none. `quote_paths` quotes the paths of $in and $out where a shell needs it, as a
// command wants them and a file name does not.
Str ninja_edge_var(const NinjaFile* file, Arena* arena, u32 edge, const char* name, bool quote_paths = false);

}  // namespace uc::exec
