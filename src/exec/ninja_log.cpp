#include "exec/ninja_log.h"

#include "base/hash.h"
#include "exec/sys.h"

#include <cstring>

namespace uc::exec {

static const char kMagic[] = "ucc-ninja log 1\n";
static const u32 kMagicSize = sizeof(kMagic) - 1;

// Every record is a RecordHead and `size` bytes. A path's are its text, padded to 4 bytes with NULs; the
// first path of a file is number 1, the next 2, and so on. An output's are an OutputRecord and the numbers
// of its deps.
struct RecordHead {
    u32 size;
    u32 check;  // hash of the bytes
    u32 is_output;
};
UC_ASSERT_PLAIN_DATA(RecordHead);

struct OutputRecord {
    u64 command;
    u64 started;
    u64 output_time;
    u32 wall_ms;
    u32 peak_mb;
    u32 output;
    u32 has_deps;
};
UC_ASSERT_PLAIN_DATA(OutputRecord);

// A log with more dead records than this, and more dead than live ones, is written again.
static const u32 kRewriteDead = 1000;

bool ninja_log_init(NinjaLog* log, Str path) {
    if (!arena_init(&log->arena, {.reserve_size = gigabytes(8), .name = "ninja log"})) return false;
    log->path = push_str(&log->arena, path);
    log->records.init(&log->arena);
    log->by_node.init(&log->arena);
    log->deps.init(&log->arena);
    log->file_ids.init(&log->arena);
    log->records.push(NinjaRecord{});
    return true;
}

void ninja_log_destroy(NinjaLog* log) {
    arena_destroy(&log->arena);
    *log = {};
}

// Room for every node in the arrays that have an entry for each.
static void fit_nodes(NinjaLog* log, const NinjaFile* file) {
    u32 missing = ninja_node_count(file) - log->by_node.count;
    if (missing == 0) return;
    std::memset(log->by_node.push_n(missing), 0, u64{missing} * 4);
    std::memset(log->file_ids.push_n(missing), 0, u64{missing} * 4);
}

const NinjaRecord* ninja_log_find(const NinjaLog* log, u32 node) {
    u32 record = node < log->by_node.count ? log->by_node[node] : 0;
    return record ? &log->records[record] : nullptr;
}

static void set_record(NinjaLog* log, u32 node, const NinjaRecord& record) {
    if (log->by_node[node] != 0) {
        ++log->dead;
        log->records[log->by_node[node]] = record;
    } else {
        log->by_node[node] = log->records.push(record);
    }
}

static u32 check_of(const void* data, u64 size) { return static_cast<u32>(hash_bytes(data, size)); }

void ninja_log_load(NinjaLog* log, NinjaFile* file) {
    fit_nodes(log, file);
    Str text = {};
    bool good = file_read(&log->arena, log->path, &text) && text.len >= kMagicSize && std::memcmp(text.data, kMagic, kMagicSize) == 0;
    Array<u32> nodes = {};  // per number in the file: its node
    nodes.init(&log->arena);
    nodes.push(0);
    u64 at = kMagicSize;
    while (good && at < text.len) {
        RecordHead head = {};
        good = text.len - at >= sizeof(head);
        if (!good) break;
        std::memcpy(&head, text.data + at, sizeof(head));
        at += sizeof(head);
        const char* bytes = text.data + at;
        good = head.size <= text.len - at && head.size != 0 && head.size % 4 == 0 && check_of(bytes, head.size) == head.check;
        if (!good) break;
        at += head.size;
        if (!head.is_output) {
            Str path = {bytes, head.size};
            while (path.len != 0 && path.data[path.len - 1] == 0) --path.len;
            u32 node = ninja_node(file, path);
            fit_nodes(log, file);
            nodes.push(node);
            log->file_ids[node] = nodes.count - 1;
            continue;
        }
        OutputRecord out = {};
        good = head.size >= sizeof(out);
        if (!good) break;
        std::memcpy(&out, bytes, sizeof(out));
        u32 count = (head.size - sizeof(out)) / 4;
        NinjaRecord record = {out.command, out.started, out.output_time, out.wall_ms, out.peak_mb, {log->deps.count, count}, out.has_deps != 0};
        u32* deps = log->deps.push_n(count);
        if (count != 0) std::memcpy(deps, bytes + sizeof(out), u64{count} * 4);
        good = out.output != 0 && out.output < nodes.count;
        for (u32 i = 0; i < count && good; ++i) {
            good = deps[i] < nodes.count;
            if (good) deps[i] = nodes[deps[i]];
        }
        if (good) set_record(log, nodes[out.output], record);
    }
    log->file_id_count = nodes.count - 1;
    log->started = good;
    log->file_size = text.len;
    if (text.len != 0 && (!good || (log->dead > kRewriteDead && log->dead > log->records.count)))
        ninja_log_rewrite(log, file, &file->scratch);
}

static void put_bytes(Text* text, const void* data, u64 size) { text->chars.append(static_cast<const char*>(data), static_cast<u32>(size)); }

// The node's number in the file, with a record of its path first if it had none.
static u32 put_node(NinjaLog* log, const NinjaFile* file, Text* text, u32 node) {
    if (log->file_ids[node] != 0) return log->file_ids[node];
    Str key = strtab_get(&file->keys, StrId{node});
    static const char kZeros[4] = {};
    u32 at = text->chars.count;
    RecordHead head = {};
    head.size = static_cast<u32>((key.len + 3) & ~u64{3});
    put_bytes(text, &head, sizeof(head));
    put(text, key);
    put_bytes(text, kZeros, head.size - key.len);
    head.check = check_of(text->chars.data + at + sizeof(head), head.size);
    std::memcpy(text->chars.data + at, &head, sizeof(head));
    return log->file_ids[node] = ++log->file_id_count;
}

static void put_record(NinjaLog* log, const NinjaFile* file, Text* text, Arena* scratch, u32 output, const NinjaRecord& record, Slice<u32> deps) {
    u32* ids = push_array<u32>(scratch, deps.count);
    OutputRecord out = {record.command, record.started, record.output_time, record.wall_ms, record.peak_mb,
                        put_node(log, file, text, output), record.has_deps};
    for (u32 i = 0; i < deps.count; ++i) ids[i] = put_node(log, file, text, deps[i]);
    u32 at = text->chars.count;
    RecordHead head = {static_cast<u32>(sizeof(out) + deps.count * 4), 0, 1};
    put_bytes(text, &head, sizeof(head));
    put_bytes(text, &out, sizeof(out));
    put_bytes(text, ids, deps.count * 4);
    head.check = check_of(text->chars.data + at + sizeof(head), head.size);
    std::memcpy(text->chars.data + at, &head, sizeof(head));
}

bool ninja_log_add(NinjaLog* log, NinjaFile* file, Arena* scratch, Slice<u32> outputs, Slice<u64> times, NinjaRecord record,
                   Slice<u32> deps) {
    Temp temp = temp_begin(scratch);
    fit_nodes(log, file);
    u64 size = 0;
    if (file_size(scratch, log->path, &size); size != log->file_size) ninja_log_rewrite(log, file, scratch);
    Text text = {};
    text_init(&text, scratch);
    if (!log->started) put_bytes(&text, kMagic, kMagicSize);
    bool has_deps = record.has_deps;
    for (u32 i = 0; i < outputs.count; ++i) {
        record.output_time = times[i];
        record.has_deps = has_deps && i == 0;
        Slice<u32> own = record.has_deps ? deps : Slice<u32>{};
        record.deps = {log->deps.count, static_cast<u32>(own.count)};
        log->deps.append(own.data, static_cast<u32>(own.count));
        set_record(log, outputs[i], record);
        put_record(log, file, &text, scratch, outputs[i], record, own);
    }
    ucc::OsStr path = ucc::os_from_utf8(scratch, {reinterpret_cast<const u8*>(log->path.data), log->path.len});
    bool ok = ucc::os_append_file(path, {reinterpret_cast<const u8*>(text.chars.data), text.chars.count});
    log->started = true;
    log->file_size += text.chars.count;
    temp_end(temp);
    return ok;
}

bool ninja_log_rewrite(NinjaLog* log, NinjaFile* file, Arena* scratch) {
    Temp temp = temp_begin(scratch);
    fit_nodes(log, file);
    if (log->file_ids.count != 0) std::memset(log->file_ids.data, 0, u64{log->file_ids.count} * 4);
    log->file_id_count = 0;
    log->dead = 0;
    // (One buffer in the log's arena, whose lists of numbers go in the scratch.)
    Text text = {};
    text_init(&text, &log->arena);
    put_bytes(&text, kMagic, kMagicSize);
    bool any = false;
    for (u32 node = 0; node < log->by_node.count; ++node) {
        const NinjaRecord* record = ninja_log_find(log, node);
        if (!record) continue;
        any = true;
        Temp one = temp_begin(scratch);
        put_record(log, file, &text, scratch, node, *record, {log->deps.data + record->deps.first, record->deps.count});
        temp_end(one);
    }
    log->started = any;
    bool ok = false;
    log->file_size = any ? text.chars.count : 0;
    if (!any) {
        ok = file_delete(scratch, log->path);
    } else {
        Text name = {};
        text_init(&name, scratch);
        put(&name, log->path);
        put(&name, ".new");
        Str written = text_str(&name);
        ok = file_write(scratch, written, text_str(&text)) &&
             ucc::os_replace_file(ucc::os_from_utf8(scratch, {reinterpret_cast<const u8*>(written.data), written.len}),
                                  ucc::os_from_utf8(scratch, {reinterpret_cast<const u8*>(log->path.data), log->path.len}));
    }
    temp_end(temp);
    return ok;
}

}  // namespace uc::exec
