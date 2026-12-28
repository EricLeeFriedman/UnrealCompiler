// A cast that drops const at any level of a pointer, and casts that do not.
struct A { int v; };
typedef int A::*Member;
void casts(const A* from, A* plain, const int** deep, int** bare, const int* const* fixed) {
    (void)reinterpret_cast<A*&>(from);         // error
    (void)static_cast<A*&>(from);              // error
    (void)static_cast<const A*&>(plain);       // error
    (void)reinterpret_cast<int**>(deep);       // error
    (void)reinterpret_cast<int**>(fixed);      // error
    (void)reinterpret_cast<char**>(deep);      // error
    (void)static_cast<const int**>(bare);      // error
    (void)reinterpret_cast<const A*&>(from);
    (void)static_cast<const A* const&>(plain);
    (void)reinterpret_cast<const int* const*>(bare);
    (void)static_cast<const int* const*>(bare);
    (void)reinterpret_cast<Member&>(from);
    (void)reinterpret_cast<const char* const*>(deep);
    (void)const_cast<A*&>(from);
    (void)const_cast<int**>(fixed);
    (void)(A*&)from;
    (void)(int**)deep;
    (void)reinterpret_cast<char*>(bare);
    (void)reinterpret_cast<unsigned long long&>(from);
}
