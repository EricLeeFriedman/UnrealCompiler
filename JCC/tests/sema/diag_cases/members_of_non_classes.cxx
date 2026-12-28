struct A { int x; void f(); };
typedef int Int;
enum E { e0 };
struct W { operator A*(); A* operator->(); };
void good(A a, A* p, A (&arr)[2], Int n, W w, int* ip, const A* cp) {
  (void)a.x;
  (void)p->x;
  p->f();
  (void)arr->x;
  (void)arr[0].x;
  (void)w->x;
  n.~Int();
  ip->~Int();
  ip->Int::~Int();
  delete p;
  delete[] p;
  delete ip;
  delete cp;
  delete w;
}
template <class T> void dependent(T t) {
  t.x = 1;
  delete t;
}
void bad(int i, E e, int* p, A* ap, A (&arr)[2], double d, int A::*mp) {
  int v1 = i.x;       // error
  int v2 = i->x;      // error
  int v3 = p.x;       // error
  int v4 = ap.x;      // error
  int v5 = arr.x;     // error
  int v6 = e.x;       // error
  int v7 = d.y;       // error
  delete i;        // error
  delete e;        // error
  delete d;        // error
  delete mp;       // error
}
