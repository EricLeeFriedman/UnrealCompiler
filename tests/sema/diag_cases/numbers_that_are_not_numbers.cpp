using size_t = decltype(sizeof 0);
constexpr int operator""_kg(unsigned long long v) { return static_cast<int>(v); }
void valid() {
    int a = 010, b = 0x1F, c = 0b101, d = 1'000'000, e = 09.5, f = 0;
    double g = 1e10, h = 1.5e-3, i = .5, j = 08e1, k = 0x1.8p3, l = 5.f, m = 1.0L;
    unsigned long long n = 1ull, o = 2LLU, p = 3Ui64, q = 4i32, r = 0xffui8;
    int s = 5_kg + 0x2_kg;
    auto t = 1uz;
}
int bad0 = 08; // error
int bad1 = 1abc; // error
double bad2 = 1e; // error
int bad3 = 0b12; // error
int bad4 = 12q4; // error
