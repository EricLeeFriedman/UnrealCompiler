bool r1 = requires () {}; // error
bool r3 = requires (int a, ...) { requires true; }; // error
bool r12 = requires (int x = 10) { requires true; }; // error
template<typename... T> bool r4 = requires (T... ts) { requires true; };
