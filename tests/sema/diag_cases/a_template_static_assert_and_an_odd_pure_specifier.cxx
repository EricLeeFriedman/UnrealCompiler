template<typename T> static_assert(sizeof(T) != 1, "x"); // error
struct V { virtual int f() = 1; }; // error
#define PURE = 0
struct W { virtual void f() PURE; virtual void g() = 0, h() = 0; int i(int x = 3) const; };
