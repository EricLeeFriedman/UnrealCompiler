// A member function that calls that of an instance made of its own class.
template <class T> struct W {
    void m() { W<W<T>>().m(); } // error
};
void g() { W<int>().m(); }
