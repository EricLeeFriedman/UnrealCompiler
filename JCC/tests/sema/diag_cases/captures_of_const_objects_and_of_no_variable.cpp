// A const object of a class is captured like any variable, and a capture names a variable.
struct S {
    int n;
    int get() const;
};
struct Other {
    int Get();
};
struct W {
    int m;
    void g() {
        const S s{};
        const int k = 3;
        auto a = [] { return s.get(); };  // error
        auto b = [] { return k; };
        auto c = [m] {};  // error
        auto d = [Get] {};  // error
        auto e = [&s] { return s.get(); };
        auto f = [] { return sizeof(s); };
    }
};
