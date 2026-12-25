#pragma once

#include "server/os.h"

namespace uc::ucc {

// printf to stderr through a stack buffer; no heap and no stdio streams.
void errf(const char* format, ...);

}  // namespace uc::ucc
