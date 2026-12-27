// flags: -Winline-namespace-reopened-noninline -Wextern-initializer -Wmain -Wunevaluated-expression
inline namespace V {}
namespace V {} // error
inline namespace V {}
namespace Other {}
namespace Other {}
extern "C" { extern int in_c_linkage = 1; }
extern int initialized = 1; // error
extern int declared;
extern const int constant = 1;
extern "C" int linked = 1;
int main_is_not_this;
namespace N { int main; }
namespace Named { extern int main; }
int main_again;
struct Iterator { Iterator& operator++(); int x; };
int sizes(int a, Iterator it) {
    int n = sizeof(a++); // error
    n += sizeof(a = 2); // error
    n += sizeof(a + 1);
    n += sizeof(++it);
    return n;
}
int main() {
    return true; // error
}
