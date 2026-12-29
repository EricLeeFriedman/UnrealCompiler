// Storage on a loop's variable, a member or enumerator captured and other small mistakes.
int next();
int values[2];
void loops() {
    for (; static int x = next();) {} // error
    for (static int x : values) {} // error
    if (thread_local int x = 1) {} // error
    for (static int i = 0; i < 1;) {}
    for (int x : values) {}
}
enum { named };
void enumerator() { [named] {}(); } // error
struct Holder {
    int member;
    void run() {
        [member] {}(); // error
        int local = 0;
        [local, this] {}();
    }
    ~Holder();
};
Holder::~Holder(); // error
union Either { int& r; };  // (as MSVC and clang-cl have it)
template <class A> struct Both : A, A {}; // error
template <class A, class B> struct Two : A, B {};
template <class... A> struct Many : A... {};
template <class T> struct Deferred { static auto none; }; // error
template <class T> struct Later { void f(); template <class U> void g(); };
template <class T> void Later<T>::f(); // error
template <> void Later<int>::f();
template <> template <class U> void Later<char>::g();
