// A number given to a template that is certainly not constant.
int plain = 3;
int call() { return 1; }
const int three = 3;
constexpr int twice(int a) { return a * 2; }
template <int N> struct Box {};
template <class A, int N> struct Pair {};
template <int& R> struct Refer {};
template <int* P> struct Point {};

Box<plain> a;                       // error
Box<call()> b;                      // error
Box<1 / 0> c;                       // error
Pair<int, plain> d;                 // error
typedef Box<plain> E;               // error
struct Holder { Box<plain> member; };  // error
void takes(Box<plain> x);           // error
Box<plain> gives();                 // error
void body(int p) { Box<p> x; }      // error

Box<three> f;
Box<twice(2)> g;
Box<sizeof(int)> h;
Refer<plain> i;
Point<&plain> j;
template <int M> struct Uses { Box<M> x; Box<M + 1> y; };
