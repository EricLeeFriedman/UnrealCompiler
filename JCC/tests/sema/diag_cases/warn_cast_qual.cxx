// flags: -Werror -Wcast-qual
// A C cast that drops a qualifier, and its neighbours.
struct P { int a; };
typedef const char CC;
void f(const int* p, const char* c, volatile int* v, const int** pp, const P& r, const P* cp, CC* s, int (*const fp)()) {
  (int*)p; // error
  (char*)c; // error
  (int*)v; // error
  (int**)pp; // error
  (P&)r; // error
  (P*)cp; // error
  (const int*)p;
  (void*)p;
  (const void*)c;
  (long long)p;
  (unsigned char*)c; // error
  (P*)(const void*)cp; // error
  (const P&)r;
  (int&)*p; // error
  (const int*)v; // error
  (int* const*)pp; // error
  (P&&)r;
  (void)p;
  (int*)(void*)0;
  (char*)s; // error
  (void*)&fp;
  (void*)"x";
  (char*)"x"; // error
}
