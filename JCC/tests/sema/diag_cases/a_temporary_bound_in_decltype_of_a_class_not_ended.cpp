// A reference bound to an object made of braces, "decltype(T{1})" with T "const C&&", of an aggregate whose destructor is deleted.
struct C1 { short x; ~C1() = delete; };  // plain-data-ok: what is tested
struct C2 { short x; };
struct C3 { C3(int); ~C3() = delete; };  // plain-data-ok: what is tested
template <class T> auto t7(int) -> decltype(T{1}, char()); template <class T> long long t7(...);
template <class T> auto t9(int) -> decltype(T{{}}, char()); template <class T> long long t9(...);
static_assert(sizeof(t7<const C1&&>(0)) == 8);
static_assert(sizeof(t7<C1&&>(0)) == 8);
static_assert(sizeof(t7<const C1&>(0)) == 8);
static_assert(sizeof(t9<const C1&&>(0)) == 8);
static_assert(sizeof(t7<const C2&&>(0)) == 1);
static_assert(sizeof(t7<const C3&&>(0)) == 1);
static_assert(sizeof(t7<const C1&&>(0)) == 1); // error
