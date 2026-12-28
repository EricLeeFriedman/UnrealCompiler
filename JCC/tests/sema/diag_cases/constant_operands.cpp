// An array bound, an enumerator, a bit-field width or a static_assert that is wrong outside templates.
int plain = 3;
int not_constexpr() { return 1; }
const int three = 3;

int a[plain];                       // error
int b[not_constexpr()];             // error
int c[1 / 0];                       // error
typedef int vla[plain];             // error
int (*pointer_to_vla)[plain];       // error
constexpr int below = -1;
int d[below];                       // error
struct InClass { int m[plain]; };   // error
struct Bits { int m : plain; };     // error
enum Read { kRead = plain };        // error
enum Zero { kZero = 1 / 0 };        // error
enum class Over { k = 2147483647 + 1 };  // error
static_assert(false);               // error
static_assert(three == 4, "no");    // error
void function() { static_assert(sizeof(int) == 3); }  // error
struct Has { static_assert(sizeof(char) == 2); };     // error

enum Folded { kFolded = 1 << 40 };  // (Microsoft's mode folds it)
int e[three];
int f[sizeof(int) * three][2];
extern int g[];
int h[] = {1, 2};
struct Fine { int m : three; int n[three]; };
static_assert(sizeof(h) == 2 * sizeof(int));
static_assert(0 == 1 - 0 || three == 3);
static_assert(__has_builtin(__builtin_no_such) || three);
void local(int n) {
    int block[n];                   // (a block's own may have a variable length)
    block[0] = 0;
}
template <class T>
struct Template {
    static_assert(sizeof(T) == 0, "asked only of an instance");
    int m[sizeof(T)];
};
void generic() {
    auto l = [](auto x) { static_assert(false); auto m = [] { static_assert(sizeof(int) == 5); }; };
    auto t = []<class T> { static_assert(sizeof(int) == 5); };
    auto v = [](auto... x) { static int a[sizeof...(x) - 1]; enum { k = sizeof...(x) - 9 }; static_assert(false); };
}

// A constant is read only where its own value is one.
extern const int none;
int i[none];                        // error
const int from_plain = plain;
int j[from_plain];                  // error
const int from_call = not_constexpr();
static_assert(from_call == 1);      // error
const int chain = three;
int k[chain];
extern const int later;
const int later = 2;
int l[later];
struct Width { constexpr operator int() const { return 3; } };
constexpr Width width = {};
struct Wide { int m : width; };
