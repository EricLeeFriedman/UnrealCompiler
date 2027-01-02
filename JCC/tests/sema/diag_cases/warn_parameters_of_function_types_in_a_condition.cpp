// flags: -Wall -Wextra
template<class T> struct H { static constexpr bool value = true; };
struct R { explicit operator bool() const; };
R make(bool);
void f() {
  switch (0) case 0: default: if (const R r = make((H<int (*)(char, float)>::value))) {}
}
void g() { if (const R r = make((H<int (*)(char, float)>::value))) {} }
void h() { bool b = (H<int (*)(char, float)>::value); (void)b; }
void i() { bool b = H<void (*)(int)>::value; (void)b; }
