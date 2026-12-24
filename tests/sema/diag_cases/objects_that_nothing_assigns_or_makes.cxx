// Objects of classes whose copy and move assignments are deleted, classes made of one object that no constructor takes, and
// conversion functions that a class does not have.
struct Constant { const int c = 1; };
struct Reference { int& r; };
struct Holds { Constant c; };
struct Derived : Constant {};
struct Row { Constant a[2]; };
struct Moves { Moves& operator=(Moves&&); };
struct Assigns { const int c = 1; Assigns& operator=(const Assigns&); };
struct Kept { const Assigns a; };
struct Holder { Assigns a; };
struct Static { static const int c = 1; int x; };
struct Unnamed { union { const int a; int b; }; };  // (clang assigns it)
struct Handle { const Handle& operator=(const Handle&) const; };
struct Handles { const Handle h; };
struct Hidden {
    void take(Hidden& o) { *this = o; }

private:
    Hidden& operator=(const Hidden&);
};

void t1(Constant& a, Constant& b) { a = b; }  // error
void t2(Reference& a, Reference& b) { a = b; }  // error
void t3(Holds& a, Holds& b) { a = b; }  // error
void t4(Derived& a, Derived& b) { a = b; }  // error
void t5(Row& a, Row& b) { a = b; }  // error
void t6(Moves& a, Moves& b) { a = b; }  // error
void t7(Kept& a, Kept& b) { a = b; }  // error
void t8(Constant& a) { a = Constant{}; }  // error
void t9(Constant& a) { a = {}; }  // error
void t10(Constant& a, Constant& b) { a.operator=(b); }  // error
void t11(Constant& a, Derived& b) { a = b; }  // error
void t12(Moves& a, Moves& b) { a = static_cast<Moves&&>(b); }
void t13(Assigns& a, Assigns& b) { a = b; }
void t14(Holder& a, Holder& b) { a = b; }
void t15(Static& a, Static& b) { a = b; }
void t16(Unnamed& a, Unnamed& b) { a = b; }
void t17(Handles& a, Handles& b) { a = b; }

struct None {};
struct Number { operator int(); };
struct Below : Number {};
struct Big { int a[4]; Big(int); };
struct Made { explicit Made(None); };
struct BigHolder {
    Big b;
    BigHolder(None o) : b(o) {}  // error
    BigHolder(Number o) : b(o) {}
};

void u1(None o) { Big x(o); }  // error
void u2(None o) { (void)static_cast<Big>(o); }  // error
void u3(None o) { (void)(Big)o; }  // error
void u4(None o) { (void)Big(o); }  // error
void u5(Number o) { Big x(o); (void)static_cast<Big>(o); (void)(Big)o; }
void u6(None o) { (void)static_cast<Made>(o); (void)(Made)o; }
void u7(None o) { o.operator int(); }  // error
void u8(Below o) { o.operator long(); }  // error
void u9(Below* o) { o->operator int(); }

// (Valid: a constructor that takes anything, an operator= that names its object is not looked at, one that takes "B&".)
struct Any { Any(...); };
struct Takes { Takes(Any); };
void v1(None o) { Any x(o); Takes y(o); (void)static_cast<Takes>(o); }
struct FromLvalue { FromLvalue& operator=(FromLvalue&); };
struct Virtual { virtual Virtual& operator=(const Virtual&); };
struct Mixed : FromLvalue, virtual Virtual { FromLvalue more[2]; union { int x; float f[3]; }; };
void v2(Mixed& a, Mixed& b) { a = b; }
void v3(FromLvalue& a, const FromLvalue& b) { a = b; }  // error

// (Members made from a list: by an explicit constructor template too.)
struct Text { Text(); Text(const Text&); template <class T, int = 0> explicit Text(const T& t); };
struct Named {
    Text name;
    Big big;
    Named(None v) : name{v}, big{1} {}
    Named(int, None v) : name(v), big{v} {}  // error
};
struct Ref { int& at; const Ref& operator=(int v) const; Ref& operator=(const Ref& o); const Ref& operator=(const Ref& o) const; };
void w1(const Ref& a, Ref& b) { a = b; b = a; a = 1; }

// (Valid: an object about to be made is the object itself, whatever its class's copy takes; "volatile F&" takes one that is not const.)
struct LvalueCopy { LvalueCopy(LvalueCopy&); LvalueCopy(int); };
LvalueCopy made();
void x1() { (void)static_cast<LvalueCopy>(made()); (void)(LvalueCopy)made(); }
struct FromVolatile { FromVolatile& operator=(volatile FromVolatile&); };
struct HasVolatile : FromVolatile { FromVolatile m; };
void x2(HasVolatile& a, HasVolatile& b) { a = b; }
