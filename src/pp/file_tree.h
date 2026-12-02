// FileTree: what the preprocessor knows about the file system, kept as a tree of names.
//
// Finding a header means probing many directories: Unreal passes a few hundred include
// directories per compile, and most probes miss. The tree makes a probe a hash lookup. The
// first time anything is looked up in a directory, the directory is listed once and every entry
// becomes a node; after that, hits and misses in it cost no system call.
//
// A node's index is the file's identity: two spellings of a path (`a/../b.h`, `B.H` on Windows)
// reach the same node, which is how `#pragma once` recognises a file.
//
// Names compare without regard to ASCII case on Windows and exactly elsewhere. `..` is resolved
// by name, not through symbolic links. A listing is never refreshed: a file created after its
// directory was listed is not seen (the compile server will need an invalidation rule for
// generated headers; a single compile does not).
//
// Tests and built-in headers add files that exist only in memory with file_tree_add.
#pragma once

#include "base/array.h"
#include "base/hash_index.h"

namespace uc {

enum : u16 {
    kFsDirectory = 1 << 0,
    kFsListed = 1 << 1,   // a directory whose entries are all in the tree
    kFsVirtual = 1 << 2,  // added with file_tree_add; never looked for on disk
};

struct FsNode {
    u32 parent;       // 0 for the root
    u32 name_offset;  // into FileTree::names
    u16 name_len;
    u16 flags;
    u32 file;         // for the owner of the tree: the preprocessor keeps its file index here
};
UC_ASSERT_PLAIN_DATA(FsNode);

struct FileTree {
    static constexpr u32 kRoot = 1;  // above the drives on Windows; "/" elsewhere

    Arena nodes_arena;
    Arena names;
    Arena index_arena;
    Array<FsNode> nodes;  // [0] is "no node"
    HashIndex index;
    u64 directories_listed;
};
UC_ASSERT_PLAIN_DATA(FileTree);

// Reserves the tree's arenas. Returns false if the OS refuses. The tree must be all-zero.
bool file_tree_init(FileTree* tree);
void file_tree_destroy(FileTree* tree);

// The entry called `name` in directory `dir`, or 0. Lists the directory if it has not been.
u32 file_tree_child(FileTree* tree, u32 dir, Str name);

// Follows `path` from directory `dir` and returns the node it names, or 0. An absolute path
// ignores `dir`. Both separators are accepted on Windows, only '/' elsewhere.
u32 file_tree_lookup(FileTree* tree, u32 dir, Str path);

// Adds a file or directory that exists only in memory, with any missing directories above it,
// and returns its node. `absolute_path` must be absolute. Directories created or passed through
// on the way are marked listed, so nothing under them is looked for on disk.
u32 file_tree_add(FileTree* tree, Str absolute_path, bool is_directory);

// The node's absolute path, with '/' separators, zero-terminated, pushed on `arena`.
Str file_tree_path(const FileTree* tree, Arena* arena, u32 node);

inline Str file_tree_name(const FileTree* tree, u32 node) {
    const FsNode& n = tree->nodes[node];
    return Str{reinterpret_cast<const char*>(tree->names.base) + n.name_offset, n.name_len};
}
inline bool file_tree_is_directory(const FileTree* tree, u32 node) {
    return (tree->nodes[node].flags & kFsDirectory) != 0;
}

// True if `path` is absolute: "/x" everywhere, and "X:/x" or "\x" on Windows.
bool path_is_absolute(Str path);

}  // namespace uc
