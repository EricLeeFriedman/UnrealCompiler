// flags: -Wdefaulted-function-deleted -Wvexing-parse -Warray-bounds
// What is copied from is as const as the function's own parameter says, and a mutable member's is not const.
struct V { V(V&) = default; V(); };
struct N1 { V v; N1(N1&) = default; };
struct N2 : V { N2(N2&) = default; };
struct N3 { V v[3]; N3(N3&) = default; };
struct W { W& operator=(W&); };
struct N4 { W w; N4& operator=(N4&) = default; };
struct Y { Y(Y&); Y(const Y&) = delete; };
struct N5 { mutable Y z; N5(const N5&) = default; };
struct N6 { Y z; N6(const N6&) = default; };  // error
struct N7 { const Y z; N7(N7&) = default; };  // error
struct Mo { Mo(Mo&&); };
struct N8 { Mo m; N8(N8&&) = default; };
struct N9 { const Mo m; N9(N9&&) = default; };  // error
struct U0 {};
struct T { T(U0); };
void f1() { T a(const U0()); }
void f2() { T a(struct U0()); }
void f3() { T a(U0()); }  // error
extern int arr[4];
void sink(int);
void g1() { if (const int k = 0) sink(arr[7]); }
void g2() {
    if (const int k = 1) sink(arr[7]);  // error
    else sink(arr[8]);
}
void g3() { if (int k = 0) sink(arr[7]); }  // error
void g4() { while (constexpr bool k = false) sink(arr[7]); }
