// The first parameter of "operator delete" is "void*": only a class's destroying delete takes a pointer to its class.
namespace std { struct destroying_delete_t {}; }
struct A { void operator delete(A*, decltype(sizeof 0)) = delete; }; // error
struct B { void operator delete(B*); }; // error
struct C { void operator delete(int*, decltype(sizeof 0)); }; // error
void operator delete(int*); // error
struct D { void operator delete(const void*); }; // error
struct E { void operator delete(void*); void operator delete[](void*, decltype(sizeof 0)); };
struct F { void operator delete(F*, std::destroying_delete_t); };
typedef void V;
struct G { static void operator delete(V*); };
template <class T> struct H { void operator delete(void*); void operator delete(H*, std::destroying_delete_t); };
H<int>* h;
