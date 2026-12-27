// flags: -Wdangling -Wreturn-stack-address
struct V { char buf[8]; const char* mp; V(); ~V(); V* self() [[clang::lifetimebound]]; const char* get() const [[clang::lifetimebound]];
    const char& operator[](int) const [[clang::lifetimebound]]; const char* operator*() const [[clang::lifetimebound]]; };
struct T { int a[3]; const int ca[2]; };
V mk(); V& lr(); T tr(); V* ptr();
void dangling() {
    const char* a = mk().self()->buf; // error
    const char& b = mk().self()->buf[1]; // error
    const char* c = &mk()[1]; // error
    const char* d = &mk().get()[1]; // error
    const char* e = (const char*)(long long)mk().get(); // error
    int* f = const_cast<int*>(((const T&)tr()).ca); // error
    const char** g = new const char*(*mk()); // error
    const char** h = new const char*{mk().get()}; // error
    auto i = [p = mk().get()] { return p; }; // error
}
const char* returned() { return mk().get(); } // error
const char* converted() { return *mk(); } // error
int* member() { return tr().a; } // error
const V& object() { return mk(); } // error
void kept(V v) {
    const char* a = lr().self()->buf; const char& b = lr().self()->buf[1]; const char* c = &lr()[1]; const char* d = &v.get()[1]; const char* e = ptr()->buf;
    const char** g = new const char*(lr().get()); const char* const* h = new const char*(); V* j = new V(mk()); const char& k = mk().buf[1];
    auto i = [p = lr().get(), &q = lr()] { return p; };
}
const char* kept_returned(V* v) { return v->get(); }
const char* kept_reference() { return lr().get(); }
const V& kept_object() { return lr(); }
V kept_value() { return mk(); }
// (A pointer read through a reference is a copy.)
struct A { int* const& operator[](int) const [[clang::lifetimebound]]; int*& at() [[clang::lifetimebound]]; int* const& operator*() const [[clang::lifetimebound]]; ~A(); };
A arr();
int* copied() { return arr()[0]; }
void copies() { int* a = arr()[0]; int* b = arr().at(); int* c = *arr(); a = arr().at(); }
// (A closure that is called or passed on there lasts no longer than the temporary.)
template<class F> int run(F f) { return f(); } void use(int);
void closures() {
    int a = [p = mk().get()] { return *p; }(); run([p = mk().get()] { return *p; }); use([p = mk().get()] { return *p; }());
    auto b = run([p = mk().get()] { return *p; });
    auto c = ([p = mk().get()] { return *p; }); // error
    auto d = [l = [p = mk().get()] { return *p; }] { return l(); }; // error
    auto e = new auto([p = mk().get()] { return *p; }); // error
}
int ran() { return [p = mk().get()] { return *p; }(); }
auto handed_on() { return [p = mk().get()] { return *p; }; } // error
const int& number() { return 3; } // error
auto deduced() { return mk().get(); } // error
struct DS : V {};
const V& base_of_temporary() { return DS(); } // error
const char** made_auto() { return new auto(mk().get()); } // error
// (Another class made from a closure may only call it.)
struct Fn { template<class F> Fn(F f) {} };
Fn g1 = [p = mk().get()] { return *p; };
auto g2 = [p = mk().get()] { return *p; }; // error
struct Me { Fn f = [p = mk().get()] { return *p; }; Me() {} };
Fn erased() { return [p = mk().get()] { return *p; }; }
void erased_new() { auto f = new Fn([p = mk().get()] { return *p; }); Fn* g = new Fn{[p = mk().get()] { return *p; }}; }
