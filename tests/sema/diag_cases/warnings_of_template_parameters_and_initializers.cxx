// flags: -Wdivision-by-zero -Wshift-count-overflow
// Divisors and shift counts that a template's argument makes wrong, in the instances, and those of initializers outside functions.
template <int N> int over(int x) { return x / N; }       // error
template <int N> int rest(int x) { return x % N; }       // error
template <int N> int assigned(int x) { x /= N; return x; }  // error
template <int N> int shifted(int x) { return x << N; }   // error
template <int N> int kept(int x) { return x / N + (x >> N); }
template <int N> int guarded(int x) { if (N) return x / N; return 0; }
template <int N> int left_out(int x) { if constexpr (N != 0) return x / N; else return x; }
template <int N> int in_lambda(int x) { auto l = [&](int y) { return y / N; }; return l(x); }  // error
template <int N> int negative(int x) { return x << N; }
int plain(int x) { if constexpr (sizeof(int) == 2) { return x / 0; } else return x >> 33; }  // error
int other(int x) { if constexpr (sizeof(int) == 2) return x >> 33; return x; }
int by_default(int x = 1 / 0);  // error
int global = 1 / 0;             // error
int shifted_global = 1 << 40;   // error
int table[2] = {1 / 0, 2};      // error
int not_taken = 0 ? 1 / 0 : 1;
int big_enough = sizeof(1 / 0);
struct Holder { int member = 1 % 0; };  // error
int use() {
    return over<0>(1) + over<2>(1) + rest<0>(1) + assigned<0>(1) + shifted<40>(1) + kept<3>(1) + guarded<0>(1) + left_out<0>(1) + in_lambda<0>(1) + negative<-1>(1) +
           plain(1) + other(1) + by_default() + Holder{}.member;
}
