// flags: -Werror -Winconsistent-dllimport -Wdll-attribute-on-redeclaration -Wclass-conversion
__declspec(dllimport) void a();
void a() {}  // error
void c();
__declspec(dllimport) void c();  // error
__declspec(dllexport) void e();
__declspec(dllexport) void e() {}
__declspec(dllexport) void f();
void f() {}
__declspec(dllimport) void j();
inline void j() {}
__declspec(dllimport) extern int v;
__declspec(dllimport) extern int v;
void over(int);
__declspec(dllexport) void over(float);
struct K { operator K&(); };  // error
struct B {};
struct D : B { operator B&(); };  // error
struct E : B { operator int(); };
struct F { virtual operator F&(); };
__declspec(dllimport) void forced();
__forceinline void forced() {}
void defined() {}
__declspec(dllexport) void defined();
struct G : B { explicit operator const B&() const; };  // error
struct H : B { operator B*(); };
