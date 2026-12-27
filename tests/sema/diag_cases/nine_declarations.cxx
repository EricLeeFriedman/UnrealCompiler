void d2(); void d2() = delete;  // error
void d3() = delete; void d3(int); void d3(int) {}
struct D8 { virtual void f(); virtual void g() = delete; virtual ~D8() = default; }; struct Da : D8 { ~Da() = delete; };  // error
template<class T> struct C3 { void f(); }; template<int N> void C3<N>::f() {}  // error
template<class T, int M> struct C4 { void f(); }; template<class U, int N> void C4<U, N>::f() {}
struct D5 { ~D5(); }; typedef D5 D6; D6::~D6() {}  // error
struct D7 { ~D7(); }; D7::~D7() {}
struct B3; template<class T> struct B3;  // error
template<class T, class U> struct H4 {}; template<class T, class U> struct H4<typename T::a, U> {};  // error
template<class T, class U> struct H5 {}; template<class T, class U> struct H5<int T::*, U> {};
template<class T> int vt = 0; template<class T, class U> int vt<U&> = 1;  // error
template<class T> int vu = 0; template<class T> int vu<T*> = 1;
template<class T> struct Und5; template struct Und5<int>; template<class T> struct Und5 {};  // error
template<class T> struct Ok5; template<class T> struct Ok5 {}; template struct Ok5<int>;
struct K { operator int&() const; operator int() const = delete; operator long() = delete; };
class Cl1; template<class T> class Cl2; void u() { class Cl2* q; }  // error
template<class T> class Cl3 { class Cl3* next; template<class U> friend class Cl2; class Cl2<int>* other; };

struct OperatorOfElaborated {
    operator struct Later();
} operator_of_elaborated;

struct Shared {
    int i;
};
struct Through : Shared {};
struct Left : virtual Through {};
struct Both : virtual Through, Left {};
void of_one_virtual_base() { auto [m] = Both(); (void)m; }

struct NotDeletableObject {
    int x;
};
struct ConvertsToPointer {
    operator int*() const;
};
struct ConvertsByTemplate {
    template <class U> operator U*() const;
};
void delete_objects(NotDeletableObject a, ConvertsToPointer b, ConvertsByTemplate c) {
    delete b;
    delete c;
    delete a;  // error
}
