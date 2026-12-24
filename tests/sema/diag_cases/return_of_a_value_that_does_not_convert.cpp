// A returned value that cannot be converted to a number, enumeration or pointer return type is an error.
struct Wrapper { operator int*() const; operator long() const; };
enum E { A, B };
void* fine1() { return 0; }
int* fine2() { return nullptr; }
bool fine3() { return true; }
double fine4() { return 1; }
long fine5() { int x = 3; return x; }
E fine6() { return A; }
const char* fine7() { return "a"; }
int fine8(Wrapper w) { return w; }
int* fine9(Wrapper w) { return w; }
int fine10() { auto lambda = []() -> int* { return nullptr; }; (void)lambda; return 1; }
void fine11() { return; }
template <class T> T* fine12() { return nullptr; }

void* fine13() { return false; }
void* bad1() { return true; }      // error
bool bad2() { return nullptr; }    // error
int* bad3() { return 1; }          // error
int bad4(int* p) { return p; }     // error
int bad5(int c) {
    if (c) { return 1; }
    return &c;                     // error
}
