// A member template's declaration is made with its class, and an error in what it says of the class's arguments is told there. But what is
// written with the member template's own parameter is not known yet, though "Type::S && !AT::S" could only be false.
template <bool B, class T = void> struct EnableIf {};
template <class T> struct EnableIf<true, T> { typedef T Type; };
struct Blends { static constexpr bool S = false; };
struct Steps { static constexpr bool S = true; };
template <class A> struct Holder { typedef A Type; template <class U> struct Of { typedef U Type; }; };
template <class AT> struct Op {
    template <class Type> typename EnableIf<Type::S && !AT::S>::Type in(int) const {}
    template <class Type> typename EnableIf<!Type::S || AT::S>::Type in(int) const {}
    template <class Type> typename EnableIf<(AT::S ? true : Type::S)>::Type second(int) const {}
    template <class Type> void third(typename EnableIf<sizeof(Type) && !AT::S>::Type*) const {}
    template <int n> typename EnableIf<n != 0 && !AT::S>::Type fourth() const {}
    template <class Type> static typename Holder<AT>::template Of<Type>::Type fifth();
    void go() const { in<AT>(1); }
};
template struct Op<Steps>;
template struct Op<Blends>;
template <class T> int in_a_lambda(T) {
    return [](auto x) {
        using X = decltype(x);
        return sizeof(typename EnableIf<(sizeof(X) != 0) && T::S, X>::Type);
    }(1);
}
int called = in_a_lambda(Steps());
// What the class's own arguments tell is told. (Not of "second", whose qualifier names its own parameter.)
template <class AT> struct Wrong {
    template <class Type> typename EnableIf<!AT::S>::Type first(Type) const {}         // error
    template <class Type> typename Holder<AT>::template Of<Type>::Nothing second() const;
    template <class Type> typename Holder<AT>::Nothing third(Type) const;              // error
};
Wrong<Steps> wrong;
