template <class T> struct Box { static int count; typedef T type; Box* self; Box::type value; int size() { return sizeof(Box) + Box::count; } };
template <class T> int Box<T>::count = 0;
template <template <class> class C> struct Holds { C<int> one; };
template <class T> struct Wrap {};
struct D : Box<int> { int f() { return sizeof(Box) + Box::count; } };
void valid() {
    int a = sizeof(Box<int>);
    int b = Box<int>::count;
    Holds<Box> h;
    Wrap<Box<int>*> w;
    Box<int>::type t = 0;
}
int f1() { return sizeof(Box); } // error
int n1 = sizeof(Box); // error
int f2() { return Box::count; } // error
int n2 = Box::count; // error
Wrap<Box*> w1; // error
void f3() { Wrap<Box&> w2; } // error
void f4(Wrap<Box*>* p); // error
int bad = 0x; // error
int bad2 = 0b; // error
struct Plain { Plain& operator=(const Plain&) = default; Plain& operator=(Plain&&) = default; };
struct Value { Value& operator=(Value) = default; }; // error
struct Other { Other& operator=(int) = default; }; // error
