// Mistakes found by GCC's parser tests, each beside what may be written instead.
namespace Names { enum Known : int; }
enum Names::Known : int { a };
enum Names::Unknown { b }; // error
struct Base {};
struct Twice : Base, Base {}; // error
struct Other {};
struct Both : Base, Other {};
template <class T> struct Holds {
    friend struct Holds;
};
struct Members {
    static int : 4; // error
    int : 3;
    virtual ~Members() {}
    void operator()();
};
struct Derived : Members { using Members::~Members; using Members::operator(); }; // error
int q;
typedef int ::Global; // error
typedef int (Members::*Pointer);
typedef int operator!(); // error
void handlers() {
    try {} catch (struct Inside {}) {} // error
    try {} catch (struct Base& b) {}
}
void loops() {
    for (; struct Fresh {}; ) {} // error
    for (; int unset;) {} // error
    for (; int set = 0;) {}
    int* wrong = new() int; // error
    int* right = new int();
}
