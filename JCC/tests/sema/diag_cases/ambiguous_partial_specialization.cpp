// An object of a class that two partial specializations match, neither more specialized than the other.
template <class T, class U> struct P { };
template <class T, class U> struct P<T*, U> { };
template <class T, class U> struct P<T, U*> { };
template <class T, class U> struct P<const T*, const U*> { };

P<int, int> none;
P<int*, int> first;
P<int, int*> second;
P<int*, int*> both;                      // error
P<const int*, const int*> third_is_best;
P<int*, int*>* only_named;

// The one that settles it is written first, between or last.
template <class T, class U> struct Q { };
template <class T, class U> struct Q<T*, U*> { };
template <class T, class U> struct Q<T*, U> { };
template <class T, class U> struct Q<T, U*> { };
Q<int*, int*> settled_first;
template <class T, class U> struct R { };
template <class T, class U> struct R<T*, U> { };
template <class T, class U> struct R<T*, U*> { };
template <class T, class U> struct R<T, U*> { };
R<int*, int*> settled_between;

// Alike but for a reference or a qualifier.
template <class T, class U> struct S { };
template <class T, class U> struct S<const T, U> { };
template <class T, class U> struct S<T, U&> { };
S<const int, int&> qualified;            // error
S<const int, int> one;

// The same type twice, beside pointers.
template <class T, class U> struct Same { };
template <class T> struct Same<T, T> { };
template <class T, class U> struct Same<T*, U*> { };
Same<int, int> same;
Same<int*, float*> pointers;
Same<int*, int*> same_pointers;          // error

// An explicit specialization is the definition.
template <> struct P<char*, char*> { };
P<char*, char*> explicit_one;

struct Holder {
    P<int*, int*>* pointer;
    P<int*, char*> member;               // error
};
