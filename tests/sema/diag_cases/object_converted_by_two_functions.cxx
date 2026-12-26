// An object of a class converted to a number or a pointer by two conversion functions that are equally good.
typedef decltype(sizeof(0)) size_t;
struct Two { operator short() const; operator bool() const; };
struct Own { operator int(); operator int() const; };
struct Exact { operator int() const; operator long long() const; };
struct Far { operator float() const; operator double() const; };
struct Left { operator int&(); };
struct Right { operator int&(); };
struct Both : Left, Right {};
struct Hides : Left, Right { operator int&(); };
struct Sees : Left, Right { using Left::operator int&; };
struct Again { operator bool() const; };
struct A1 : Again {};
struct A2 : Again {};
struct Twice : A1, A2 {};
struct Shared1 : virtual Again {};
struct Shared2 : virtual Again {};
struct Once : Shared1, Shared2 {};
struct Tests { explicit operator bool() const; operator int() const; };
struct Text { operator const char*() const; operator char*(); };
struct Numbers { operator int() const; operator char() const; template <class T> operator T*() const; };
struct Defined { operator int() const; };
Defined::operator int() const { return 1; }
template <class T> struct Of { operator T() const; operator int() const; };

void take(int);
int assigned(Two two, Own own, const Own& constant, Exact exact, Far far, Both both, Hides hides, Sees sees, Twice twice, Once once, Tests tests, Defined defined) {
  int n = two;  // error
  n = two;  // error
  n = own;
  n = constant;
  n = exact;
  long long wide = exact;
  long other = exact;  // error
  double d = far;
  int cut = far;  // error
  n = both;  // error
  n = hides;
  n = sees;
  const int& bound = both;  // error
  if (!twice) return 1;  // error
  if (!once) return 1;
  if (!tests) return 1;
  bool b(tests);
  n = tests;
  n = defined;
  short from_bool = two;
  n = static_cast<short>(two);
  return two;  // error
}
struct Chars { operator char*(); };
struct Ints : Chars { operator int*(); };
struct OtherInts { operator int*(); };
struct ConstInts : OtherInts { operator const int*(); };
struct Beside { operator int*() const; operator int() const; template <class T> operator T*() const; };
void deleted(Chars a, Ints b, ConstInts c, Beside d, Text e) {
  delete a;
  delete b;  // error
  delete c;  // error
  delete d;
  delete e;  // error
}
enum Kind { kKind };
struct AsKind { operator Kind() const; };
struct AsInt { operator int() const; };
struct KindAndInt : AsKind, AsInt {};
void sized(AsKind a, AsInt b, KindAndInt c, Beside d) {
  int* p = new int[a];
  p = new int[b];
  p = new int[c];  // error
  p = new int[d];
  p = new int[3](4);
}
int of_a_template(Of<char> a) { return a; }
template <class T> int of(T two) { return two; }

void takes(int);
void takes(const char*, int);
void takes_reference(const int&);
struct Method { void take(int, Beside); void take(char*); };
void calls(Both both, Hides hides, Sees sees, Method m, Beside d) {
  takes(both);  // error
  takes(hides);
  takes(sees);
  takes_reference(both);  // error
  m.take(both, d);  // error
  m.take(sees, d);
}

struct Pointers { operator const wchar_t*() const; operator wchar_t*() const; operator const char*() const; operator char*() const; };
struct WithNot : Pointers { bool operator!() const; };
bool operator&&(const Pointers&, int);
bool negated(const Pointers& a, const WithNot& b) {
  if (!b) return false;
  wchar_t* text = static_cast<wchar_t*>(b);
  if (a && 1) return text != nullptr;
  return !a;  // error
}

// The size of an array is converted to size_t: by the function that converts to that.
struct Sizes { operator int() const; operator unsigned long long() const; };
struct NoSize { operator int() const; operator unsigned() const; };
void sized(Sizes s, NoSize n) {
  int* p = new int[s];
  p = new int[n];  // error
}
struct TwoPointers { operator int*() const; operator char*() const; };
void thrown(TwoPointers t, int* p) {
  if (p) throw t;
  throw TwoPointers();
}

// Braces that make an argument or a value returned copy it, which no explicit function does.
struct Explicit { explicit operator int() const; operator int() volatile; };
int braced(Explicit e) {
  takes({e});
  take({e});
  int copied = {e};
  int direct{e};  // error
  return {e};
}
