// flags: -Wunused-lambda-capture
struct Plain { int x, y; Plain(); Plain(int, int); };
struct Ended { int x; ~Ended(); };
struct Copied { int x; Copied(); Copied(const Copied&); };
struct Holds { Ended e; };
void values() {
    Plain p; Ended d; Copied c; Holds h; Plain ps[2]; int arr[3] = {};
    auto first = [] {};
    auto second = [&] {};
    [p] {}(); // error
    [ps] {}(); // error
    [arr] {}(); // error
    [first] {}(); // error
    [second] {}(); // error
    [d] {}();
    [c] {}();
    [h] {}();
}
struct Other { static Other& Get(); void f(); };
namespace Names { void Get(); }
struct Base { void b(); };
struct Module : Base {
    int member;
    static void Log();
    void Get();
    void run();
    void all();
};
void Module::all() {
    [this] { Other::Get().f(); }(); // error
    [this] { Names::Get(); }(); // error
    [this] { auto f = &Module::Log; f(); }(); // error
    [this] { auto f = &Module::run; (void)f; }(); // error
    [this] { Base::b(); }();
    [this] { Module::Get(); }();
    [this] { Get(); }();
}
