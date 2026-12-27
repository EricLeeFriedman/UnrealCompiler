// flags: -Wdefaulted-function-deleted
struct NoCopy { NoCopy(); NoCopy(const NoCopy&) = delete; NoCopy& operator=(const NoCopy&) = delete; };
struct A { NoCopy n; A(const A&) = default; A& operator=(const A&) = default; };  // error
struct B { int& r; B() = default; };  // error
struct C { int& r; C& operator=(const C&) = default; };  // error
struct D { const int c; D& operator=(D&&) = default; };  // error
struct E : NoCopy { E(const E&) = default; };  // error
struct F : NoCopy { F(F&&) = default; };  // error
struct K { struct P { P(int); } p; K() = default; };  // error
struct L { ~L() = delete; };
struct M { L l; ~M() = default; };  // error
class Guarded { friend struct Q; Guarded(); Guarded(const Guarded&); ~Guarded(); };
struct Q { Guarded g; Q() = default; Q(const Q&) = default; };
struct Base { protected: Base() = default; Base(const Base&) = default; ~Base() = default; };
struct Derived : Base { Derived() = default; Derived(const Derived&) = default; ~Derived() = default; };
struct Abstract { virtual void f() = 0; virtual ~Abstract() = default; };
struct Made : Abstract { void f() override {} Made() = default; Made(const Made&) = default; };
int global;
struct R { int& r = global; const int c = 1; R() = default; R(const R&) = default; };
struct MO { MO() = default; MO(MO&&) = default; MO& operator=(MO&&) = default; };
struct S { MO m[2]; S() = default; S(S&&) = default; S& operator=(S&&) = default; };
template<class T> struct H { T t; H(const H&) = default; };
struct Y { H<int> h; Y(const Y&) = default; };
namespace N { class Maker; }
class Hidden { friend class N::Maker; Hidden() = default; };
namespace N { class Maker : Hidden { public: Maker() = default; }; }
struct State { private: friend struct Archive; State(); State(const State&); State& operator=(const State&); virtual ~State() = 0; };
struct Archive : State { Archive() = default; Archive(const Archive&) = default; Archive& operator=(const Archive&) = default; };
