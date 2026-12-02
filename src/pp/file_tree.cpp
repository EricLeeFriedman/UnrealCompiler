#include "pp/file_tree.h"

#include "base/hash.h"
#include "pp/os_files.h"

namespace uc {

namespace {

#if defined(_WIN32)
constexpr bool kWindows = true;
#else
constexpr bool kWindows = false;
#endif

constexpr u32 kMaxName = 1023;

inline bool is_separator(char c) { return c == '/' || (kWindows && c == '\\'); }
inline char fold(char c) { return kWindows && c >= 'A' && c <= 'Z' ? static_cast<char>(c + 32) : c; }

bool names_equal(Str a, Str b) {
    if (a.len != b.len) return false;
    for (u64 i = 0; i < a.len; ++i) {
        if (fold(a.data[i]) != fold(b.data[i])) return false;
    }
    return true;
}

u64 name_hash(u32 parent, Str name) {
    char folded[kMaxName];
    for (u64 i = 0; i < name.len; ++i) folded[i] = fold(name.data[i]);
    return hash_bytes(folded, name.len, parent);
}

u32 find_child(const FileTree* tree, u32 parent, Str name, u64 hash) {
    u32 found = tree->index.find(hash, [&](u32 id) {
        return tree->nodes.data[id].parent == parent && names_equal(file_tree_name(tree, id), name);
    });
    return found == HashIndex::kNone ? 0 : found;
}

u32 add_node(FileTree* tree, u32 parent, Str name, u16 flags, u64 hash) {
    FsNode node = {};
    node.parent = parent;
    node.name_offset = static_cast<u32>(arena_pos(&tree->names));
    node.name_len = static_cast<u16>(name.len);
    node.flags = flags;
    char* text = push_array<char>(&tree->names, name.len);
    if (name.len != 0) std::memcpy(text, name.data, name.len);
    u32 id = tree->nodes.push(node);
    tree->index.add(hash, id);
    return id;
}

// Writes the node's absolute path to `out`: "/a/b" elsewhere; "D:/a/b" on Windows, and "D:/" for
// a drive itself. Returns its length, or 0 if it does not fit in `capacity`.
u64 write_path(const FileTree* tree, u32 node, char* out, u64 capacity) {
    u32 chain[256];
    u32 depth = 0;
    u64 length = 2;
    for (u32 n = node; n != 0 && n != FileTree::kRoot; n = tree->nodes.data[n].parent) {
        if (depth == 256) return 0;
        chain[depth++] = n;
        length += tree->nodes.data[n].name_len + 1u;
    }
    if (length > capacity) return 0;
    u64 at = 0;
    for (u32 i = depth; i-- > 0;) {
        if (!kWindows || i + 1 != depth) out[at++] = '/';
        Str name = file_tree_name(tree, chain[i]);
        std::memcpy(out + at, name.data, name.len);
        at += name.len;
    }
    if ((kWindows && depth == 1) || at == 0) out[at++] = '/';
    return at;
}

struct ListContext {
    FileTree* tree;
    u32 dir;
};

void list_visit(void* user, Str name, bool is_directory) {
    ListContext* context = static_cast<ListContext*>(user);
    if (name.len == 0 || name.len > kMaxName) return;
    u64 hash = name_hash(context->dir, name);
    if (find_child(context->tree, context->dir, name, hash) != 0) return;
    add_node(context->tree, context->dir, name, is_directory ? kFsDirectory : 0, hash);
}

void list_directory(FileTree* tree, u32 dir) {
    // Mark it first: a directory that cannot be listed simply has no entries.
    tree->nodes.data[dir].flags |= kFsListed;
    if (kWindows && dir == FileTree::kRoot) return;  // drives are added as they are named
    char buffer[4096];
    u64 length = write_path(tree, dir, buffer, sizeof(buffer));
    if (length == 0) return;
    Str path = {buffer, length};
    ListContext context = {tree, dir};
    os_dir_list(path, list_visit, &context);
    ++tree->directories_listed;
}

bool is_drive_name(Str name) {
    return name.len == 2 && name.data[1] == ':' &&
           ((name.data[0] >= 'A' && name.data[0] <= 'Z') || (name.data[0] >= 'a' && name.data[0] <= 'z'));
}

// The drive node above `node` on Windows (the root elsewhere).
u32 drive_of(const FileTree* tree, u32 node) {
    if (!kWindows) return FileTree::kRoot;
    while (node != 0 && tree->nodes.data[node].parent != FileTree::kRoot) node = tree->nodes.data[node].parent;
    return node;
}

// Where `path` starts and how much of it names that start.
u32 path_start(FileTree* tree, u32 dir, Str path, u64* consumed) {
    *consumed = 0;
    if (path.len != 0 && is_separator(path.data[0])) return drive_of(tree, dir);
    if (kWindows && path.len >= 2 && is_drive_name(Str{path.data, 2})) {
        *consumed = 2;
        return file_tree_child(tree, FileTree::kRoot, Str{path.data, 2});
    }
    return dir;
}

}  // namespace

bool path_is_absolute(Str path) {
    if (path.len != 0 && is_separator(path.data[0])) return true;
    return kWindows && path.len >= 3 && is_drive_name(Str{path.data, 2}) && is_separator(path.data[2]);
}

bool file_tree_init(FileTree* tree) {
    if (!arena_init(&tree->nodes_arena, {.reserve_size = gigabytes(4), .name = "file tree nodes"}) ||
        !arena_init(&tree->names, {.reserve_size = gigabytes(4), .name = "file tree names"}) ||
        !arena_init(&tree->index_arena, {.reserve_size = gigabytes(4), .name = "file tree index"})) {
        file_tree_destroy(tree);
        return false;
    }
    tree->nodes.init(&tree->nodes_arena);
    tree->index.init(&tree->index_arena);
    FsNode none = {};
    tree->nodes.push(none);
    FsNode root = {};
    root.flags = kFsDirectory | (kWindows ? kFsListed : 0);
    tree->nodes.push(root);
    return true;
}

void file_tree_destroy(FileTree* tree) {
    if (tree->nodes_arena.base) arena_destroy(&tree->nodes_arena);
    if (tree->names.base) arena_destroy(&tree->names);
    if (tree->index_arena.base) arena_destroy(&tree->index_arena);
    *tree = {};
}

u32 file_tree_child(FileTree* tree, u32 dir, Str name) {
    if (dir == 0 || name.len == 0 || name.len > kMaxName) return 0;
    u16 flags = tree->nodes.data[dir].flags;
    if (!(flags & kFsDirectory)) return 0;
    if (!(flags & kFsListed)) list_directory(tree, dir);
    u64 hash = name_hash(dir, name);
    u32 found = find_child(tree, dir, name, hash);
    if (found == 0 && kWindows && dir == FileTree::kRoot && is_drive_name(name)) {
        found = add_node(tree, dir, name, kFsDirectory, hash);
    }
    return found;
}

u32 file_tree_lookup(FileTree* tree, u32 dir, Str path) {
    u64 at = 0;
    u32 node = path_start(tree, dir, path, &at);
    while (node != 0 && at < path.len) {
        while (at < path.len && is_separator(path.data[at])) ++at;
        u64 start = at;
        while (at < path.len && !is_separator(path.data[at])) ++at;
        Str part = {path.data + start, at - start};
        if (part.len == 0 || (part.len == 1 && part.data[0] == '.')) continue;
        if (part.len == 2 && part.data[0] == '.' && part.data[1] == '.') {
            // Only a directory has a parent to go to; the root and a drive are their own.
            if (!(tree->nodes.data[node].flags & kFsDirectory)) return 0;
            u32 parent = tree->nodes.data[node].parent;
            if (parent != 0 && !(kWindows && parent == FileTree::kRoot)) node = parent;
            continue;
        }
        node = file_tree_child(tree, node, part);
    }
    return node;
}

u32 file_tree_add(FileTree* tree, Str absolute_path, bool is_directory) {
    UC_CHECK(path_is_absolute(absolute_path));
    u64 at = 0;
    u32 node = path_start(tree, FileTree::kRoot, absolute_path, &at);
    UC_CHECK(node != 0);
    while (at < absolute_path.len) {
        while (at < absolute_path.len && is_separator(absolute_path.data[at])) ++at;
        u64 start = at;
        while (at < absolute_path.len && !is_separator(absolute_path.data[at])) ++at;
        Str part = {absolute_path.data + start, at - start};
        if (part.len == 0) continue;
        UC_CHECK(part.len <= kMaxName);
        bool last = at == absolute_path.len;
        tree->nodes.data[node].flags |= kFsListed;
        u64 hash = name_hash(node, part);
        u32 child = find_child(tree, node, part, hash);
        if (child == 0) {
            u16 flags = kFsVirtual | ((!last || is_directory) ? kFsDirectory | kFsListed : 0);
            child = add_node(tree, node, part, flags, hash);
        }
        node = child;
    }
    return node;
}

Str file_tree_path(const FileTree* tree, Arena* arena, u32 node) {
    char buffer[4096];
    u64 length = write_path(tree, node, buffer, sizeof(buffer));
    UC_CHECK(length != 0);
    return push_str(arena, Str{buffer, length});
}

}  // namespace uc
