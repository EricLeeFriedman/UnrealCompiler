// predefines: #define _MSVC_LANG 202002L
template<class T> concept C = true;
struct A { int x, y; };
C auto [x, y] = A{1, 2}; // error
alignas(16) int al;
alignas(double) int f alignas; // error
int* p = new int[2]{1, 2};
int (*q)[3] = new int[2][3];
int (*r)[3] = new int[][3]{{1, 2, 3}};
void g() { new int[][]{ {1} }; } // error
constexpr struct pixel { int x; }; // error
constexpr struct K { int v; } k{1};
int operator""_y(auto); // error
struct B { bool operator==(const B&) const && = default; }; // error
struct D { bool operator==(const D&) const & = default; D& operator=(const D&) && = default; };
