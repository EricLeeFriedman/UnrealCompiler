// flags: -Wmissing-field-initializers
struct Time { int v; };
struct Wrapped { Wrapped(); Wrapped(int*); };
struct Important { Time t; int label; };
struct Asset { Wrapped w; int data; };
struct Pair { int a, b; };
struct Outer { Pair p; int z; };
void take(const Important&);
void f(Time g, int* r) {
    take(Important{ g }); // error
    Important a = Important{ g }; // error
    Asset b = { r }; // error
    Outer whole = { Pair{1, 2} }; // error
    Outer elided = { 1, 2, 3 };
    Outer braced = { {1, 2}, 3 };
}
