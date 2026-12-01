// One request/response exchange with the server, shared by the shim and by the server's own
// --ping, --stats and --stop commands.
#pragma once

#include "server/os.h"

namespace uc::ucc {

enum class Exchange {
    Ok,           // `reply` holds a well-formed response (its status may still be an error)
    NoServer,     // nothing is listening on the endpoint
    ConnectFailed,
    IoFailed,     // the connection broke before a full response arrived
};

struct Reply {
    ResponseHeader header;
    Bytes text;
};
UC_ASSERT_PLAIN_DATA(Reply);

Exchange exchange(Arena* arena, OsStr endpoint, Bytes request, bool attach_stdio, u32 busy_timeout_ms, Reply* reply);

// printf to stderr through a stack buffer; no heap and no stdio streams.
void errf(const char* format, ...);

}  // namespace uc::ucc
