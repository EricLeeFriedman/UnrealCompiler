// A using-declaration of an operator written in a function's body brings that namespace's
// operator functions into the lookup of the operators after it; "using ::S;" names the class.
template <typename, typename = int> struct basic_ostream {};

namespace N {
template <typename Char, typename CharTraits, typename T>
void operator<<(basic_ostream<Char, CharTraits>, T);
}

basic_ostream<char> os;

template <typename T>
void print(T value) {
    using N::operator<<;
    os << value;
}

struct S {};

template <typename T>
void shadowed(T) {
    int S = 0;
    using ::S;
    struct S object = {};
    (void)object;
    (void)S;
}

void use() {
    print(1);
    shadowed(1);
}
