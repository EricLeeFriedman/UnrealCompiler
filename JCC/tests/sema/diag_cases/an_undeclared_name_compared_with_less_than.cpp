struct Op {
    void run() { float* floats = nullptr; (void)floats; }
    void walk(float* end) {
        while (floats < end) ++end;  // error
    }
    bool ok(float* a, float* b) { return a < b; }
};
template<class T> T make() { return T(); }
int f() { int n = make<int>(); return n < 2; }
