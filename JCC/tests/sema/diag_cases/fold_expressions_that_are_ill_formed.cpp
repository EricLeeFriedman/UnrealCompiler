template<int... N> void bad2() { (2 * N + ... + 1); } // error
template<int... N> int bad8() { return (N + ... * 3); } // error
template<int... N> void bad3() { (... + N * 2); } // error
template<int... N> int good() { return (... + N) + (N + ... + (2 * 3)) + ((N * 2) + ...); }
template<typename... T> bool also(T... t) { return ((t == 0) || ...); }
