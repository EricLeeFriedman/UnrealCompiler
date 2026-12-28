template <class T> struct StaticOf { static T t; }; // error
StaticOf<void()> static_fn;
template <class T> struct VoidField { T t; }; // error
VoidField<void> void_field;
template <class T> struct PointerType { typedef T* type; }; // error
PointerType<int&> to_reference;
template <class T> struct ReferenceType { typedef T& type; }; // error
ReferenceType<void> to_void;
template <class T> struct PointerMember { T* p; }; // error
PointerMember<int&> pointer_member;
template <class T> struct ArrayOf { T a[2]; }; // error
ArrayOf<void> of_void;
struct Base { virtual void f() = 0; };
template <class T> struct Holds { T t; }; // error
Holds<Base> abstract_member;
template <class T> struct W {};
template <class T, class U> struct Both : W<T>, W<U> {}; // error
Both<int, int> twice;
Both<int, char> two;
template <class T> struct Fine { T* p; typedef T* type; typedef T same; };
Fine<void> fine_void;
Fine<void(int)> fine_function;
template <class T> struct Refs { T t; typedef T& type; };
int i;
Refs<int&> refs{i};
template <class T> struct Partial { T* p; };
template <class T> struct Partial<T&> { T* p; };
Partial<int&> partial;
template <class T> struct Special { T t; };
template <> struct Special<void> { int x; };
Special<void> special;
