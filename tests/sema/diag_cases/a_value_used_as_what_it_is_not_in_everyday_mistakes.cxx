struct S { int x; };
struct V { V(float); };
struct W {};
struct A { A(int); };

void uses(S s, int n, int i) {
    int y = s->x;                // error
    int z = n->x;                // error
    int a = n();                 // error
    int b = n[0];                // error
    int c = i[n];                // error
}
void assigns(V v, W w, W& r, int* p) {
    v = w;                       // error
    w = 5;                       // error
    r = p;                       // error
}
A returns(int* p) { return p; }  // error
void conditions(S s, int* p, double d) {
    if (s) {}                    // error
    while (s) {}                 // error
    do {} while (s);             // error
    int k = s ? 1 : 2;           // error
    switch (p) {}                // error
    switch (d) {}                // error
}

// Valid.
struct Ptr { S* operator->(); S& operator[](int); int operator()(); operator bool() const; };
struct Explicit { explicit operator bool() const; };
struct Number { operator int() const; };
struct Base { int m; };
struct Derived : Base {};
struct Assign { Assign& operator=(int); };
struct From { operator V() const; };
struct Templated { template <class T> Templated& operator=(T); };
struct Uses : Assign { using Assign::operator=; };
enum E { e0 };
typedef void (*Fn)();
void valid(Ptr ptr, Explicit ex, Number num, Base base, Derived d, S* sp, int* arr, int n, V v, W w, From from, Assign as, Templated tp, Uses us, E e, Fn fn) {
    int a = ptr->x;
    int b = ptr[0].x;
    int c = ptr();
    if (ptr) {}
    if (ex) {}
    while (ex) {}
    int k = ex ? 1 : 2;
    switch (num) {}
    switch (e) {}
    if (num) {}
    base = d;
    v = 1.0f;
    v = from;
    v = v;
    w = w;
    w = {};
    as = 5;
    tp = 5;
    us = 5;
    int x = sp->x + arr[n] + n[arr];
    fn();
    if (sp && arr) {}
    if (int q = n) {}
    if constexpr (sizeof(int) == 4) {}
}
A made(int n) { return n; }
struct Moved { Moved(Moved&&); };
struct Taker { Taker(Moved&&); };
Taker taken(Moved m) { return m; }
A same(A a) { return a; }
V both(float f) { return f; }
Base slice(Derived d) { return d; }
template <class T> void deep(T t) { int y = t->x; t = 5; if (t) {} switch (t) {} }
struct FromPointer { FromPointer(int*); };
FromPointer null_returned() { return false; }
FromPointer null_named() { constexpr int zero = 0; return zero; }
struct WithProperties {
    int get();
    A get_a();
    int at(int);
    void put(int*);
    __declspec(property(get = at)) int each[];
    __declspec(property(get = get, put = put)) int number;
    __declspec(property(get = get_a, put = put)) V object;
    int last;
};
void puts_what_it_takes(WithProperties w, FromPointer f, int* p) {
    w.number = p;
    w.object = p;
    (w.number) = p;
    f = 0L;
    f = false;
    f = 1 - 1;
}
