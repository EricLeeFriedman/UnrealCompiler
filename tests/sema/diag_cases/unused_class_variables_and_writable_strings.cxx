// flags: -Wunused-variable -Wwritable-strings
struct Plain { int a; };
union U { int a; char b; };
struct Ends { ~Ends(); };
struct Made { Made(); };
struct [[maybe_unused]] Quiet { int a; };
struct [[gnu::warn_unused]] Told { Told(); ~Told(); };
void a() { Plain x; } // error
void b() { U u; } // error
void c() { Plain x = {1}; } // error
void d() { Ends e; Made m; Quiet q; }
void e() { Told t; } // error
void f() { char* p = "x"; (void)p; } // error
void g() { wchar_t* w = L"y"; (void)w; } // error
void h() { const char* c = "z"; char a[] = "q"; (void)c; (void)a; }
struct S { int a; char* c; };
S s = {1, "a"}; // error
char* gp = "g"; // error
char* arr[] = {"a"}; // error
char* r() { return "x"; } // error
void take(char*);
void call() { take("z"); } // error
