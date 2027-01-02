// flags: -Wdeprecated-declarations -Wabsolute-value -Wunused-value -Wunused-result
// A bit-field's width is before its member is declared, a conversion function with a deduced result defined outside its
// class is named, and warnings that libc++'s tests want.
namespace std { using size = unsigned long long; }
extern "C" double fabs(double);
extern "C" int abs(int);
namespace std { using ::abs; using ::fabs; }

void width() {
    int x;
    x = 0;
    struct S { int x : sizeof x; };
}

struct A { operator auto(); };
A::operator auto() { return 42; }
int converted(A a) { return a; }

void absolute(unsigned char c, int i) {
    (void)std::abs(c);  // error
    (void)std::abs(i);
}

void thrown(double d) {
    fabs(d);  // error
    std::fabs(d);  // error
    (void)std::fabs(d);
    double kept = std::fabs(d);
    (void)kept;
}

struct To {};
struct From { [[nodiscard]] operator To() const; };
struct Plain { operator To() const; };
void cast(From f, Plain p) {
    static_cast<To>(f);  // error
    (To)f;  // error
    (void)static_cast<To>(f);
    To t = static_cast<To>(p);
    (void)t;
}

template<class T> struct Box {};
extern template struct __attribute__((deprecated)) Box<char>;
void old_box() {
    Box<char> b;  // error
    Box<int> fine;
    (void)b;
    (void)fine;
}

enum __attribute__((deprecated)) Old { old_one, old_two };
void used() {
    int x = old_one;  // error
    (void)x;
}
