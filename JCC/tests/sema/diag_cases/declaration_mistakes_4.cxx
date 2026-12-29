// Small mistakes of declaration, each beside what may be written instead.
int q;
int values[3];
struct Holder {
    static int (&later)[3];
    static inline int (&now)[3]; // error
    static auto deduced; // error
    static inline auto given = 1;
    typedef int Narrow : 3; // error
    unsigned packed : 3;
    operator int() -> int; // error
    operator auto() { return 1.0; }
};
int (&Holder::later)[3] = values;
namespace N { enum class E : int; enum class F : int; }
enum class N::E : int; // error
enum class N::F : int { a };
void loop() {
    for (int one, two : values) {} // error
    for (int each : values) {}
}
