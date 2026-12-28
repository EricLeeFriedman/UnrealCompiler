// flags: -Wformat -Wempty-body
// (Another warning of the same walk is on: that turns on neither of these.)
extern "C" void* memset(void*, int, unsigned long long);
int& returned() { int x = 0; return x; }
void cleared(char* p) { memset(p, 0, sizeof(p)); }
