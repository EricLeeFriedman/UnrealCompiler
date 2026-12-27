// Function templates of which each has the nearer reference for one parameter: neither is the more specialized, so a call is ambiguous.
template<class T> concept Cl = __is_class(T);
struct A {}; struct C {};
template<Cl T, class U> bool f(const T&, U&&);
template<Cl T, class U> bool f(T&, const U&);
bool a1(const A& a, const C& c) { return f(a, c); } // error
template<class T, class U> bool g(const T&, U&&);
template<class T, class U> bool g(T&, const U&);
bool a2(const A& a, const C& c) { return g(a, c); } // error
template<Cl T> bool h(T);
template<Cl T> bool h(T&&);
bool a3(A& a) { return h(a); }
template<Cl T> bool k(T);
template<class T> bool k(T&&);
bool a4(A& a) { return k(a); } // error
template<class T> requires Cl<T> bool m(T);
template<class T> requires Cl<T> bool m(T&);
bool a5(A& a) { return m(a); } // error
template<Cl T> bool n(T);
template<class T> bool n(T);
bool a6(A& a) { return n(a); }
template<Cl T, class U> bool o(T, U*);
template<class T, Cl U> bool o(T*, U);
bool a7(A* a) { return o(a, a); } // error
template<class T, class U> bool r(const T&, volatile U&);
template<class T, class U> bool r(T&, U&);
bool b1(const A& a, volatile C& c) { return r(a, c); }
template<class T, class U> bool q(const T&, U&);
template<class T, class U> bool q(T&, const U&);
bool b2(const A& a, const C& c, A& x, C& y) { return q(a, c) + q(a, y) + q(x, c) + q(x, y); } // error
template<class T, class U> bool v(const T&, U&, T = T());
template<class T, class U> bool v(T&, const U&);
bool b3(const A& a, const C& c) { return v(a, c); } // error
struct M { template<class T, class U> bool q(const T&, U&) const; template<class T, class U> bool q(T&, const U&) const; };
bool b4(const M& m, const A& a, const C& c) { return m.q(a, c); } // error
template<class T, class U> bool w(const T&, U&); 
template<class T, class U> bool w(T&, const U&);
bool w(const A&, const C&);
bool b5(const A& a, const C& c) { return w(a, c); }
template<class T> bool x(const T&, T&&);
template<class T> bool x(T&, const T&);
bool b6(const A& a) { return x(a, a) + x(a, A()); } // error
