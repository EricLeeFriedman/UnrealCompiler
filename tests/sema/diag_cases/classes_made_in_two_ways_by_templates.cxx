// An object of another class, or an assignment, that two constructors, a constructor and a conversion function, or two operators take
// equally well, templates among them.
struct Plain { int v; };

struct Any { Any(const Any&); template <class T> Any(T); template <class T> Any(T&&); };
void by_reference(const Any&);
void by_value(Any);
void by_rvalue(Any&&);
void of_plain(Plain x) {
    by_reference(x);  // error
    by_value(x);  // error
    by_rvalue(x);  // error
    Any a = x;  // error
    const Any& r = x;  // error
}
struct Derived : Any { Derived(const Derived&); };
void of_derived(Derived x) {
    by_reference(x);
    by_value(x);  // error
}

struct Gives { template <class T> operator T(); };
struct GivesConst { template <class T> operator T() const; };
struct Takes { Takes(const Takes&); template <class T> Takes(T); };
struct Forwards { Forwards(const Forwards&); template <class T> Forwards(T&&); };
void takes(const Takes&);
void takes_value(Takes);
void forwards(const Forwards&);
void of_functions(Gives x, GivesConst y, const GivesConst z) {
    takes(x);  // error
    takes_value(x);  // error
    forwards(x);  // error
    takes(y);  // error
    forwards(y);
    forwards(z);  // error
}

struct Forwarding { Forwarding(const Forwarding&); template <class T> Forwarding(T&&); };
struct From : Forwarding { From(const From&); };
void one(Forwarding);
void well_formed(From x, Plain y) {
    one(x);
    one(y);
}

struct Second;
struct First { First(const First&); First(double); First& operator=(Second); First& operator=(const First&); };
struct Second { Second(const Second&); Second(int); };
struct Third { Third& operator=(const First&); Third& operator=(const Third&); };
void assigns(First& a, Third& c, const First& other) {
    a = 1;  // error
    a = other;
    c = 1.5;
    c = other;
}
