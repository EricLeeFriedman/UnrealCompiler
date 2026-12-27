struct R { int x; };
R make();
int a1() { return make.x; }  // error
int a2() { return make->x; }  // error
int a3() { return make().x; }
void a4(R (&r)()) { r.x; }  // error
int a5() { R (*p)() = make; return p().x; }
template <class T> int a6(T t) { return make.x; }  // error
template <class T> int a7(T t) { return t.x; }
void over(int);
void over(char);
