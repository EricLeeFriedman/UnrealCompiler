// An object converted by a function of one of its bases: one that no derived class hides, and that takes the object as it is, const or not. An error where none does or two do as well; not where cl.exe and clang-cl take a base that is there twice from the class itself.
struct Big { int v; };
enum E { e0 };
struct None {};
struct Unconst { operator int(); operator Big(); operator E(); operator char(); };
struct Const { operator int() const; operator Big() const; operator E() const; };
struct Hides : Const { operator int(); operator E(); };
struct Virtual : virtual Const {};
struct Through : virtual Const, virtual Hides {};
struct Both : Unconst, Const {};
struct Chars { operator char() const; };
struct Longs { operator long long() const; };
struct Two : virtual Chars, virtual Longs {};
struct Direct : Const, Virtual {};
struct Reference { operator int&(); operator const int&() const; };

int valid(const Both b, Virtual v, const Virtual cv, Hides h, Through t, Direct d, Reference r) {
    int n = b;
    n = v;
    Big g = b;
    E e = b;
    int& i = r;
    const int& c = b;
    const long long& l = Chars{};
    E in_list{cv};
    switch (r) { case 1: return 1; }
    int through = t;
    int d_int = d;
    return n + g.v + (int)e + i + c + (int)l + (int)in_list + (int)cv + static_cast<int>(h) + (r ? 1 : 2) + through + d_int;
}

void none(None n) { E e = n; } // error
E returned(const Unconst u) { return u; } // error
void in_a_list(None n) { E e{n}; } // error
void hidden(const Hides h) { E e = h; } // error
void hidden_on_one_way(const Through t) { int i = t; } // error
void hidden_in_a_switch(const Hides h) { switch (h) { case 1: return; } } // error
void a_class(const Unconst u) { Big b = u; } // error
void to_a_reference(const Unconst u) { const int& i = u; } // error
void to_a_reference_of_none(None n) { const long long& i = n; } // error
int cast(const Unconst u) { return (int)u; } // error
int static_cast_of_none(const None n) { return static_cast<int>(n); } // error
int as_a_function(const Unconst u) { return int(u); } // error
int promoted(Two t) { return t; }
void two_in_a_reference(Virtual v) { const long long& l = v; } // error
void two_integers(Hides h) { switch (h) { case 1: return; } } // error
int two_for_bool(const Both b) { return b ? 1 : 2; } // error
int two_in_an_operator(const Two t) { return t + 1; } // error
int two_in_a_condition(Two t) { return t ? 1 : 2; } // error
int two_negated(Two t) { return !t; } // error
short two_cast(Two t) { return (short)t; } // error
void two_in_a_switch(Two t) { switch (t) { case 1: return; } } // error

struct OwnObject { constexpr operator bool(this auto&&) { return true; } };
static_assert(static_cast<bool>(OwnObject{}) && (bool)OwnObject{});
