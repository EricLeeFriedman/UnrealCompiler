// flags: -Wint-to-pointer-cast -Wpointer-to-int-cast -Wunknown-attributes -Wdeprecated-declarations
struct S{int a;}; int gi; long long gl; char gc; bool gb; enum En{E0}; En ge;
void a1(){ int* p=(int*)gi; } // error
void a2(){ int* r=(int*)gc; } // error
void a3(){ void* q=(void*)gl; int* s=(int*)E0; int* t=(int*)true; int* u=(int*)0; int* v=(int*)5; S* w=reinterpret_cast<S*>(gl); }
void b1(int* p){ int x=(int)p; } // error
void b2(int* p){ long y=(long)p; } // error
void b3(int* p){ int w=reinterpret_cast<int>(p); } // error
void b4(int* p){ long long ok=(long long)p; bool bb=(bool)p; long long k=(long long)&gi; }
[[foo::bar]] void f1(); // error
[[nodiscardx]] void f2(); // error
[[nodiscard]] int f3(); [[maybe_unused]] int f4; [[gnu::unused]] int f5; [[msvc::forceinline]] inline void f6(){} [[clang::no_destroy]] int f7; [[__nodiscard__]] int f8();
struct [[deprecated]] Old{int a; void m(){ Old o; }};
Old o1; // error
void c1(){ Old o2; } // error
void c2(){ Old* p3; } // error
[[deprecated]] void c3(){ Old o4; }
typedef int Fine; Fine o5;
struct [[deprecated("use New")]] Old2{};
Old2 o6; // error
enum Small { small1 }; enum class Tiny : unsigned char { t }; void enums(Small s, Tiny t){ int* p = (int*)s; p = (int*)t; }
