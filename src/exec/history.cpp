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

// Reads the entry that starts at `*at` and moves `*at` to the next line. False if the line is
// not an entry.
static bool next_entry(Str text, u64* at, u64* key, u32* ms) {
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
    u64 value = 0;
    for (u64 d = i + 17; d < end; ++d) {
        char c = text.data[d];
        if (c < '0' || c > '9' || value > 0xFFFFFFFFull) return false;
        value = value * 10 + static_cast<u64>(c - '0');
    }
    if (k == ~0ull || value > 0xFFFFFFFFull) return false;
    *key = k;
    *ms = static_cast<u32>(value);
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

    HashMap<u64, u32> times = {};
    times.init(&graph->scratch, line_count(history));
    for (u64 at = 0; at < history.len;) {
        u64 key = 0;
        u32 ms = 0;
        if (next_entry(history, &at, &key, &ms)) times.put(key, ms);
    }

    bool* timed = push_array_zero<bool>(&graph->scratch, u64{n} + 1);
    graph->timed_count = 0;
    graph->estimated_count = 0;
    for (u32 i = 0; i < n && times.count != 0; ++i) {
        u32* ms = times.find(history_key(*graph, i));
        if (!ms) continue;
        actions[i].cost_ms = max_of<u32>(*ms, 1);
        actions[i].flags |= kActionTimed;
        timed[i] = true;
        ++graph->timed_count;
    }

    // A new file in a module most likely costs about what the module's other files do.
    for (u32 g = 1; g < graph->groups.count && graph->timed_count != 0; ++g) {
        u64 sum = 0;
        u32 known = 0;
        for (u32 next = graph->groups[g].first; next != 0; next = graph->compiles[next - 1].next_in_group) {
            if (!timed[next - 1]) continue;
            sum += actions[next - 1].cost_ms;
            ++known;
        }
        if (known == 0 || known == graph->groups[g].count) continue;
        u32 average = max_of<u32>(static_cast<u32>(sum / known), 1);
        for (u32 next = graph->groups[g].first; next != 0; next = graph->compiles[next - 1].next_in_group) {
            if (timed[next - 1]) continue;
            actions[next - 1].cost_ms = average;
            actions[next - 1].flags |= kActionTimed;
            ++graph->estimated_count;
        }
    }
    temp_end(temp);
    if (graph->timed_count != 0) graph_prioritize(graph);
}

static void put_entry(Text* text, u64 key, u32 ms) {
    for (u32 shift = 64; shift != 0;) {
        shift -= 4;
        put_char(text, "0123456789abcdef"[(key >> shift) & 15]);
    }
    put_char(text, ' ');
    put_u64(text, ms);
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
        put_entry(text, key, static_cast<u32>(min_of<u64>(max_of<u64>(ms, 1), 0xFFFFFFFFull)));
    }
    for (u64 at = 0; at < old_history.len;) {
        u64 key = 0;
        u32 ms = 0;
        if (next_entry(old_history, &at, &key, &ms) && !written.contains(key)) {
            written.put(key, 0);
            put_entry(text, key, ms);
        }
    }
    temp_end(temp);
}

}  // namespace uc::exec
