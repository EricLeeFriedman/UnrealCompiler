// Mistakes in the body of a template that only its arguments make: each an error in the instance.
struct A { int v; explicit A(int); private: int hidden; };
struct U {};
struct Abstract { virtual void f() = 0; };
template <class T> struct Traits {};
template <class T> struct Never;
template <class T> struct Outer { struct In {}; };
template <class T> struct Mid : T {};
template <class T> void type_missing(T) { typename T::type y; } // error
template <class T> void type_in_alias(T) { using X = typename T::type; } // error
template <class T> void type_in_cast(T) { auto y = static_cast<typename T::type>(1); } // error
template <class T> void type_in_sizeof(T) { auto y = sizeof(typename T::type); } // error
template <class T> void type_of_template(T) { typename Traits<T>::type y; } // error
template <class T> void type_of_undefined(T) { typename Never<T>::type y; } // error
template <class T> void type_of_nested(T) { typename Outer<T>::In::type y; } // error
template <class T> void type_of_base(T) { typename Mid<T>::type y; } // error
template <class T> void template_missing(T) { typename T::template Re<int> y; } // error
template <class T> void value_missing(T) { T::none; } // error
template <class T> void value_in_sizeof(T) { int y = sizeof(T::none); } // error
template <class T> void subscript(T x) { x[0]; } // error
template <class T> void subscript_used(T x) { int y = x[0]; } // error
template <class T> void call(T x) { x(); } // error
template <class T> void remove(T x) { delete x; } // error
template <class T> void number(T x) { reinterpret_cast<char>(x); } // error
template <class T> void address(T x) { &T(x); } // error
template <class T> void hidden(T x) { x.hidden; } // error
template <class T> void condition(T x) { if (x) {} } // error
template <class T> void loop(T x) { while (x) {} } // error
template <class T> void returned(T x) { return x; } // error
template <class T> int not_returned(T) { return; } // error
template <class T> void made(T*) { T(); } // error
template <class T> void cast(T x) { static_cast<U>(x); } // error
void takes(int*);
void takes(long*);
template <class T> void argument(T x) { takes(x); } // error

// None of these: what is not asked for in the instance, or is there after all.
struct Has { using type = int; static int none; template <class X> struct Re { using z = X; }; enum E { one }; operator bool() const; int operator[](int); void operator()(); };
struct Using { using enum Has::E; };
template <class T> int left_out(T x) {
    if constexpr (sizeof(T) == 1000) {
        typename T::type y;
        return T::none;
    } else if constexpr (false) {
        for (;;) typename T::type z;
    } else {
        return 0;
    }
}
template <class T> int left_out_loop(T x) {
    if constexpr (sizeof(T) == 1000) for (int i = 0; i < 3; ++i) { typename T::type y; }
    return requires { typename T::type; } ? 1 : 2;
}
template <class T> auto generic(T) { return [](auto x) { typename decltype(x)::type y = 1; return y; }(Has()); }
template <class T> void fine(T x) {
    typename T::type a = T::none;
    typename T::template Re<int>::z b = T::one;
    typename Mid<T>::type c = Mid<T>::one;
    x[0];
    x();
    if (x) return;
    x.~T();
    return void();
}
template <class T> struct Converts { T t; operator bool() const { return t.v != 0; } operator const T&() const { return t; } };
template <class T> void ends(T* x) { x->~T(); }
template <class T> void passes(T t) { return t(); }
// (A constructor's names end with its body, wherever the body starts.)
template <class I> struct Starts {
    int a, b;
    template <class U> Starts(U* x) : a{1}, b(2) { b = 3; }
    int one() { return I::none(a); }
};
// ("&" of a value, which an operator function may take.)
struct Addressed { int* operator&(); };
struct AddressedOutside {};
int operator&(const AddressedOutside&);
template <class T> void address_of_value() { &T(); }
void use(A a, Has h, Converts<A> c, int i) {
    type_missing(a), type_in_alias(a), type_in_cast(a), type_in_sizeof(a), type_of_template(a), type_of_undefined(a), type_of_nested(a), type_of_base(a);
    template_missing(a), value_missing(a), value_in_sizeof(a), subscript(a), subscript_used(a), call(a), remove(a), number(a), address(a), hidden(a);
    condition(a), loop(a), returned(1), not_returned(1), made(&a), cast(a), argument(1);
    left_out(a), left_out_loop(a), generic(a), fine(h), ends(&a), ends(&i), passes(h);
    int one = Using::one;
    bool b = c;
    const A& r = c;
    Starts<A> starts(&i);
    address_of_value<Addressed>(), address_of_value<AddressedOutside>();
    &Addressed(), &AddressedOutside();
}
