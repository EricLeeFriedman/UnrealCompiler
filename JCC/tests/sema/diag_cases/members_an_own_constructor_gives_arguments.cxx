// A variable of the file whose class says itself how its members and bases are made: their constructors that take nothing are not read.
struct NoDefault {
    NoDefault(int);
};
template <class T> struct Holder {
    T v;
    Holder() : v() {}
    Holder(int a) : v(a) {}
};
struct Own {
    Holder<NoDefault> m;
    Own() : m(1) {}
};
static Own one;
Own several[3];
struct OwnBase : Holder<NoDefault> {
    OwnBase(int a = 0) : Holder(a) {}
};
OwnBase based;
struct Any {
    Holder<NoDefault> m;
    template <class... A> Any(A...) : m(1) {}
};
Any any;
// Where the compiler writes the constructor, they are.
template <class T> struct Wrong {
    Wrong() { T x = 1; }    // error
    Wrong(int) {}
};
struct Written {
    Wrong<int*> m;
};
Written written;
struct Asked {
    Wrong<char*> m;
    Asked(int a) : m(a) {}
    Asked() = default;
};
Asked asked;
