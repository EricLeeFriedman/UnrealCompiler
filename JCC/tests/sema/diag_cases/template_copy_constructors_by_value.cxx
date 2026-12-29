// A constructor that takes an object of its own class by value would need a copy to make one, in a class template too.
template <class T> struct Whole { Whole(Whole<T>); };  // error
template <class T> struct Bare { Bare(Bare b); };  // error
template <class T> struct Constant { Constant(const Constant<T>); };  // error
template <class T, int N, class... R> struct Several { Several(Several<T, N, R...> other); };  // error
template <class T> struct Defaulted { Defaulted(Defaulted<T>, T = T(), int = 0); };  // error
template <class T> struct Deleted { Deleted(Deleted) = delete; };  // error
template <class T> struct Outer {
    struct Inner { Inner(Inner); };  // error
};
template <class T> struct Part { };
template <class T> struct Part<T*> { Part(Part); };  // error

// Not of their own class, or not a copy constructor.
template <class T> struct Fine {
    Fine(Fine<int>, int);
    Fine(Fine<T*>);
    Fine(Fine, T);
    Fine(Fine<T>, int, int = 0);
    Fine(const Fine<T>&);
    Fine(Fine<T>&&);
    Fine(Fine<T>*);
    Fine(Fine<T> (*)());
    Fine(Fine (&)[2]);
    template <class U> Fine(Fine<U>);
    template <class U> Fine(Fine, U);
    friend void take(Fine);
    void set(Fine);
};
template <class T, class U> struct Turned { Turned(Turned<U, T>); };
template <class... T> struct Many { Many(Many, T...); };
template <> struct Part<int> { Part(Part<char>); };
