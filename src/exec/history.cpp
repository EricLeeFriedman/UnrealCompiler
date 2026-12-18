#include "exec/history.h"

#include "base/hash.h"
#include "base/hash_map.h"

namespace uc::exec {

static const char kHeader[] = "ucc-build history 1\n";

u64 history_key(const Graph& graph, u32 action) {
    const Action& a = graph.actions[action];
    u64 key;
    if (a.outputs.count != 0) {
        key = hash_str(graph_str(&graph, graph.files[a.outputs.first]));
    } else {
        key = hash_str(graph_str(&graph, a.command_args), hash_str(graph_str(&graph, a.command_path)));
    }
    // All-ones is the one key a HashMap cannot hold.
    return key == ~0ull ? 0 : key;
}

static i32 hex_digit(char c) {
    if (c >= '0' && c <= '9') return c - '0';
    if (c >= 'a' && c <= 'f') return c - 'a' + 10;
    return -1;
}

// Reads the entry that starts at `*at` and moves `*at` to the next line: the time, then, from an
// agent, the memory it peaked at in MB (0 when the line has none). False if the line is not an
// entry.
static bool read_number(Str text, u64* i, u64 end, u32* value) {
    u64 v = 0;
    u64 start = *i;
    while (*i < end && text.data[*i] >= '0' && text.data[*i] <= '9' && v <= 0xFFFFFFFFull) v = v * 10 + static_cast<u64>(text.data[(*i)++] - '0');
    if (*i == start || v > 0xFFFFFFFFull) return false;
    *value = static_cast<u32>(v);
    return true;
}

static bool next_entry(Str text, u64* at, u64* key, u32* ms, u32* peak_mb) {
    u64 i = *at;
    u64 end = i;
    while (end < text.len && text.data[end] != '\n') ++end;
    *at = end < text.len ? end + 1 : end;
    if (end > i && text.data[end - 1] == '\r') --end;

    if (end - i < 18 || text.data[i + 16] != ' ') return false;
    u64 k = 0;
    for (u64 d = 0; d < 16; ++d) {
        i32 digit = hex_digit(text.data[i + d]);
        if (digit < 0) return false;
        k = k << 4 | static_cast<u64>(digit);
    }
    u64 pos = i + 17;
    u32 time = 0;
    u32 peak = 0;
    if (!read_number(text, &pos, end, &time)) return false;
    if (pos < end && (text.data[pos] != ' ' || (++pos, !read_number(text, &pos, end, &peak)))) return false;
    if (pos != end || k == ~0ull) return false;
    *key = k;
    *ms = time;
    *peak_mb = peak;
    return true;
}

static u32 line_count(Str text) {
    u32 lines = 1;
    for (u64 i = 0; i < text.len; ++i) lines += text.data[i] == '\n';
    return lines;
}

void history_apply(Graph* graph, Str history) {
    u32 n = graph->actions.count;
    Action* actions = graph->actions.data;
    Temp temp = temp_begin(&graph->scratch);

    HashMap<u64, u64> times = {};  // the time | the peak in MB << 32
    times.init(&graph->scratch, line_count(history));
    for (u64 at = 0; at < history.len;) {
        u64 key = 0;
        u32 ms = 0;
        u32 peak_mb = 0;
        if (next_entry(history, &at, &key, &ms, &peak_mb)) times.put(key, ms | u64{peak_mb} << 32);
    }

    bool* timed = push_array_zero<bool>(&graph->scratch, u64{n} + 1);
    graph->timed_count = 0;
    graph->estimated_count = 0;
    for (u32 i = 0; i < n && times.count != 0; ++i) {
        u64* entry = times.find(history_key(*graph, i));
        if (!entry) continue;
        actions[i].cost_ms = max_of<u32>(static_cast<u32>(*entry), 1);
        actions[i].peak_mb = static_cast<u32>(*entry >> 32);
        actions[i].flags |= kActionTimed;
        timed[i] = true;
        ++graph->timed_count;
    }

    // A new file in a module most likely costs about what the module's other files do, in time
    // and in memory (the memory weighs it for agents: uba_remote_weight).
    for (u32 g = 1; g < graph->groups.count && graph->timed_count != 0; ++g) {
        u64 sum = 0;
        u32 known = 0;
        u64 peak_sum = 0;
        u32 peaks = 0;
        for (u32 next = graph->groups[g].first; next != 0; next = graph->compiles[next - 1].next_in_group) {
            if (!timed[next - 1]) continue;
            sum += actions[next - 1].cost_ms;
            ++known;
            if (actions[next - 1].peak_mb == 0) continue;
            peak_sum += actions[next - 1].peak_mb;
            ++peaks;
        }
        if (known == 0 || known == graph->groups[g].count) continue;
        u32 average = max_of<u32>(static_cast<u32>(sum / known), 1);
        u32 peak_average = peaks != 0 ? static_cast<u32>(peak_sum / peaks) : 0;
        for (u32 next = graph->groups[g].first; next != 0; next = graph->compiles[next - 1].next_in_group) {
            if (timed[next - 1]) continue;
            actions[next - 1].cost_ms = average;
            actions[next - 1].flags |= kActionTimed;
            if (peak_average != 0) {
                actions[next - 1].peak_mb = peak_average;
                actions[next - 1].flags |= kActionPeakEstimated;
            }
            ++graph->estimated_count;
        }
    }
    temp_end(temp);
    if (graph->timed_count != 0) graph_prioritize(graph);
}

static void put_entry(Text* text, u64 key, u32 ms, u32 peak_mb) {
    for (u32 shift = 64; shift != 0;) {
        shift -= 4;
        put_char(text, "0123456789abcdef"[(key >> shift) & 15]);
    }
    put_char(text, ' ');
    put_u64(text, ms);
    if (peak_mb != 0) {
        put_char(text, ' ');
        put_u64(text, peak_mb);
    }
    put_char(text, '\n');
}

void put_history(Text* text, Graph* graph, Slice<ActionResult> results, Str old_history) {
    Temp temp = temp_begin(&graph->scratch);
    HashMap<u64, u32> written = {};
    written.init(&graph->scratch, static_cast<u32>(results.count));

    put(text, kHeader);
    for (u32 i = 0; i < results.count; ++i) {
        if (results[i].state != ActionState::Succeeded) continue;
        u64 key = history_key(*graph, i);
        bool added = false;
        written.find_or_add(key, 0, &added);
        if (!added) continue;  // two actions with one key: the first one's time stands
        u64 ms = results[i].wall_ns / 1000000;
        // The peak an agent measured. One measured here can be far too low: a compile the
        // compile server ran shows only the small process that handed it over. So a local
        // measurement never lowers what an earlier build recorded, which weighs the action for
        // agents (uba_remote_weight).
        u64 peak_mb = results[i].peak_bytes >> 20;
        if (!results[i].remote && !(graph->actions[i].flags & kActionPeakEstimated))
            peak_mb = max_of<u64>(peak_mb, graph->actions[i].peak_mb);
        put_entry(text, key, static_cast<u32>(min_of<u64>(max_of<u64>(ms, 1), 0xFFFFFFFFull)),
                  static_cast<u32>(min_of<u64>(peak_mb, 0xFFFFFFFFull)));
    }
    for (u64 at = 0; at < old_history.len;) {
        u64 key = 0;
        u32 ms = 0;
        u32 peak_mb = 0;
        if (next_entry(old_history, &at, &key, &ms, &peak_mb) && !written.contains(key)) {
            written.put(key, 0);
            put_entry(text, key, ms, peak_mb);
        }
    }
    temp_end(temp);
}

}  // namespace uc::exec
