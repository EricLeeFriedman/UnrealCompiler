// flags: -Wmismatched-tags
struct A; class A {};  // error
class B; struct B {};  // error
struct C {}; class C* c;  // error
class D {}; void take(struct D d);  // error
template<class T> struct E; template<class T> class E {};  // error
struct G; struct G; class G;  // error
class H {}; struct Friendly { friend struct H; };  // error
struct I {}; class I; class I;  // error
struct L; class L;  // error
class L;
class Y; struct Y;  // error
struct Y {};  // error
namespace M { struct N; } class M::N* pointer;  // error
#define FORWARD class N2
struct N2;
FORWARD;  // error
struct R; struct S { friend class R; };  // error
template<class T> struct V {}; template<> class V<int> {};
namespace O { class P; } namespace Q { struct P; }
struct W; struct W {}; void of_w(struct W*);
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wmismatched-tags"
struct Quiet; class Loud {};
#pragma clang diagnostic pop
class Quiet; struct Quiet;  // error
struct Loud; class Loud;  // error
