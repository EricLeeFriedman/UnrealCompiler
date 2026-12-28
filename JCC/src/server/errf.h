#pragma once

#include "server/os.h"

namespace uc::jcc {

// printf to stderr through a stack buffer; no heap and no stdio streams.
void errf(const char* format, ...);

}  // namespace uc::jcc
