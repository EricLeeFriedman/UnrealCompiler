// What a template's declarations and an explicit instantiation are held to, whatever is instantiated.
struct Declared;
struct Plain {};
template <int> struct ByValue {};

template <class T> struct Holder {
    Declared value; // error
    Declared* pointer;
    Declared& reference;
    static Declared shared;
};

template <template <int> class = ByValue> struct Fine {};
template <template <int> class Named = ByValue> struct FineToo {};
template <template <int> class = Plain> struct NotOne {}; // error
template <template <int> class Named = Plain> struct NotOneEither {}; // error
template <class T> struct Itself {
    template <template <class> class C = Itself> struct Inner {};
};

void only_a_function(int);
template void only_a_function(int); // error
template <class T> void generic(T) {}
template void generic(int);
void generic(char);
template void generic<char>(char);
template <class T> struct Members {
    void member(int) {}
};
template void Members<int>::member(int);

template <int> struct Numbered {
    static int count;
    void run();
};
template <int I> int Numbered<0>::count = 0; // error
template <int I> void Numbered<1>::run() {} // error
template <> void Numbered<2>::run() {}
template <int I> void Numbered<I>::run() {}
template <class T> struct Generic {
    template <class U> void take(U);
};
template <> template <class U> void Generic<int>::take(U) {}

const char16_t no_room[0] = u"ab"; // error
char none_either[0] = "ab"; // error
char fits[3] = "ab";
template <int N> struct Sized { char text[N] = "ab"; };

// A destructor is instantiated by its class's name after the "~", where no template goes by it.
template <class T> struct Ended { virtual ~Ended() {} };
template Ended<int>::~Ended();
namespace storage_inside {
template <decltype([] { static int x = 0; return x; }()) V> struct Kept {};
Kept<1> kept;
}
