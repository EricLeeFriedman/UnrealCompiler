namespace std { struct strong_ordering { static const strong_ordering less, equal, greater, equivalent; int v; }; }
bool f(int a, unsigned b) {
    auto c = a <=> b; // error
    auto d = b <=> 1;
    auto e = b <=> b;
    auto g = a <=> a;
    long long h = 0;
    auto i = h <=> b;
    return true;
}
