// flags: -Werror -Wdangling
// A temporary given to a parameter of an operator that says the result lives no longer than it.
struct K { int v; }; int mki(); K mk();
struct O { const int& operator<<(const int& a [[clang::lifetimebound]]) const; const int& operator()(const int& a [[clang::lifetimebound]]) const; const int& operator+=(const int& a [[clang::lifetimebound]]); O(); };
const int& operator*(const K& k [[clang::lifetimebound]], const int& a [[clang::lifetimebound]]);
extern int g;
void f(O& o, K k) {
    const int& a = o << mki();  // error
    const int& b = o(mki());  // error
    const int& c = (o += mki());  // error
    const int& d = mk() * g;  // error
    const int& e = k * mki();  // error
    const int& h = k * g;
    const int& i = o << g;
}
