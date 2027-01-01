// The operator new and operator delete of a class: one must be there that takes the arguments, and using-declarations must name one.
using size_t = decltype(sizeof 0);
namespace std { enum class align_val_t : size_t {}; }
struct Tag { int t; };
struct C { static void* operator new(size_t n); static void* operator new(size_t n, int k, double d = 2); };
void f1() { new (std::align_val_t(64), Tag{3}) C; }  // error
void f2() { new (Tag{4}) C; }  // error
void f3() { new (1) C; new C; }
struct D { static void operator delete(void* p, int); };
void f4(D* d) { delete d; }  // error
struct B1 { static void operator delete(void* p); };
struct B2 { static void operator delete(void* p); };
struct M : B1, B2 {};
void f5(M* m) { delete m; }  // error
struct Empty {};
struct N : Empty { using Empty::operator delete; };  // error
struct O : Empty { using Empty::operator new[]; };  // error
struct P : B1 { using B1::operator delete; };
struct V { static void operator delete(void* p, int); virtual ~V() {} };  // error
class Kept { static void operator delete(void* p); };
struct W : Kept { virtual ~W() {} };  // error
class Friendly { static void operator delete(void* p); friend struct X; };
struct X : Friendly { virtual ~X() {} };
class Closed : B1 {};
struct Y : Closed { virtual ~Y() {} };  // error
namespace Other {
using ::operator new;
using ::operator delete;
}
void* f6() { return new (std::align_val_t(4)) Empty; }
void* f7() { return ::new (std::align_val_t(4)) int[3]; }
void* f8() { return new (Tag{1}) int; }  // error
