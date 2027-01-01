// flags: -Werror -Wunused-variable
static int a;  // error
namespace {
int c;  // error
const int d = 1;  // error
}
static const char* f_name = "x";  // error
static int h;
int use() { return h; }
int i;
extern int j;
static int made();
static int k = made();
struct Plain { int x; };
static Plain l;  // error
struct Kept { ~Kept(); };  // plain-data-ok: the case is of a type with a destructor
static Kept n;
static int o __attribute__((unused));
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wunused-variable"
static int silenced;
#pragma clang diagnostic pop
static int items[3];  // error
void g2() {
    int zz = 1;
#pragma unused(zz)
}
void g3() {
    int zz = 1;  // error
}
