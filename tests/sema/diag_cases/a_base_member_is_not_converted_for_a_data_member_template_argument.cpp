// A converted constant expression does not convert a pointer to a base's member; a cast or a constexpr variable of the
// class's own type does.
struct A { int a; int b; };
struct D : A { int d; };
template <int D::* M> int g(int) { return 1; }
template <int D::* M> int h(int) { return 1; }
template <int A::* M> int h(long) { return 2; }
constexpr int D::* K = &A::a;
int ok1 = g<static_cast<int D::*>(&A::b)>(0);
int ok2 = g<K>(0);
int ok3 = g<&D::d>(0);
int ok4 = h<&A::a>(0);
int bad = g<&A::a>(0); // error
