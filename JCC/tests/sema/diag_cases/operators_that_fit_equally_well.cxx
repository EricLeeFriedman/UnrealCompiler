// An operator, a call of an object or of a member function that two functions of the program fit equally well.
struct Z;
struct Y { Y(const Z&); Y(); };
struct Z { Z(const Y&); Z(); };
Y operator+(Y, Y);
bool operator-(Y, Y);
bool operator-(Z, Z);
struct A { bool operator==(Z&); bool operator<(int) const; };
bool operator==(A&, Z&);
bool operator<(const A&, int);
struct Converts { operator int() const; };
struct Other { operator int() const; };
bool operator*(Converts, long);
bool operator*(Other, Other);
void binary(Y y, Z z, A a, const A constant, Converts c) {
  y = y + z;
  bool b = y - z;  // error
  a == z;  // error
  b = y - y;
  b = z - z;
  b = constant < 1;  // error
  b = c * 2l;
}
struct Number {
  Number& operator+=(int);
  Number& operator+=(long);
  Number& operator<<(int);
  Number& operator<<(long);
  int operator[](int);
  int operator[](long);
  int operator()(int, long);
  int operator()(long, int);
  void set(int);
  void set(long);
  void set(const char*, ...);
  static void shared(int);
  static void shared(long);
};
struct Pointer {
  operator int*();
  int operator[](long);
  int operator[](unsigned long);
};
void members(Number n, Number* p, Pointer q) {
  n += 1;
  n += 1.0;  // error
  n << 1 << 2.0;  // error
  n[1];
  int at = n[1.0];  // error
  n(1, 1);  // error
  n(1, 1l);
  n.set(1);
  n.set(1.0);  // error
  p->set(1.0);  // error
  n.set("x", 1.0);
  Number::shared(1.0);  // error
  q[1l];
}
struct ByObject { int at(int); int at(long) const; };
void by_object(ByObject o, const ByObject c) {
  o.at(1l);  // error
  o.at(1);
  c.at(1);
}
template <class T> void of(T n) { n.set(1.0); n += 1.0; }
template <class T> concept Adds = requires(T n) { n += 1.0; };
static_assert(!Adds<Number>);
