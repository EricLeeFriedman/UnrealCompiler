// A range-based for over a class for which no begin, or no end, can be called; and classes with a member of only one of the names, for which the
// functions beside the class are taken.
namespace r1 { struct T {}; int* begin(int*); int* end(int*); void f(T t) {
 for (auto b : t) {} } }  // error
namespace r2 { struct T { int* begin(); }; void f(T t) {
 for (auto b : t) {} } }  // error
namespace r3 { struct T { int* begin(int); int* end(); }; void f(T t) {
 for (auto b : t) {} } }  // error
namespace r4 { struct T {}; int* begin(T&); void f(T t) {
 for (auto b : t) {} } }  // error
namespace v1 { struct T { int begin; }; int* begin(T&); int* end(T&); void f(T t) { for (auto b : t) {} } }
namespace v2 { struct T { int* end(); }; int* begin(T&); int* end(T&); template <class U> void f(U t) { for (auto b : t) {} } void g(T t) { f(t); } }
namespace v3 { struct T {}; int* begin(const T&); int* end(T); void f(T t) { for (auto b : t) {} } }
namespace r5 { struct T { int* begin(); }; template <class U> void f(U t) {
 for (auto b : t) {}  // error
 } void g(T t) { f(t); } }
