using V = auto () -> int;
using W = auto (*)(int) -> int (*)();
using T = decltype(auto) () -> int; // error
using U = int () -> decltype(auto); // error
int operator""_z(unsigned long long);
int operator "" _y(unsigned long long);
int operator "*"_s(unsigned long long); // error
