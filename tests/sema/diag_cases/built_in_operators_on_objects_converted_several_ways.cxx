// The built-in operators that take an object of a class through its conversion functions are candidates like any other: an error where
// two of them fit equally well ([over.built], [over.best.ics]).
enum class Scoped { one };
enum Plain { first };

struct Both { operator int() const; operator char*() const; };
struct Pointer { operator char*() const; };
struct Wide { operator long long() const; };
struct Number { operator int() const; };
struct Numbers { operator int() const; operator long() const; };
struct Text { operator const wchar_t*() const; operator wchar_t*(); };
struct Places { operator int&(); operator long&(); };
struct PlaceBoth { operator int&(); operator char*&(); };
struct Place { operator int&(); operator const int&() const; };
struct Cursor { operator char*&(); operator const char*() const; };
struct ToScoped { operator Scoped() const; operator int() const; };

void tied(Both a, Pointer p, Wide w, Numbers n, Number i, char* q, bool c) {
    auto x1 = a - a;  // error
    auto x2 = a == a;  // error
    auto x3 = a < a;  // error
    auto x4 = q - a;  // error
    auto x5 = p - a;  // error
    auto x6 = a + 1LL;  // error
    auto x7 = 1LL + a;  // error
    auto x8 = a + w;  // error
    auto x9 = +a;  // error
    auto x10 = a[a];  // error
    auto x11 = c ? n : i;  // error
    auto x12 = q[n];  // error
    const long long& x13 = n;  // error
}

void changed(Places a, PlaceBoth b) {
    a++;  // error
    --a;  // error
    a += 3;  // error
    a <<= 3;  // error
    b++;  // error
    b += 3LL;  // error
}

void cast(Number n, Numbers m) {
    Plain a = Plain(n);  // error
    Scoped b = static_cast<Scoped>(m);  // error
}

void one_is_better(Both a, Pointer p, Number i, char* q, bool c) {
    auto x1 = a + 1;
    auto x2 = a - p;
    auto x3 = a - q;
    auto x4 = a == q;
    auto x5 = q + a;
    auto x6 = a == nullptr;
    auto x7 = a == 0;
    auto x8 = a * a;
    auto x9 = -a;
    auto x10 = *a;
    auto x11 = a[1];
    auto x12 = q[a];
    auto x13 = q[i];
    auto x14 = c ? p : q;
    auto x15 = c ? a : 1;
    const int& x16 = a;
}

void of_const_and_not(Text t, const Text u, Place a, const Place b, Cursor k, const Cursor l) {
    auto x1 = t == L"a";
    auto x2 = t - u;
    auto x3 = t[0];
    auto x4 = u[0];
    auto x5 = t == nullptr;
    a += b;
    ++a;
    a |= 2;
    a += 2.5;
    k += 2LL;
    k++;
    auto x6 = k - l;
}

void enumerations(ToScoped a) {
    auto x1 = a == Scoped::one;
    auto x2 = a + 1;
    Scoped x3 = static_cast<Scoped>(a);
    Plain x4 = static_cast<Plain>(int(a));
}

struct Object { int member; void function(); };
const int zero = 0;
const int one = 1;

void null_members() {
    int Object::*data = &Object::member;
    void (Object::*function)() = &Object::function;
    data = zero;
    data = false;
    function = zero;
    data = one;  // error
}

void one_operand_an_object(Numbers n, Number i, Both b, ToScoped s, bool c) {
    auto x1 = c ? n : 1;
    auto x2 = c ? 1LL : n;  // error
    auto x3 = c ? i : first;
    auto x4 = c ? b : first;
    auto x5 = c ? s : 2;
    auto x6 = c ? 2.5 : i;
}

namespace statements {
struct Index { operator int() const; operator long() const; };
struct Place { operator int*() const; operator long*() const; };
struct Null { operator decltype(nullptr)() const; operator int*() const; };
struct Volatile { operator int() volatile; operator int*() const volatile; };
int numbers[9];
void all(Index i, Place p, int* q, Null n, void* v, Volatile& w, bool c) {
    numbers[i];         // error
    (void)numbers[i];   // error
    q[i];               // error
    p[1];               // error
    (void)numbers[2];
    if (n) return;
    v = c ? n : v;
    v = c ? v : n;
    c = !n || n == v || n == nullptr || w == q || w != nullptr;
    c = n == 0;         // error
}
}
