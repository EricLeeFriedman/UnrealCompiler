// "outer::x" before any "namespace outer": not declared there (clang says the same).
void early() {
    outer::Thing t;  // error
}
void also_early() { int n = later::value; }  // error
namespace outer { struct Thing {}; }
namespace later { constexpr int value = 1; }
struct Holder {
    void use() { Inner::go(); after::go(); }
    struct Inner { static void go() {} };
    struct after { static void go() {} };
};
namespace outer { void more() { Thing t; outer::Thing u; } }
namespace outer { namespace deep {} }
void fine() { outer::Thing t; ::outer::Thing u; }
