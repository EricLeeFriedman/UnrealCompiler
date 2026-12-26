// A call of an object that converts to two pointers to functions which fit it equally well is ambiguous.
using F1 = void (*)(int);
using F2 = int (*)(int);
struct O { operator F1() const; operator F2() const; };
struct E { explicit operator F1() const; operator F2() const; };
struct R { operator F1() &; operator F2() &&; };
template<bool B> struct Q { operator F1() const requires B; operator F2() const requires (!B); };
struct B1 { operator F1() const; }; struct D1 : B1 { operator F1() const; };
struct B2 { operator F2() const; }; struct D2 : B1, B2 {};
struct D3 : O { using O::operator F1; };
using L = void (*)(long); using S = void (*)(short);
struct LS { operator L(); operator S(); };
struct Best { operator F1(); operator S(); };
void unambiguous() {
    E()(1);
    R r;
    r(1);
    R()(1);
    Q<true>()(1);
    D1()(1);
    Best()(1);
}
void one() { O()(1); }                  // error
void from_two_bases() { D2()(1); }      // error
void equal_conversions() { LS()(1); }   // error
void of_a_const_object() { const O co; co(1); }  // error
