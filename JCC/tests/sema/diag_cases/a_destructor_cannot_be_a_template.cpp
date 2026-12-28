struct S {
    template <class T> ~S(); // error
};
template <class T> struct P {
    ~P() {}
};
