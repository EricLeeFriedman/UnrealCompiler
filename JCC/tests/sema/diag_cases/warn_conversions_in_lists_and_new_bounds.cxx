// flags: -Wconversion -Wsign-conversion -Wshorten-64-to-32 -Wimplicit-int-float-conversion -Wno-c++11-narrowing
struct S { int a; unsigned b; };
struct P { P(unsigned, unsigned) {} };
enum { NONE = -1 };
void f(unsigned u, int i, long long l, double d, unsigned long long n, char c, bool t) {
    S s{ u, i }; // error
    S s2 = { i, u };
    int x{ u }; // error
    float z{ d }; // error
    S s3{ l }; // error
    float whole{ l };
    float wholes[2] = { l, 16777217 };
    S s4{ 1, 2u };
    int* p = new int[i]; // error
    int* q = new int[u];
    int* r = new int[n]{};
    char* w = new char[c]; // error
    int* v = new int[4];
    P m(0, t ? u * sizeof(int) : 1);
    P o(0, t ? n : 1); // error
}
