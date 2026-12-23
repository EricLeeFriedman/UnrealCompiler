struct Never;
struct Later;
void v_valid(void* p);

struct Derived : Never {};       // error
struct Self : Self {};           // error
struct Own { Own member; };      // error
struct Fine { static Fine one; Fine* next; };

void v;                          // error
extern void w;                   // error

void arithmetic(Never* p, Never* q) {
    p++;                         // error
    --p;                         // error
    p += 1;                      // error
    p = 1 + p;                   // error
    long d = p - q;              // error
    Never* at = &p[0];           // error
}

void casts() {
    (Never)0;                    // error
    static_cast<Never>(1);       // error
}

// Valid: pointers and references, a declaration alone, and a class completed before it is used.
extern Never elsewhere;
Never* pointer;
void take(Never& r, Never* p) { Never* a = &r; a = p; unsigned long long s = sizeof(p); if (a == p) delete a; }
struct Later { int x; };
void later(Later* p) { p++; p[0].x = 1; Later l = static_cast<Later>(*p); }
typedef void nothing;
nothing returns();
template <class T> struct Held : T { T value; };
template <class T> void generic(T* p, Never* n) { p++; p[0]; }
