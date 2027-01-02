// flags: -Wall -Wextra
template<class T> struct H { static constexpr bool value = true; };
struct R { R(bool); explicit operator bool() const; };
void f() {
  switch (0) case 0: default: if (const R r = R((H<int (*)(char, float)>::value))) {}
}
void g() { if (const R r = R((H<int (*)(char, float)>::value))) {} }
void h() { bool b = (H<int (*)(char, float)>::value); (void)b; }
void i() { bool b = H<void (*)(int)>::value; (void)b; }
