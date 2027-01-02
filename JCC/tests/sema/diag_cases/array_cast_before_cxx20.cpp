// predefines: #define _MSVC_LANG 201703L
typedef int Pair[2];
const Pair& made = Pair(1); // error
int first = Pair{1, 2}[0];
