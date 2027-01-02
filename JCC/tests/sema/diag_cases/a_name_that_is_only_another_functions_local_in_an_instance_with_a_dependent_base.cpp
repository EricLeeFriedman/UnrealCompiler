template<class T> struct Base { int from_base; static int s_base; };
template<int N> struct Op : Base<Op<N>> {
    static int make() { return crossover.value + N; }  // error
    void run() { float* crossover = nullptr; (void)crossover; }
    int ok(int n) {
        int local = n;
        auto read = [&] { return local + this->from_base + s_base; };
        for (int chan = 0; chan < N; ++chan) { int inner = chan; local += inner; }
        if (int found = local) local += found;
        return read() + this->from_base + N;
    }
};
int f() { Op<2> o = {}; return o.ok(1) + Op<2>::make(); }
