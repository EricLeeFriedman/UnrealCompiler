// The guides of a member template, looked at when the class around it is made.
template <class T> struct C {
    template <class U> struct I { I(U); };
    template <class U> I(U) -> I<U>;
    template <class U> I(U*) -> I<T>;
    I(int) -> I<T>;
};
C<short> made;
template <class T> struct F {};
void compared(float v, F<float> p) { v > p; } // error
