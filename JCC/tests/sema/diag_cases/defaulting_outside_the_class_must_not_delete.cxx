struct N { N(); N(N&&) = delete; N(const N&); N& operator=(const N&) = delete; };
struct C { C(); C(C&&); C(const C&); C& operator=(const C&); N n; };
C::C() = default;
C::C(C&&) = default; // error
C::C(const C&) = default;
C& C::operator=(const C&) = default; // error
struct R { R(); int& r; };
R::R() = default; // error
struct M { M(); int* p = nullptr; const int k = 0; };
M::M() = default;
