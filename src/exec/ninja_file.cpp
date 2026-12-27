#include "exec/ninja_file.h"

#include "exec/sys.h"

#include <cstring>

namespace uc::exec {

#ifdef _WIN32
static const bool kWindowsPaths = true;
#else
static const bool kWindowsPaths = false;
#endif

// Rules whose variables name each other in a circle stop here.
static const u32 kMaxExpandDepth = 32;
// Files that include each other in a circle stop here.
static const u32 kMaxIncludeDepth = 32;

bool ninja_init(NinjaFile* file, Str cwd) {
    if (!arena_init(&file->arena, {.reserve_size = gigabytes(8), .name = "ninja file"})) return false;
    if (!arena_init(&file->scratch, {.reserve_size = gigabytes(1), .name = "ninja file scratch"})) return false;
    if (!strtab_init(&file->strings) || !strtab_init(&file->keys)) return false;
    file->node_text.init(&file->arena);
    file->producer.init(&file->arena);
    file->vars.init(&file->arena);
    file->rules.init(&file->arena);
    file->pools.init(&file->arena);
    file->scopes.init(&file->arena);
    file->paths.init(&file->arena);
    file->edges.init(&file->arena);
    file->defaults.init(&file->arena);
    file->node_text.push(StrId{});
    file->producer.push(0);
    file->rules.push({strtab_intern(&file->strings, str_lit("phony")), {}});
    file->pools.push(NinjaPool{});
    file->pools.push({strtab_intern(&file->strings, str_lit("console")), 1});

    char* key = push_array<char>(&file->arena, cwd.len);
    for (u64 i = 0; i < cwd.len; ++i) {
        char c = cwd.data[i];
        if (kWindowsPaths && c == '\\') c = '/';
        if (kWindowsPaths && c >= 'A' && c <= 'Z') c = static_cast<char>(c - 'A' + 'a');
        key[i] = c;
    }
    u64 len = cwd.len;
    while (len != 0 && key[len - 1] == '/') --len;
    file->cwd = Str{key, len};
    return true;
}

void ninja_destroy(NinjaFile* file) {
    strtab_destroy(&file->keys);
    strtab_destroy(&file->strings);
    arena_destroy(&file->scratch);
    arena_destroy(&file->arena);
    *file = {};
}

// ---------------------------------------------------------------- nodes

static bool is_slash(char c) { return c == '/' || (kWindowsPaths && c == '\\'); }

// The key of `path` (see the top of the header), written to `out`, which has room for it.
static Str path_key(Str cwd, Str path, char* out) {
    u64 n = 0;
    u64 root = 0;  // what ".." cannot go above: "/", "//", "c:/"
    u64 i = 0;
    while (i < path.len && i < 2 && is_slash(path.data[i])) {
        out[n++] = '/';
        ++i;
    }
    if (kWindowsPaths && n == 0 && path.len >= 3 && path.data[1] == ':' && is_slash(path.data[2])) {
        out[n++] = path.data[0];
        out[n++] = ':';
        out[n++] = '/';
        i = 3;
    }
    if (n == 2 && !kWindowsPaths) n = 1;
    root = n;
    while (i < path.len) {
        while (i < path.len && is_slash(path.data[i])) ++i;
        u64 start = i;
        while (i < path.len && !is_slash(path.data[i])) ++i;
        u64 len = i - start;
        const char* part = path.data + start;
        if (len == 0 || (len == 1 && part[0] == '.')) continue;
        if (len == 2 && part[0] == '.' && part[1] == '.') {
            u64 last = n;
            while (last > root && out[last - 1] != '/') --last;
            bool is_up = n - last == 2 && out[last] == '.' && out[last + 1] == '.';
            if (n > root && !is_up) {
                n = last > root ? last - 1 : root;
                continue;
            }
            if (n == root && root != 0) continue;  // above the root is the root
        }
        if (n > root) out[n++] = '/';
        std::memcpy(out + n, part, len);
        n += len;
    }
    if (n == 0 && path.len != 0) out[n++] = '.';
    if (kWindowsPaths) {
        for (u64 k = 0; k < n; ++k) {
            if (out[k] >= 'A' && out[k] <= 'Z') out[k] = static_cast<char>(out[k] - 'A' + 'a');
        }
    }
    if (cwd.len != 0 && n > cwd.len + 1 && out[cwd.len] == '/' && std::memcmp(out, cwd.data, cwd.len) == 0)
        return Str{out + cwd.len + 1, n - cwd.len - 1};
    return Str{out, n};
}

u32 ninja_node(NinjaFile* file, Str path) {
    if (path.len == 0) return 0;
    Temp temp = temp_begin(&file->scratch);
    char* room = push_array<char>(&file->scratch, path.len + 1);
    u32 node = strtab_intern(&file->keys, path_key(file->cwd, path, room)).value;
    temp_end(temp);
    if (node == file->node_text.count) {
        file->node_text.push(strtab_intern(&file->strings, path));
        file->producer.push(0);
    }
    return node;
}

u32 ninja_find_node(NinjaFile* file, Str path) {
    Temp temp = temp_begin(&file->scratch);
    char* room = push_array<char>(&file->scratch, path.len + 1);
    StrId id = {};
    bool found = strtab_find(&file->keys, path_key(file->cwd, path, room), &id);
    temp_end(temp);
    return found ? id.value : 0;
}

// ---------------------------------------------------------------- variables

static bool is_name_char(char c) {
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_' || c == '-';
}

// Where a variable is looked up: an edge's own variables, its rule's, then the file's.
struct VarLookup {
    const NinjaFile* file;
    Range edge_vars;
    u32 scope;
    const NinjaEdge* edge;  // null while its paths are being read: they see no rule, $in or $out
    bool quote_paths;
    u32 depth;
};

static void expand(const VarLookup& lookup, Str text, Text* out);

static bool needs_quotes(Str path) {
    for (u64 i = 0; i < path.len; ++i) {
        char c = path.data[i];
        bool plain = is_name_char(c) || c == '.' || c == '/' || c == '+' || c == ',' || c == ':' || c == '=' || c == '@' || c == '%';
        if (kWindowsPaths ? c == ' ' || c == '"' || c == '\t' : !plain) return true;
    }
    return path.len == 0;
}

static void put_path(Text* out, Str path, bool quote) {
    if (!quote || !needs_quotes(path)) {
        put(out, path);
        return;
    }
    char mark = kWindowsPaths ? '"' : '\'';
    put_char(out, mark);
    for (u64 i = 0; i < path.len; ++i) {
        if (path.data[i] == mark) put(out, kWindowsPaths ? "\\" : "'\\'");
        put_char(out, path.data[i]);
    }
    if (kWindowsPaths && path.len != 0 && path.data[path.len - 1] == '\\') put_char(out, '\\');
    put_char(out, mark);
}

static void put_paths(const VarLookup& lookup, Text* out, u32 first, u32 count, char between) {
    for (u32 i = 0; i < count; ++i) {
        if (i != 0) put_char(out, between);
        put_path(out, ninja_str(lookup.file, lookup.file->paths[first + i].text), lookup.quote_paths);
    }
}

static void put_var(const VarLookup& lookup, Str name, Text* out) {
    const NinjaFile* file = lookup.file;
    if (lookup.edge) {
        const NinjaEdge& edge = *lookup.edge;
        if (str_eq(name, str_lit("in"))) return put_paths(lookup, out, edge.inputs.first, edge.explicit_inputs, ' ');
        if (str_eq(name, str_lit("in_newline"))) return put_paths(lookup, out, edge.inputs.first, edge.explicit_inputs, '\n');
        if (str_eq(name, str_lit("out"))) return put_paths(lookup, out, edge.outputs.first, edge.explicit_outputs, ' ');
    }
    StrId id = {};
    if (!strtab_find(&file->strings, name, &id)) return;
    for (u32 v = lookup.edge_vars.first, end = v + lookup.edge_vars.count; v < end; ++v) {
        if (file->vars[v].name == id) return put(out, file->vars[v].text);
    }
    if (lookup.edge) {
        const NinjaRule& rule = file->rules[lookup.edge->rule];
        for (u32 v = rule.vars.first, end = v + rule.vars.count; v < end; ++v) {
            if (file->vars[v].name != id) continue;
            VarLookup inner = lookup;
            if (++inner.depth <= kMaxExpandDepth) expand(inner, file->vars[v].text, out);
            return;
        }
    }
    for (u32 s = lookup.scope + 1; s != 0; s = file->scopes[s - 1].parent) {
        const StrId* value = file->scopes[s - 1].vars.find(id);
        if (value) return put(out, ninja_str(file, *value));
    }
}

// Writes `text` with its variables and escapes replaced.
static void expand(const VarLookup& lookup, Str text, Text* out) {
    u64 i = 0;
    while (i < text.len) {
        u64 start = i;
        while (i < text.len && text.data[i] != '$') ++i;
        put(out, Str{text.data + start, i - start});
        if (i + 1 >= text.len) return;
        char c = text.data[++i];
        if (c == '\r' && i + 1 < text.len && text.data[i + 1] == '\n') c = text.data[++i];
        if (c == '\n') {  // a line that goes on: its indentation is not text
            ++i;
            while (i < text.len && text.data[i] == ' ') ++i;
        } else if (c == '{') {
            start = ++i;
            while (i < text.len && text.data[i] != '}') ++i;
            put_var(lookup, Str{text.data + start, i - start}, out);
            ++i;
        } else if (is_name_char(c)) {
            start = i;
            while (i < text.len && is_name_char(text.data[i])) ++i;
            put_var(lookup, Str{text.data + start, i - start}, out);
        } else {  // "$$", "$:", "$ "
            put_char(out, c);
            ++i;
        }
    }
}

Str ninja_edge_var(const NinjaFile* file, Arena* arena, u32 edge, const char* name, bool quote_paths) {
    const NinjaEdge& e = file->edges[edge];
    Text text = {};
    text_init(&text, arena);
    put_var({file, e.vars, e.scope, &e, quote_paths, 0}, str_from_cstr(name), &text);
    return text_str(&text);
}

// ---------------------------------------------------------------- reading

struct Reader {
    NinjaFile* file;
    NinjaError* error;
    Str name;
    const char* start;
    const char* at;  // the text ends with a NUL
    const char* end;
    u32 scope;
    u32 depth;
};

static bool fail(Reader* r, const char* message, Str detail = {}) {
    if (r->error->message) return false;
    u32 line = 1;
    for (const char* p = r->start; p < r->at; ++p) line += *p == '\n';
    *r->error = {message, push_str(&r->file->arena, detail), r->name, line};
    return false;
}

// A "$" at the end of a line joins the next line to it. Its length, or 0.
static u32 line_join(const char* p) {
    return p[0] == '$' && p[1] == '\n' ? 2 : p[0] == '$' && p[1] == '\r' && p[2] == '\n' ? 3 : 0;
}

static void skip_spaces(Reader* r) {
    for (;;) {
        if (*r->at == ' ') ++r->at;
        else if (u32 join = line_join(r->at)) r->at += join;
        else return;
    }
}

static bool at_line_end(const Reader* r) {
    return r->at >= r->end || *r->at == '\n' || (*r->at == '\r' && r->at[1] == '\n');
}

static void next_line(Reader* r) {
    while (r->at < r->end && *r->at != '\n') ++r->at;
    if (r->at < r->end) ++r->at;
}

static bool end_line(Reader* r) {
    skip_spaces(r);
    if (!at_line_end(r)) return fail(r, "expected the end of the line");
    next_line(r);
    return true;
}

// Moves past blank lines and comments. Returns whether the next line is indented.
static bool next_statement(Reader* r) {
    for (;;) {
        const char* line = r->at;
        while (*r->at == ' ') ++r->at;
        if (r->at < r->end && *r->at != '#' && !at_line_end(r)) {
            bool indented = r->at != line;
            return indented;
        }
        if (r->at >= r->end) return false;
        next_line(r);
    }
}

static Str read_name(Reader* r) {
    const char* start = r->at;
    while (is_name_char(*r->at) || *r->at == '.') ++r->at;
    Str name = {start, static_cast<u64>(r->at - start)};
    skip_spaces(r);
    return name;
}

// The rest of "name = value", with the value as written.
static bool read_value(Reader* r, Str* value) {
    if (*r->at != '=') return fail(r, "expected '='");
    ++r->at;
    skip_spaces(r);
    const char* start = r->at;
    while (!at_line_end(r)) {
        u32 join = line_join(r->at);
        r->at += join ? join : *r->at == '$' && r->at + 1 < r->end ? 2 : 1;
    }
    *value = {start, static_cast<u64>(r->at - start)};
    next_line(r);
    return true;
}

// The next path on the line as written. False at whatever is not one.
static bool read_path(Reader* r, Str* path) {
    const char* start = r->at;
    while (!at_line_end(r) && *r->at != ' ' && *r->at != ':' && *r->at != '|') {
        if (line_join(r->at)) break;
        r->at += *r->at == '$' && r->at + 1 < r->end ? 2 : 1;
    }
    *path = {start, static_cast<u64>(r->at - start)};
    skip_spaces(r);
    return path->len != 0;
}

static void read_paths(Reader* r, Array<Str>* paths) {
    Str path = {};
    while (read_path(r, &path)) paths->push(path);
}

static Str expand_here(Reader* r, Arena* arena, Str text, Range edge_vars = {}) {
    Text out = {};
    text_init(&out, arena);
    expand({r->file, edge_vars, r->scope, nullptr, false, 0}, text, &out);
    return text_str(&out);
}

// The indented "name = value" lines after a statement, as written.
static bool read_vars(Reader* r, Range* vars) {
    NinjaFile* file = r->file;
    vars->first = file->vars.count;
    while (next_statement(r)) {
        NinjaVar var = {};
        var.name = strtab_intern(&file->strings, read_name(r));
        if (!var.name.value) return fail(r, "expected a variable's name");
        if (!read_value(r, &var.text)) return false;
        file->vars.push(var);
    }
    vars->count = file->vars.count - vars->first;
    return true;
}

static u32 find_pool(const NinjaFile* file, StrId name) {
    for (u32 i = 1; i < file->pools.count; ++i) {
        if (file->pools[i].name == name) return i;
    }
    return 0;
}

static bool read_pool(Reader* r) {
    NinjaFile* file = r->file;
    NinjaPool pool = {};
    pool.name = strtab_intern(&file->strings, read_name(r));
    if (!pool.name.value) return fail(r, "expected a pool's name");
    if (!end_line(r)) return false;
    if (find_pool(file, pool.name)) return fail(r, "two pools have this name", ninja_str(file, pool.name));
    Range vars = {};
    if (!read_vars(r, &vars)) return false;
    bool has_depth = false;
    for (u32 v = vars.first; v < vars.first + vars.count; ++v) {
        if (!str_eq(ninja_str(file, file->vars[v].name), str_lit("depth"))) return fail(r, "a pool has only a depth");
        Str depth = expand_here(r, &file->arena, file->vars[v].text);
        has_depth = depth.len != 0 && depth.len < 10;
        pool.depth = 0;
        for (u64 i = 0; i < depth.len && has_depth; ++i) {
            has_depth = depth.data[i] >= '0' && depth.data[i] <= '9';
            pool.depth = pool.depth * 10 + static_cast<u32>(depth.data[i] - '0');
        }
    }
    if (!has_depth) return fail(r, "a pool needs a depth", ninja_str(file, pool.name));
    file->pools.push(pool);
    return true;
}

static bool read_rule(Reader* r) {
    NinjaFile* file = r->file;
    NinjaRule rule = {};
    rule.name = strtab_intern(&file->strings, read_name(r));
    if (!rule.name.value) return fail(r, "expected a rule's name");
    if (!end_line(r)) return false;
    bool added = false;
    file->scopes[r->scope].rules.find_or_add(rule.name, file->rules.count, &added);
    if (!added || rule.name == file->rules[0].name) return fail(r, "two rules have this name", ninja_str(file, rule.name));
    if (!read_vars(r, &rule.vars)) return false;
    file->rules.push(rule);
    return true;
}

static bool find_rule(const NinjaFile* file, u32 scope, StrId name, u32* rule) {
    *rule = 0;
    if (name == file->rules[0].name) return true;
    for (u32 s = scope + 1; s != 0; s = file->scopes[s - 1].parent) {
        const u32* found = file->scopes[s - 1].rules.find(name);
        if (!found) continue;
        *rule = *found;
        return true;
    }
    return false;
}

// Adds the paths, expanded with the edge's variables, to NinjaFile::paths.
static bool add_paths(Reader* r, Slice<Str> written, Range vars) {
    NinjaFile* file = r->file;
    for (Str text : written) {
        Str path = expand_here(r, &file->arena, text, vars);
        if (path.len == 0) return fail(r, "a path is empty");
        file->paths.push({ninja_node(file, path), strtab_intern(&file->strings, path)});
    }
    return true;
}

static bool read_build(Reader* r) {
    NinjaFile* file = r->file;
    Array<Str> outputs = {}, implicit_outputs = {}, inputs = {}, implicit_inputs = {}, order_only = {}, validations = {};
    Array<Str>* const lists[] = {&outputs, &implicit_outputs, &inputs, &implicit_inputs, &order_only, &validations};
    for (Array<Str>* list : lists) list->init(&file->arena);

    read_paths(r, &outputs);
    if (*r->at == '|') {
        ++r->at;
        skip_spaces(r);
        read_paths(r, &implicit_outputs);
    }
    if (outputs.count + implicit_outputs.count == 0) return fail(r, "expected the path of an output");
    if (*r->at != ':') return fail(r, "expected ':'");
    ++r->at;
    skip_spaces(r);

    NinjaEdge edge = {};
    edge.scope = r->scope;
    Str rule = read_name(r);
    StrId rule_name = {};
    if (!strtab_find(&file->strings, rule, &rule_name) || !find_rule(file, r->scope, rule_name, &edge.rule))
        return fail(r, "unknown rule", rule);

    read_paths(r, &inputs);
    while (*r->at == '|') {
        ++r->at;
        Array<Str>* list = &implicit_inputs;
        if (*r->at == '|') list = &order_only;
        else if (*r->at == '@') list = &validations;
        if (list != &implicit_inputs) ++r->at;
        skip_spaces(r);
        read_paths(r, list);
    }
    if (!end_line(r)) return false;

    if (!read_vars(r, &edge.vars)) return false;
    for (u32 v = edge.vars.first; v < edge.vars.first + edge.vars.count; ++v)
        file->vars[v].text = expand_here(r, &file->arena, file->vars[v].text);

    edge.outputs.first = file->paths.count;
    if (!add_paths(r, outputs.slice(), edge.vars) || !add_paths(r, implicit_outputs.slice(), edge.vars)) return false;
    // (CMake names some outputs twice, as a relative and as a full path. They are one node here.)
    u32 made = edge.outputs.first;
    for (u32 p = made; p < file->paths.count; ++p) {
        const NinjaPath path = file->paths[p];
        u32* producer = &file->producer[path.node];
        if (*producer == file->edges.count + 1) continue;
        if (*producer != 0) return fail(r, "two build statements make", ninja_str(file, path.text));
        *producer = file->edges.count + 1;
        edge.explicit_outputs += p < edge.outputs.first + outputs.count;
        file->paths[made++] = path;
    }
    file->paths.truncate(made);
    edge.outputs.count = made - edge.outputs.first;

    edge.inputs.first = file->paths.count;
    if (!add_paths(r, inputs.slice(), edge.vars)) return false;
    // (CMake 2.8 wrote phony edges that name themselves, which Ninja ignores.)
    if (ninja_is_phony(edge)) {
        u32 kept = edge.inputs.first;
        for (u32 p = kept; p < file->paths.count; ++p) {
            if (file->producer[file->paths[p].node] != file->edges.count + 1) file->paths[kept++] = file->paths[p];
        }
        file->paths.truncate(kept);
    }
    edge.explicit_inputs = file->paths.count - edge.inputs.first;
    if (!add_paths(r, implicit_inputs.slice(), edge.vars) || !add_paths(r, order_only.slice(), edge.vars)) return false;
    edge.inputs.count = file->paths.count - edge.inputs.first;
    edge.order_only = order_only.count;
    edge.validations.first = file->paths.count;
    if (!add_paths(r, validations.slice(), edge.vars)) return false;
    edge.validations.count = validations.count;

    file->edges.push(edge);
    u32 index = file->edges.count - 1;
    if (ninja_edge_var(file, &file->arena, index, "dyndep").len != 0)
        return fail(r, "dyndep files (C++20 modules) are not supported yet", rule);
    Str pool = ninja_edge_var(file, &file->arena, index, "pool");
    if (pool.len != 0) {
        file->edges[index].pool = find_pool(file, strtab_intern(&file->strings, pool));
        if (file->edges[index].pool == 0) return fail(r, "unknown pool", pool);
    }
    return true;
}

static bool read_file(NinjaFile* file, Str path, u32 scope, u32 depth, NinjaError* error);

static bool read_statement(Reader* r) {
    NinjaFile* file = r->file;
    Str word = read_name(r);
    if (word.len == 0) return fail(r, "expected a statement");
    if (*r->at == '=') {
        Str value = {};
        if (!read_value(r, &value)) return false;
        StrId name = strtab_intern(&file->strings, word);
        file->scopes[r->scope].vars.put(name, strtab_intern(&file->strings, expand_here(r, &file->arena, value)));
        return true;
    }
    if (str_eq(word, str_lit("build"))) return read_build(r);
    if (str_eq(word, str_lit("rule"))) return read_rule(r);
    if (str_eq(word, str_lit("pool"))) return read_pool(r);
    if (str_eq(word, str_lit("default"))) {
        Array<Str> targets = {};
        targets.init(&file->arena);
        read_paths(r, &targets);
        for (Str target : targets) {
            Str path = expand_here(r, &file->arena, target);
            u32 node = ninja_find_node(file, path);
            if (node == 0) return fail(r, "unknown target", path);
            file->defaults.push({node, strtab_intern(&file->strings, path)});
        }
        return end_line(r);
    }
    bool sub = str_eq(word, str_lit("subninja"));
    if (!sub && !str_eq(word, str_lit("include"))) return fail(r, "unknown statement", word);
    Str written = {};
    if (!read_path(r, &written)) return fail(r, "expected a path");
    Str path = expand_here(r, &file->arena, written);
    if (!end_line(r)) return false;
    if (r->depth >= kMaxIncludeDepth) return fail(r, "files include each other", path);
    u32 scope = r->scope;
    if (sub) {
        NinjaScope inner = {};
        inner.parent = r->scope + 1;
        inner.vars.init(&file->arena);
        inner.rules.init(&file->arena);
        scope = file->scopes.push(inner);
    }
    return read_file(file, path, scope, r->depth + 1, r->error);
}

static bool read_file(NinjaFile* file, Str path, u32 scope, u32 depth, NinjaError* error) {
    Str text = {};
    if (!exec::file_read(&file->arena, path, &text)) {
        *error = {"cannot read", path, {}, 0};
        return false;
    }
    Reader reader = {};
    reader.file = file;
    reader.error = error;
    reader.name = path;
    reader.start = text.data;
    reader.at = text.data;
    reader.end = text.data + text.len;
    reader.scope = scope;
    reader.depth = depth;
    for (;;) {
        bool indented = next_statement(&reader);
        if (reader.at >= reader.end) return true;
        if (indented) return fail(&reader, "unexpected indented line");
        if (!read_statement(&reader)) return false;
    }
}

bool ninja_load(NinjaFile* file, Str path, NinjaError* error) {
    NinjaScope scope = {};
    scope.vars.init(&file->arena);
    scope.rules.init(&file->arena);
    file->scopes.push(scope);
    return read_file(file, path, 0, 0, error);
}

}  // namespace uc::exec
