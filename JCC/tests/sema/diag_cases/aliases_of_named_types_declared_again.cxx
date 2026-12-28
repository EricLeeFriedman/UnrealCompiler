struct A {};
struct B {};
using T = A;
using T = B;                                                     // error
typedef long L;
using U = L;
using U = int;                                                   // error
namespace N { struct S {}; enum E { e }; }
using V = N::S;
using V = int;                                                   // error
using W = N::E;
using W = N::E;
using X = A *;
using X = A *;
using X = struct A *;
typedef A Y;
using Y = A;
namespace M = N;
using Z = M::S;
using Z = N::S;
