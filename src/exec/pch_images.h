// The images of the precompiled headers a build uses (src/server/cc_compile.h). An image is only
// for the build of ucc that made it, and UBT does not know of it: when the package is upgraded,
// UBT keeps every PCH that is up to date, with the image the old build made, and without this
// every compile that uses one would read the header itself. Before a build starts, ucc-build
// has our compiler check the image of each PCH the build's compiles use and that no action of
// the build makes (`<compiler> --ucc-pch-image <pch>`, which makes it again if another build of
// ucc made it), and says what it found.
#pragma once

#include "exec/graph.h"
#include "exec/sys.h"
#include "exec/text.h"

namespace uc::exec {

struct PchImages {
    u32 current;  // made by this build of ucc
    u32 remade;   // made by another build of ucc, and made again
    u32 failed;   // made by another build, and could not be made again: their compiles read the header
    u32 kept;     // made by another build, and left as they are (the check ran under UBA)
    u32 errors;   // the check itself did not run, or crashed
    u64 wall_ns;
};
UC_ASSERT_PLAIN_DATA(PchImages);

// Checks the image of every PCH that a compile run by one of `compilers` (our shim) includes as
// its first forced include, when no action of the graph makes it, `jobs` at a time.
PchImages pch_images_refresh(Arena* arena, Spawner* spawner, const Graph& graph, Slice<StrId> compilers, u32 jobs);

// One line on what pch_images_refresh found; nothing when every image was this build's.
void put_pch_images_summary(Text* text, const PchImages& images);

}  // namespace uc::exec
