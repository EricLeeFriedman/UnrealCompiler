struct C { C(); C(const C&) = delete; C(C&&); int v; };
struct Ex { explicit Ex(); };
struct HE { int a; Ex e; };
struct Pd { private: Pd(); };
struct HP { int a; Pd p; };
struct St { const char* s; char t[4]; };
struct Em {};
struct Vd : virtual Em { int a; };
struct Ab { virtual void f(); int a; };
struct Dl { Dl() = delete; int a; };
struct Der : C {};
extern Der derived;
C FromDerived = derived;  // error
void Statement(C p) { [p] {}; }  // error
void ByDefault(C p) { [=] { return p.v; }; }  // error
void Renamed(C p) { auto l = [q = p] {}; }  // error
void Unused(C p) { [&p] {}; }
C Static() { static C a; return a; }  // error
C Constant() { const C a; return a; }  // error
C Local() { C a; return a; }
auto Deduced(C& a) { return a; }  // error
struct Braces { C c; Braces(C x) : c{x} {} };  // error
struct Base : C { Base(const C& x) : C(x) {} };  // error
struct Default { C c = FromDerived; };  // error
HE h6 = {1};  // error
HP h11 = {1};  // error
St s2 = {"a", "abcd"};  // error
St s1 = {"a", "abc"};
Vd v2 = {1};  // error
Ab n6 = {1};  // error
void Empty() { Dl v5{}; }  // error
void New() { char* z = new char[3]{"abc"}; }  // error
struct Counted { Counted(int); };
struct Brings : virtual Counted { using Counted::Counted; virtual void f(); };
Brings Brought{1};
Brings BroughtToo = {1};
