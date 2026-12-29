// References left unbound, a class declared ahead by a qualified name, and a value parameter named as a base.
int array[3];
int (&of_array)[3] = array;
extern int (&elsewhere)[3];
extern "C" int (&elsewhere_too)[3];
extern "C++" int& number_elsewhere;
extern "C" { int& number_here; } // error
int (&unbound)[3]; // error
void (&no_function)(); // error
struct Holder {
    int (&member)[3];
    static decltype(auto) empty; // error
    struct Inner;
};
struct Holder::Inner; // error
struct Holder::Inner { int x; };
struct Holder::Inner again;
template <int v> struct Wraps {};
template <int v> struct Derives : Wraps<v> {};
template <int v> struct Wrong : v {}; // error
