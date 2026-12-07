// The main file of the precompiled-header test (pch_test.cmake): it completes a class the
// prefix declares, and uses what the prefix defines.
struct Forward {
    char c;
    long long a;
};
int use(const Exported& e, Box<int> b, Forward f) { return e.get() + b.take() + twice(static_cast<int>(f.a)); }
