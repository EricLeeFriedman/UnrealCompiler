// What is const is judged in a template's instance too, and private names through their class.
struct S { int x; void N(); void M() const; };
template<class T> struct C {
    int v; mutable int m; int* p; int a[3]; T t; T* q;
    void Assign() const { v = 1; } // error
    void Step() const { ++v; } // error
    void Element() const { a[1] = 2; } // error
    void Call() const { t.N(); } // error
    void Reference() const { int& r = v; } // error
    void Fine() const { m = 1; ++m; *p = 1; p[0] = 2; q->N(); t.M(); const int& r = v; }
    void NotCalled() const { v = 1; } // error (as clang-cl 20 has it: it depends on no parameter)
};
void Use(C<S>& c) { c.Assign(); c.Step(); c.Element(); c.Call(); c.Reference(); c.Fine(); }
template<class T> void Set(const T& x) { x.x = 1; } // error
void UseSet() { Set(S{}); }
template<class T> void Keep(T& x) { x = 1; ++x; }
void UseKeep() { int a = 0; Keep(a); }
class CNames {
    enum class EHidden { a };
    void Use() { auto x = CNames::EHidden::a; }
public:
    enum class EShown { a };
};
void Names() {
    auto A = CNames::EHidden::a; // error
    auto B = CNames::EShown::a;
}
struct FHiddenBase { private: FHiddenBase(); };
struct FFromHidden : FHiddenBase {};
struct FKeptBase { protected: FKeptBase(); };
struct FFromKept : FKeptBase {};
void Bases() {
    FFromHidden A; // error
    FFromKept B;
}
