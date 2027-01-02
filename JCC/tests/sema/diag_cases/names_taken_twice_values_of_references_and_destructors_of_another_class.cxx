// A class template only a friend declares is not found, a name keeps its linkage and its kind, and a destructor is its own class's.
template <class T> struct V { friend class Hidden; };
template <class T> struct V2 { template <class U> friend class Fr; };
V2<int> v2;
class Fr *fr;  // error
typedef struct { int a; } T1;
struct T1;  // error
typedef struct T2 { int a; } T2;
struct T2;
extern int i; extern "C" int i;  // error
extern "C" int j; extern int j;
struct Member { struct type {}; typedef int type; };  // error
struct Same { struct type {}; typedef struct type type; };
typedef int &Ref;
void values() { Ref r = Ref(); }  // error
typedef int &&Temporary;
void braced() { int &&r = Temporary{1}; }
struct En { enum E { a = 100 }; int d; static int s; };
void addresses(En x) {
    (void)&x.d;
    (void)&x.s;
    (void)&x.a;  // error
}
void locals() {
    extern void declared();
    struct L {
        friend void declared();
        friend void missing();  // error
    };
}
void over(int); void over(double);
void loop(int n) {
    for (int k = 0; k < n; ++k, over(k)) {}
    for (;; over) {}  // error
}
struct Gone { ~Gone(); };
struct From : Gone {};
struct Other {};
void ended(Other o, From f, From *p) {
    f.Gone::~Gone();
    p->Gone::~Gone();
    o.Gone::~Gone();  // error
}
typedef int C; typedef double D;
void scalar(C o) {
    o.C::~C();
    o.D::~C();  // error
}
struct Unrelated {};
struct Base {};
struct Derived : Base {};
void casts(Other &c, Base &b, Derived &d, int Base::*m, int *q) {
    (void)static_cast<Derived &>(b);
    (void)static_cast<Base &>(d);
    (void)static_cast<Unrelated &>(c);  // error
    (void)const_cast<int Base::*>(m);
    (void)const_cast<int Base::*>(q);  // error
}
struct Conv { operator short(); operator bool() const; };
Conv::operator short() { return 0; }
Conv::operator int() { return 0; }  // error
struct NoBase { NoBase(int); };
struct NotIts : From { using NoBase::NoBase; };  // error
struct Ret { virtual Base *f(); };
struct Hidden2 : private Base {};
struct Ret2 : Ret { Hidden2 *f() override; };  // error
struct Autonew { auto operator new(decltype(sizeof(0))); };  // error
template <static class T> struct Stored {};  // error
const char few[2] = "abc";  // error
const int *none = new const int;  // error
struct Declared;
struct RetFirst { virtual Base *f(); };
struct RetNever : RetFirst { Declared *f() override; };  // error
typedef int Base::*ToBase; typedef int Derived::*ToDerived;
void members(ToBase b) {
    (void)const_cast<ToBase>(b);
    (void)const_cast<ToDerived>(b);  // error
}
struct Held4 {
    char four[4];
    char five[5];
    Held4() : four("bugs"),  // error
              five("bugs") {}
};

// (Valid: who may convert to a private base, and a result type written after the parameters.)
struct OfFriend;
struct Reached : private Base { friend struct OfFriend; };
struct OfFriend : Ret { Reached *f() override; };
struct Around : private Base { struct Inside : Ret { Around *f() override; }; };
struct Arrow { auto operator new(decltype(sizeof(0))) -> void*; };
void local_friends() {
    void declared(int);
    struct Local {
        friend void declared(int);
        friend void declared();  // error
    };
}
