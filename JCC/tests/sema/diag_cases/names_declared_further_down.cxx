// A class's members see nothing of what the namespace declares further down.
struct Early { long b = Late{}; }; // error
struct Earlier { int f() { return Late{}; } }; // error
struct Late {};
struct Fine { long b = 0; Inner f() { return Inner{}; } struct Inner {}; };
struct Base { struct Pair { int a; }; };
template <class T> struct Derived : T { int f() { return Pair{1}.a; } };
int g() { Derived<Base> d; return d.f(); }
