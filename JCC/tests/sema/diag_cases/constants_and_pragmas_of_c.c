#pragma comment(libary, "a") // error
#pragma comment(lib, "a")
int a;
_Static_assert(a, ""); // error
_Static_assert(sizeof(a) == 4, "");
#if __has_warning(-Wfoo) // error
#endif
#if __has_warning("-Wfoo")
#endif
void f(void) {
    (void)L'ab'; // error
    (void)'ab';
}
