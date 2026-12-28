struct None_ {};
struct ToPointer { operator int*(); };
struct ToDouble { operator double(); };
struct Explicit { explicit operator int(); };
struct Later;
struct B {}; struct A { A(B&&); };
enum class F { f };

void conditions(None_ n, ToPointer p, ToDouble d, Explicit e, F f, Later& l, int* q) {
    for (; n;) {}          // error
    switch (p) {}          // error
    switch (d) {}          // error
    switch (e) {}          // error
    if (f) {}              // error
    if (l) {}              // error
    q[f];                  // error
}
A kept(B& b) { return b; } // error

// Valid.
struct ToInt { operator int(); };
struct ToBool { explicit operator bool() const; };
enum E { e0 };
void valid(ToInt i, ToBool b, ToPointer p, F f, E e, int* q, Later* later) {
    for (; b;) {}
    for (;;) {}
    for (int k = 0; k < 3; ++k) {}
    switch (i) {}
    switch (f) { case F::f: break; }
    switch (e) {}
    switch (e0) {}
    if (p) {}
    if (later) {}
    q[e];
    q[e0];
}
A taken(B b) { return b; }
A moved(B&& b) { return static_cast<B&&>(b); }
