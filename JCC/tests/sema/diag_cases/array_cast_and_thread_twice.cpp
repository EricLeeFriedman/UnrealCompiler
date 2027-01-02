// C++20 makes an array from values in parentheses.
typedef int Pair[2];
const Pair& made = Pair(1);
thread_local __thread int both; // error
