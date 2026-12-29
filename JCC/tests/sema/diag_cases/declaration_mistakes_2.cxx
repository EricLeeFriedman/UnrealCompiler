// More mistakes of form, each beside what may be written instead.
export int outside; // error
struct S {
    operator int();
    explicit operator bool() const;
    constinit int member; // error
    static constinit int shared;
};
S::operator int() { return 0; }
operator char(); // error
struct F { friend S::operator bool() const; };
constinit int ready = 0;
constinit void never(); // error
constexpr consteval int both(); // error
consteval int one() { return 1; }
static_assert(); // error
static_assert(true);
int q;
void choose() {
    _Generic(q, int: 0, default: 1);
    _Generic(q); // error
    _Generic(q, default: 0, default: 1); // error
}
