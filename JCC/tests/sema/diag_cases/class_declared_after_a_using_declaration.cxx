namespace N { struct S {}; struct Q {}; struct R; }
using N::S;
struct S;  // (the one of N again, as clang takes it)
using N::Q;
struct Q {};  // error
using N::R;
struct R {};
