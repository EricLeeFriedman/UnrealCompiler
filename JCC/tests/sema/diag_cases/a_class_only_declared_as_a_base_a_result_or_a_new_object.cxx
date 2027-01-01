struct Never;
struct Later;
Never made();
Never* pointer();
Never& reference();

struct A : Never {};                 // error
struct B : public Never {};          // error
struct Fine {};
struct C : Fine, private Never {};   // error
void news() {
    new Never;                       // error
    new Never(1);                    // error
    new Never[2];                    // error
}
void calls() {
    made();                          // error
}
void takes(Never n) {}               // error
Never gives() { throw 1; }           // error

// Valid: pointers, references, declarations alone, unevaluated operands, templates, and a
// class defined further on.
void declared(Never n);
Never gives_declared();
void valid(Never* p, Never& r) {
    Never* q = pointer();
    Never& s = reference();
    decltype(made()) * d = p;
    using Result = decltype(made());
    Result* e = p;
    new Never*;
    new (Never*)(p);
    new Never*[3];
}
template <class T> struct Based : T {};
template <class T> struct Also : Never { T t; }; // error
template <class T> void generic(T* p) { new T; new Never; made(); }
struct Deletes { Never gone() = delete; void g(Never) = delete; };
Later later();
void take_later(Later l);
struct Later { int x; };
struct D : Later {};
Later defined(Later l) { new Later; later(); return l; }
