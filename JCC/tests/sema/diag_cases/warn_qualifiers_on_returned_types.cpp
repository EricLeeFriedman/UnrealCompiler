// flags: -Wextra
struct C {};
enum Colour { red };
typedef const int ConstInt;
const int a(); // error
struct S {
    static const C b();
    const int* c();
    const int& d();
    int* const e(); // error
    const int* const f(); // error
    volatile Colour g(); // error
    ConstInt h();
    const unsigned long long i(); // error
};
const int* S::c() { return 0; }
inline constexpr const char* const j() { return "a"; } // error
