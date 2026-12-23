// BLAKE3, the first eight bytes of it: the hash that .debug$H has for each type, by which the linker tells
// that two objects describe the same one. The algorithm is https://github.com/BLAKE3-team/BLAKE3-specs.
#pragma once

#include "base/core.h"

namespace uc::be {

u64 blake3_64(const u8* data, u64 size);

}  // namespace uc::be
