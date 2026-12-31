struct P { int i; float f; };
struct S { unsigned r; struct P x[100]; int bits : 3; };
struct incomplete;

int fine = __builtin_offsetof(struct S, x[4].f);
int bit = __builtin_offsetof(struct S, bits);                       // error
int none = __builtin_offsetof(struct incomplete, a);                // error

void offsets(void) {
    int a = __builtin_offsetof(struct S, x[42].f2);                 // error
    int b = __builtin_offsetof(int, x);                             // error
    int c[__builtin_offsetof(struct S, x[42].f) > 0 ? 1 : -1];
    int d[__builtin_offsetof(struct S, x[42].g) > 0 ? 1 : -1];      // error
}

void __fastcall ignored_here();
void __vectorcall none_said_either();                               // error
void __fastcall said(void);
void __stdcall only_warned();

int g(void);
void chain(int *p) {
    __builtin_call_with_static_chain(g(), p);
    __builtin_call_with_static_chain(g, p);                         // error
    __builtin_call_with_static_chain(g(), 42);                      // error
    __annotation(L"a", L"b");
    __annotation();                                                 // error
    __annotation("narrow");                                         // error
}

void count(unsigned u, __int128 w, short s) {
    __builtin_clzg(u, s);
    __builtin_clzg(u, w);                                           // error
}
void __vectorcall given_before(void);
void __vectorcall given_before();
void __vectorcall named_first(void);
void __vectorcall named_first();
