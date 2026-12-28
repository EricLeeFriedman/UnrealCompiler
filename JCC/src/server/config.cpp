#include "server/config.h"

#include <cstring>

namespace uc::jcc {

const char* os_old_env_name(const char* name, char (&out)[64]) {
    const u64 len = strlen(name);
    if (strncmp(name, "JCC_", 4) != 0 || len >= sizeof(out)) return nullptr;
    memcpy(out, name, len + 1);
    out[0] = 'U';
    out[1] = 'C';
    return out;
}

static bool is_space(u8 c) { return c == ' ' || c == '\t' || c == '\r'; }

static Bytes trim(const u8* begin, const u8* end) {
    while (begin < end && is_space(*begin)) ++begin;
    while (end > begin && is_space(end[-1])) --end;
    return {begin, static_cast<u64>(end - begin)};
}

static bool key_is(Bytes key, const char* name) {
    u64 i = 0;
    for (; i < key.size && name[i]; ++i)
        if (key.data[i] != static_cast<u8>(name[i])) return false;
    return i == key.size && name[i] == 0;
}

static bool parse_u32(Bytes value, u32* out) {
    if (value.size == 0 || value.size > 9) return false;
    u32 n = 0;
    for (u64 i = 0; i < value.size; ++i) {
        if (value.data[i] < '0' || value.data[i] > '9') return false;
        n = n * 10 + (value.data[i] - '0');
    }
    *out = n;
    return true;
}

Config parse_config(Bytes text) {
    Config cfg = {};
    const u8* at = text.data;
    const u8* end = text.data + text.size;
    if (text.size >= 3 && at[0] == 0xEF && at[1] == 0xBB && at[2] == 0xBF) at += 3;  // UTF-8 BOM

    for (u32 line_no = 1; at < end; ++line_no) {
        const u8* line_end = at;
        while (line_end < end && *line_end != '\n') ++line_end;
        Bytes line = trim(at, line_end);
        at = line_end < end ? line_end + 1 : end;

        if (line.size == 0 || line.data[0] == '#') continue;
        const u8* eq = line.data;
        const u8* stop = line.data + line.size;
        while (eq < stop && *eq != '=') ++eq;
        Bytes key = trim(line.data, eq);
        if (eq == stop || key.size == 0) {
            if (!cfg.error_line) cfg.error_line = line_no;
            continue;
        }
        Bytes value = trim(eq + 1, stop);

        if (key_is(key, "real_compiler")) cfg.real_compiler = value;
        else if (key_is(key, "pch_debug_info")) {
            if (!parse_u32(value, &cfg.pch_debug_info) && !cfg.error_line) cfg.error_line = line_no;
        } else if (key_is(key, "frontend")) {
            if (!parse_u32(value, &cfg.frontend) && !cfg.error_line) cfg.error_line = line_no;
        } else if (key_is(key, "clang")) cfg.clang = value;
        else if (key_is(key, "backend")) cfg.backend = value;
        else if (key_is(key, "resource_dir")) cfg.resource_dir = value;
        else if (key_is(key, "cache_dir")) cfg.cache_dir = value;
        else if (key_is(key, "frontend_log")) cfg.frontend_log = value;
        else if (key_is(key, "frontend_timeout_s")) {
            if (!parse_u32(value, &cfg.frontend_timeout_s) && !cfg.error_line) cfg.error_line = line_no;
        } else if (key_is(key, "frontend_debug_info")) {
            if (!parse_u32(value, &cfg.frontend_debug_info) && !cfg.error_line) cfg.error_line = line_no;
        } else if (key_is(key, "pch_image")) {
            u32 on = 0;
            if (!parse_u32(value, &on) && !cfg.error_line) cfg.error_line = line_no;
            cfg.no_pch_image = on == 0 ? 1 : 0;
        }
    }
    return cfg;
}

}  // namespace uc::jcc
