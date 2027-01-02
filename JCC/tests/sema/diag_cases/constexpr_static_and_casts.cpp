typedef int Pair[2];
Pair made = Pair(1); // error
constexpr int f() {
    static int i = 0; // error
    return i;
}
inline int g() {
    static int i = 0;
    return i;
}
thread_local __thread int both; // error
