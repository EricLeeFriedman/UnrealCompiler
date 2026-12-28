// Operators on classes with several conversion functions, and an operator function for an operand that cannot be changed.
namespace std {
struct strong_ordering {
    int value;
    static const strong_ordering less, equal, greater;
};
}  // namespace std

enum class Scoped {};
struct GivesScoped { operator Scoped(); };
struct GivesTwo { operator Scoped() const; operator int*&&() const&; };
void scoped(GivesTwo y, GivesScoped x) {
    (void)(y > x);
    (void)(x > y);
    (void)(x == y);
}

// A comparison as "const void*", which neither class gives as it is.
struct Any { operator void*&() const&; operator const char* const&() const; };
struct Ints { operator char&&() &&; operator const int*() const; operator unsigned(); };
void composite(Ints x, Any y) {
    (void)(y == x);
    (void)(x != y);
    (void)(y < x);
}

struct Rvalue { int operator=(Rvalue) &&; };
void assigned(Rvalue& r, const Rvalue& c) {
    (void)(static_cast<Rvalue&&>(r) = c);
    r = c;  // error
}

struct Number { operator int() const; };
struct Text {};
int operator+=(double, Text);
void changed(Text t, Number n) {
    1.0 += t;
    1.0 += 2;  // error
    1.0 += n;  // error
}
