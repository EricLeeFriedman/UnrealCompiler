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
struct Holder { int m; };
int members(Holder h, Holder* p) { return sizeof(h.m = 3) // error
    + sizeof(p->m++); } // error
template <class T> int in_template(int a) { return sizeof(a++); } // error
int use_template = in_template<int>(1);
template <class T> int has_step(T t) { return sizeof(t++) + sizeof(++t); }
int use_has_step = has_step(1);
