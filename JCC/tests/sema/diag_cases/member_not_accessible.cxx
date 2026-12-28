// A private or protected member, [class.access]: by the access of the member and of the bases on the way to it.
class K {
  int z; static int s; int f(); typedef int Number; enum E { one };
  union { int in_union; struct { int in_struct; }; };
  struct In { int a; };
  friend struct Friend;
  friend int friendly(K&);
  template <class T> friend struct FriendTemplate;
 public:
  int open; int g(); static int t; In in(); enum F { two };
  int same_class(K& k) { auto l = [&] { return k.z; }; return l() + k.in_union; }
  struct Nested { int h(K& k) { return k.z + s; } };
};
int K::f() { return z; }
int K::g() { return f() + s; }
int K::s = K::one;
int K::t = s;
struct Friend { int f(K& k) { return k.z; } struct Inner { int g(K& k) { return k.f(); } }; };
int friendly(K& k) { return k.z; }
template <class T> struct FriendTemplate { int f(K& k) { return k.z; } };
int stranger(K& k, K* p) {
  k.open = k.g() + K::t + K::two + k.in().a + FriendTemplate<int>().f(k);
  k.z = 1;  // error
  p->f();  // error
  k.in_union = 1;  // error
  k.in_struct = 1;  // error
  int K::*member = &K::z;  // error
  auto l = [](K& k) { return k.z; };  // error
  K::Number n = 1;  // error
  return K::s + K::one;  // error
}
K::In outside;  // error
int K::Nested::*nothing;

struct A { int v; protected: int p; static int sp; void q(); void over(); void over(int); };
struct B : A {
  using A::q;
  void own(B& b, A& a) {
    p = 1;
    b.p = 1;
    this->p = sp;
    A::p = A::sp;
    int A::*through_b = &B::p;
    a.p = 1;  // error
    a.over();  // error
    int A::*through_a = &A::p;  // error
  }
  struct Nested { int h(B& b, A& a) { return b.p + a.p; } };  // error
};
void uses(A& a, B& b) {
  a.v = 1;
  b.q();
  a.q();  // error
  b.p = 1;  // error
  b.over(1);  // error
}
class Private : A { friend void of_private(Private&); public: using A::v; };
class Hides : A {};
struct Below : Hides {
  int f() { return v; }  // error
  int g(::A& a) { return a.v; }
};
void of_private(Private& x) { x.p = 1; }
void derived(Private& x, Hides& y) {
  x.v = 1;
  y.v = 1;  // error
}
struct Twice : virtual A {};
struct AlsoPrivate : private virtual A {};
struct Both : Twice, AlsoPrivate {};
int by_the_open_way(Both& b) { return b.v; }

template <class T> class Of {
  T z;
 protected:
  T y;
 public:
  static Of make();
  template <class U> friend class Of;
  template <class U> T from(Of<U>& other) { return other.z; }
};
struct OfInt : Of<int> { int f(OfInt& o) { return y + o.y; } };
int instances(Of<int>& a, Of<char>& b) {
  int n = a.from(b) + sizeof(Of<int>::make());
  return n + a.z;  // error
}

struct Allocation;
void* operator new(unsigned long long, Allocation&);
struct Named { static void f(Allocation&); };
struct Other { static void f(Allocation&); };
struct Allocation {
 private:
  void* memory;
  friend void* operator new(unsigned long long, Allocation& a);
  friend void Named::f(Allocation&);
  friend int only(Allocation&);
};
void* operator new(unsigned long long, Allocation& a) { return a.memory; }
void Named::f(Allocation& a) { a.memory = 0; }
void Other::f(Allocation& a) { a.memory = 0; }  // error
struct Another { static void only(Allocation& a) { a.memory = 0; } };  // error

// A friend declared behind attributes or "decltype" reaches the class's private members.
class Attributed {
    int hidden;
    friend __attribute__((__visibility__("hidden"))) bool operator==(Attributed a, Attributed b);
    [[nodiscard]] friend int __declspec(noinline) peek(Attributed a); // error
    friend decltype(1 + 1) look(Attributed a);
};
bool operator==(Attributed a, Attributed b) { return a.hidden == b.hidden; }
int peek(Attributed a) { return a.hidden; }
int look(Attributed a) { return a.hidden; }

// Friends whose declarator has a parenthesis before the name's parameters, or names several.
class Pointed {
    int x;
    friend int (*pick(Pointed&))(int);
    friend int first(Pointed), second(Pointed);
    friend int (third)(Pointed&);
};
int (*pick(Pointed& a))(int) { a.x = 1; return 0; }
int second(Pointed a) { return a.x; }
int third(Pointed& a) { return a.x; }

// A friend defined in the declaration of an object of it: its members are its own, not the object's.
class HasTable {
    friend struct Table;
    struct Row { int x; };
};
static struct Table {
    const HasTable::Row& row() const { return first; }
    HasTable::Row first;
} table;
struct NoFriend {
    HasTable::Row first;  // error
} no_friend;
HasTable::Row row;  // error
