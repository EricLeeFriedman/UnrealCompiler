#include "base/core.h"

#include <atomic>

#include "base/os.h"

namespace uc {

static std::atomic<FatalHandler> g_fatal_handler{nullptr};

FatalHandler set_fatal_handler(FatalHandler handler) {
    return g_fatal_handler.exchange(handler);
}

u32 format_u64(char* out, u64 value) {
    char tmp[20];
    u32 n = 0;
    do {
        tmp[n++] = static_cast<char>('0' + value % 10);
        value /= 10;
    } while (value != 0);
    for (u32 i = 0; i < n; ++i) out[i] = tmp[n - 1 - i];
    return n;
}

void fatal(const char* file, int line, const char* message) {
    if (FatalHandler handler = g_fatal_handler.load()) {
        handler(file, line, message);
    }
    char line_text[24];
    u32 line_len = format_u64(line_text, line < 0 ? 0u : static_cast<u64>(line));
    os_write(2, "fatal: ", 7);
    if (file) os_write(2, file, std::strlen(file));
    os_write(2, ":", 1);
    os_write(2, line_text, line_len);
    os_write(2, ": ", 2);
    if (message) os_write(2, message, std::strlen(message));
    os_write(2, "\n", 1);
    os_abort();
}

}  // namespace uc
