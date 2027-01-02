// A constant of the function around a lambda may be read in it, but not used as an object unless it is captured.
struct P {
    int a;
    int f() const { return a; }
};
void g() {
    constexpr P p{1};
    constexpr int x = 1;
    constexpr int arr[] = {1, 2};
    auto a = [] { return p.a + x + arr[1] + sizeof(arr); };
    auto b = [] { return p.f(); }; // error
    auto c = [] { return &x; }; // error
    auto d = [] { return *arr; }; // error
    auto e = [] { for (int i : arr) return i; return 0; }; // error
    auto f = [&] { return &x; };
    auto h = [&arr] { return *arr; };
    auto i = [=] { return p.f(); };
}
