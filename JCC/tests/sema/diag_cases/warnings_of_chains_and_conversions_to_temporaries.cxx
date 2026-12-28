// flags: -Wdangling
struct V { int x; int a[3]; int m[2][2]; const char* p; V(); ~V(); V& me() [[clang::lifetimebound]]; const char* get() const [[clang::lifetimebound]]; operator const char*() const [[clang::lifetimebound]];
    const char& operator[](int) const [[clang::lifetimebound]]; V* self() [[clang::lifetimebound]]; const char* operator()(int) const [[clang::lifetimebound]]; };
V mk(); V& lr(); struct H { V v; V arr[2]; }; H hd();
void dangling(int i) {
    const char* a = mk().me().get(); // error
    const char* b = mk().self()->get(); // error
    const char* c = hd().arr[1].get(); // error
    const char* d = mk(); // error
    const char* e = (const char*)mk(); // error
    const char* f = static_cast<V&&>(mk()).get(); // error
    int* g = mk().m[1]; // error
    const char* h = &*mk().get(); // error
    const char& j = *mk().get(); // error
    const char* const& k = mk().get(); // error
    const auto& l = mk()[0]; // error
    decltype(auto) m = mk()[0]; // error
    const char* n = mk()(3); // error
    const char* o[] = {mk().get()}; // error
    o[0] = mk().get(); // error
}
void kept(int i, V s) {
    const int& a = mk().a[1]; const int& b = mk().x; int&& c = mk().a[0]; const V& d = static_cast<const V&>(mk()); const int (&g)[3] = mk().a;
    const char* k = lr().get(); const char* t = mk().p; const char* u = lr().self()->get(); auto v = mk().x; auto x = mk(); auto&& y = mk(); decltype(auto) z = mk();
    const V& ll = hd().v; const V& mm = hd().arr[1]; const char* oo = hd().arr[1].p; const char* gg = i ? s.get() : lr().get();
}
