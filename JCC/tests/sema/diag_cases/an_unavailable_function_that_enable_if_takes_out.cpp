// An "unavailable" overload that its "enable_if" takes out of the choice is not used.
constexpr int one(const char* f) { return *f ? 1 : 0; }
void sub(const char* f);
void sub(const char* f) __attribute__((enable_if(one(f) != 0, "bad"), unavailable("no arguments")));
void g(const char* p) { sub(""); sub(p); }
