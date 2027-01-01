// A base that is an instance of a class template, given what none of its constructors takes.
struct P {};
struct F {};
template <class T> struct N { N(const P&, int = 0); N(const F*, int); };
struct A : N<short> { A(const P& f) : N<short>(&f) {} };  // error
struct B : N<short> { typedef N<short> Super; B(const P& f) : Super(&f) {} };  // error
struct C : N<short> { typedef N<short> Super; C(const P& f); };
C::C(const P& f) : Super(&f) {}  // error
struct D : N<short> { typedef N<short> Super; D(const P& f) : Super(f) {} };
struct E : N<short> { E(const P& f) : N<short>(f, 1) {} E(const F* f) : N(f, 2) {} E(int, const P& f) : N<short>{f} {} };
template <class T> struct G;
template <> struct G<int> : N<short> { typedef G<int> Me; G(const P& f) : N<short>(f) {} G(int) : Me(P{}) {} G(char) : G<int>(1) {} };  // (its own)
