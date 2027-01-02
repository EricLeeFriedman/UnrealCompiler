template <class T> concept Small = sizeof(T) <= 4;
template <class T, class U> concept Same = __is_same(T, U);
Small auto a = 1;
Small auto b = 1.5; // error
Same<int> auto c = 'x'; // error
Same<int> auto d = 1;
Small auto f() { return 1.5; } // error
Small auto g() { return 1; }
void h() {
    Small auto x = 2.0; // error
    Small auto y = 'y';
    const Small auto z = 1L;
}
template <class T> void t(T v) { Small auto x = v; }
