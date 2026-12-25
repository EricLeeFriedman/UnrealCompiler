#include "server/errf.h"

#include <cstdarg>
#include <cstdio>
#include <cstring>

namespace uc::ucc {

void errf(const char* format, ...) {
    char buffer[2048];
    va_list args;
    va_start(args, format);
    int n = vsnprintf(buffer, sizeof(buffer), format, args);
    va_end(args);
    if (n < 0) return;
    u64 size = static_cast<u64>(n) < sizeof(buffer) ? static_cast<u64>(n) : sizeof(buffer) - 1;
    os_write_stderr({reinterpret_cast<const u8*>(buffer), size});
}

}  // namespace uc::ucc
