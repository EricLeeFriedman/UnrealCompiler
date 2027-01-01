struct B { B(); B(int); };
void f() {
    B::B(); // error
    B b = B::B(1); // error
}
struct D : B { D(); D(int) : B::B() {} };
D::D() : B::B(1) {}
class T { enum F : int; };
enum T::F : int { q };
int g() { return T::q; } // error
struct U { enum F : int; };
enum U::F : int { r };
int h() { return U::r; }
extern constexpr int e1 = 2147483647 + 1; // error
extern constexpr int e2; // error
extern constexpr int e3 = 4;
extern const int e4;
static_assert(e3 == 4, "");
