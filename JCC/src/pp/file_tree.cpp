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

// Windows rules: drive letters, either separator, names that ignore ASCII case. On Windows, and
// elsewhere for a tree given a windows_root.
inline bool windows(const FileTree* tree) { return kWindows || tree->windows_root_len != 0; }
inline bool is_separator(const FileTree* tree, char c) { return c == '/' || (c == '\\' && windows(tree)); }
inline char fold(bool rules, char c) { return rules && c >= 'A' && c <= 'Z' ? static_cast<char>(c + 32) : c; }

bool names_equal(const FileTree* tree, Str a, Str b) {
    if (a.len != b.len) return false;
    bool rules = windows(tree);
    for (u64 i = 0; i < a.len; ++i) {
        if (fold(rules, a.data[i]) != fold(rules, b.data[i])) return false;
    }
    return true;
}

u64 name_hash(const FileTree* tree, u32 parent, Str name) {
    char folded[kMaxName];
    bool rules = windows(tree);
    for (u64 i = 0; i < name.len; ++i) folded[i] = fold(rules, name.data[i]);
    return hash_bytes(folded, name.len, parent);
}

u32 find_child(const FileTree* tree, u32 parent, Str name, u64 hash) {
    u32 found = tree->index.find(hash, [&](u32 id) {
        return tree->nodes.data[id].parent == parent && names_equal(tree, file_tree_name(tree, id), name);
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
// a drive itself. With a windows_root, drive D: is the host directory "<windows_root>/D", so
// "D:/a/b" is "<windows_root>/D/a/b". Returns its length, or 0 if it does not fit in `capacity`.
u64 write_path(const FileTree* tree, u32 node, char* out, u64 capacity) {
    u32 chain[256];
    u32 depth = 0;
    u64 length = 2 + tree->windows_root_len;
    for (u32 n = node; n != 0 && n != FileTree::kRoot; n = tree->nodes.data[n].parent) {
        if (depth == 256) return 0;
        chain[depth++] = n;
        length += tree->nodes.data[n].name_len + 1u;
    }
    if (length > capacity) return 0;
    u64 at = 0;
    bool mapped = !kWindows && tree->windows_root_len != 0;
    if (mapped) {
        std::memcpy(out, tree->windows_root, tree->windows_root_len);
        at = tree->windows_root_len;
    }
    for (u32 i = depth; i-- > 0;) {
        Str name = file_tree_name(tree, chain[i]);
        bool drive = windows(tree) && i + 1 == depth;
        if (!kWindows || !drive) out[at++] = '/';
        if (mapped && drive) {
            char letter = name.data[0];  // "D:" (or "d:") is the directory "D"
            out[at++] = letter >= 'a' && letter <= 'z' ? static_cast<char>(letter - 32) : letter;
            continue;
        }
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
    u64 hash = name_hash(context->tree, context->dir, name);
    if (find_child(context->tree, context->dir, name, hash) != 0) return;
    add_node(context->tree, context->dir, name, is_directory ? kFsDirectory : 0, hash);
}

void list_directory(FileTree* tree, u32 dir) {
    // Mark it first: a directory that cannot be listed simply has no entries.
    tree->nodes.data[dir].flags |= kFsListed;
    if (windows(tree) && dir == FileTree::kRoot) return;  // drives are added as they are named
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
    if (!windows(tree)) return FileTree::kRoot;
    while (node != 0 && tree->nodes.data[node].parent != FileTree::kRoot) node = tree->nodes.data[node].parent;
    return node;
}

// Where `path` starts and how much of it names that start.
u32 path_start(FileTree* tree, u32 dir, Str path, u64* consumed) {
    *consumed = 0;
    if (path.len != 0 && is_separator(tree, path.data[0])) return drive_of(tree, dir);
    if (windows(tree) && path.len >= 2 && is_drive_name(Str{path.data, 2})) {
        *consumed = 2;
        return file_tree_child(tree, FileTree::kRoot, Str{path.data, 2});
    }
    return dir;
}

}  // namespace

bool path_is_absolute(const FileTree* tree, Str path) {
    if (path.len != 0 && is_separator(tree, path.data[0])) return true;
    return windows(tree) && path.len >= 3 && is_drive_name(Str{path.data, 2}) && is_separator(tree, path.data[2]);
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
    tree->made_at = os_file_clock();
    FsNode none = {};
    tree->nodes.push(none);
    FsNode root = {};
    root.flags = kFsDirectory | (kWindows ? kFsListed : 0);
    tree->nodes.push(root);
    return true;
}

bool file_tree_set_windows_root(FileTree* tree, Str host_dir) {
    while (host_dir.len > 1 && host_dir.data[host_dir.len - 1] == '/') --host_dir.len;
    if (host_dir.len == 0 || host_dir.len > sizeof(tree->windows_root)) return false;
    std::memcpy(tree->windows_root, host_dir.data, host_dir.len);
    tree->windows_root_len = static_cast<u32>(host_dir.len);
    tree->nodes.data[FileTree::kRoot].flags |= kFsListed;  // drives are added as they are named
    return true;
}

void file_tree_destroy(FileTree* tree) {
    if (tree->nodes_arena.base) arena_destroy(&tree->nodes_arena);
    if (tree->names.base) arena_destroy(&tree->names);
    if (tree->index_arena.base) arena_destroy(&tree->index_arena);
    *tree = {};
}

void file_tree_forget_listings(FileTree* tree) {
    // (A directory's time is kept to a few milliseconds on some file systems, and two seconds on
    // FAT: one that changed within that of the tree's making counts as changed.)
    u64 since = tree->made_at - (kWindows ? 20000000ull : 2000000000ull);
    // (Not the root: on Windows its drives are added as they are named, and with a Windows root
    // it is never listed. Not what file_tree_add made: it is never looked for on disk.)
    char buffer[4096];
    for (u32 node = FileTree::kRoot + 1; node < tree->nodes.count; ++node) {
        FsNode& n = tree->nodes.data[node];
        if ((n.flags & (kFsDirectory | kFsVirtual | kFsListed)) != (kFsDirectory | kFsListed)) continue;
        u64 length = write_path(tree, node, buffer, sizeof(buffer));
        u64 changed = length != 0 ? os_path_changed(Str{buffer, length}) : 0;
        if (changed == 0 || changed >= since) n.flags &= static_cast<u16>(~kFsListed);
    }
}

u32 file_tree_child(FileTree* tree, u32 dir, Str name) {
    if (dir == 0 || name.len == 0 || name.len > kMaxName) return 0;
    u16 flags = tree->nodes.data[dir].flags;
    if (!(flags & kFsDirectory)) return 0;
    if (!(flags & kFsListed)) list_directory(tree, dir);
    u64 hash = name_hash(tree, dir, name);
    u32 found = find_child(tree, dir, name, hash);
    if (found == 0 && windows(tree) && dir == FileTree::kRoot && is_drive_name(name)) {
        found = add_node(tree, dir, name, kFsDirectory, hash);
    }
    return found;
}

u32 file_tree_lookup(FileTree* tree, u32 dir, Str path) {
    u64 at = 0;
    u32 node = path_start(tree, dir, path, &at);
    while (node != 0 && at < path.len) {
        while (at < path.len && is_separator(tree, path.data[at])) ++at;
        u64 start = at;
        while (at < path.len && !is_separator(tree, path.data[at])) ++at;
        Str part = {path.data + start, at - start};
        if (part.len == 0 || (part.len == 1 && part.data[0] == '.')) continue;
        if (part.len == 2 && part.data[0] == '.' && part.data[1] == '.') {
            // Only a directory has a parent to go to; the root and a drive are their own.
            if (!(tree->nodes.data[node].flags & kFsDirectory)) return 0;
            u32 parent = tree->nodes.data[node].parent;
            if (parent != 0 && !(windows(tree) && parent == FileTree::kRoot)) node = parent;
            continue;
        }
        node = file_tree_child(tree, node, part);
    }
    return node;
}

u32 file_tree_add(FileTree* tree, Str absolute_path, bool is_directory) {
    UC_CHECK(path_is_absolute(tree, absolute_path));
    u64 at = 0;
    u32 node = path_start(tree, FileTree::kRoot, absolute_path, &at);
    UC_CHECK(node != 0);
    while (at < absolute_path.len) {
        while (at < absolute_path.len && is_separator(tree, absolute_path.data[at])) ++at;
        u64 start = at;
        while (at < absolute_path.len && !is_separator(tree, absolute_path.data[at])) ++at;
        Str part = {absolute_path.data + start, at - start};
        if (part.len == 0) continue;
        UC_CHECK(part.len <= kMaxName);
        bool last = at == absolute_path.len;
        tree->nodes.data[node].flags |= kFsListed;
        u64 hash = name_hash(tree, node, part);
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
