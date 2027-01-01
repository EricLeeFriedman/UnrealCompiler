struct P { int a, b; };
struct B { int a, b; explicit operator bool() const; };
P p(); B b();
void f() { if (auto [x, y] = p()) {} } // error
void g() { switch (auto [x, y] = p()) { default: ; } } // error
void h() { if (auto [x, y] = b()) {} while (auto [x2, y2] = b()) { break; } }
template <class T> concept C = true;
int v = C; // error
bool w = C<int>;
template <C T> void k(C auto c) requires C<T> {}
int r __asm__("named");
int pieces __asm__("" "pieces");
int s asm(L"wide"); // error
void t() __asm__(""); // error
