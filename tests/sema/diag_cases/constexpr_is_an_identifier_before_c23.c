// Before C23 "constexpr" is an ordinary name in C.
int constexpr = 1;
int use(void) { int consteval = 2; return constexpr + consteval; }
