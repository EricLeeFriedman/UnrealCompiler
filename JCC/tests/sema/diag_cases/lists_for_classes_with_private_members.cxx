// A class with a private member and no constructor of its own is no aggregate: "{}" makes it by the default constructor it is given,
// "{x}" copies it or is an error.
struct Explicit { explicit Explicit(unsigned count = 0); ~Explicit(); int* items; };
class Holder { Explicit held; public: int get() { return 1; } };
struct Open { Explicit held; int count; };
struct Derived : Holder {};
int f() { return Holder{}.get(); }
Holder h1{};
Holder h2 = {};
Holder h3[2] = {};
Holder* h4 = new Holder{};
Derived d1{};
Open o1{};  // error

class Values { int a; public: int b; };
struct Source { operator Values() const; };
struct FromInt { FromInt(int); };
int pick(Values);
char pick(FromInt);
static_assert(sizeof(pick({1})) == 1);
template <class T> concept Listed = requires { T{1}; };
static_assert(!Listed<Values>);
void take(Values);
void lists(Source source, Values other) {
    Values a{source};
    Values b = {other};
    Values c{};
    Values d{1};  // error
    Values e = {1, 2};  // error
    take({});
    take({source});
    take({1});  // error
}

struct NoDefault { NoDefault(int); };
class Deleted { NoDefault held; };
class Given { NoDefault held = 3; int (*call)(int) = [](int a) { return a; }; };
class Bound { int& to; };
class Constant { const int value; };
struct Virtual { virtual ~Virtual(); NoDefault held; };
Deleted n1{};  // error
Deleted n2 = {};  // error
Deleted* n3 = new Deleted{};  // error
Given n4{};
Bound n5{};  // error
Constant n6{};  // error
Virtual n7{};  // error
