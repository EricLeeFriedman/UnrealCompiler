#include "server/client.h"

#include <cstdarg>
#include <cstdio>
#include <cstring>

namespace uc::ucc {

Exchange exchange(Arena* arena, OsStr endpoint, Bytes request, bool attach_stdio, u32 busy_timeout_ms, Reply* reply) {
    ClientConn conn = {};
    Connect connected = os_connect(endpoint, busy_timeout_ms, &conn);
    if (connected == Connect::NoServer) return Exchange::NoServer;
    if (connected != Connect::Ok) return Exchange::ConnectFailed;

    Exchange result = Exchange::IoFailed;
    ResponseHeader header;  // plain-data-ok: read only after os_client_read has filled all of it
    if (os_client_write(&conn, request, attach_stdio) && os_client_read(&conn, &header, sizeof(header)) &&
        validate_response_header(header)) {
        u64 text_size = header.total_size - sizeof(header);
        u8* text = push_array<u8>(arena, text_size + 1);
        if (text_size == 0 || os_client_read(&conn, text, text_size)) {
            reply->header = header;
            reply->text = {text, text_size};
            result = Exchange::Ok;
        }
    }
    os_client_close(&conn);
    return result;
}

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
