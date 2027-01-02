// A return type's const, braces outside initializers, and a type name as a value.
typedef unsigned long long size_type;
size_type f(const int *o);
const size_type f(const int *o) { return 0; }   // error
__declspec(dllexport) int g(int *s);
__declspec(dllexport) const int g(int *s) { return 0; }   // error
struct P { int x; };
void h(struct P);
void i(struct P *p) {
    struct P q = {0};
    q = (struct P){1};
    h((struct P){.x = 1});
    *p = q;
}
int j(a, b) int a; char *b; { return a; }
typedef int Instr;
int k(dictionary* d, const char* dictionary, int n);   // error
int m(void) { int x; x = {}; return x; }   // error
int n(void) { return {}; }   // error
void o(void) { h({}); }   // error
int q(void) { return sizeof(&Instr); }   // error
typedef struct { int ts; } TString;
int r(void) { return TString.ts; }   // error
