// A friend template that is not defined in the friend declaration takes no default argument.
struct F1 { template <class T = int> friend void g1(); };   // error
struct F2 { template <class T = int> friend void g2() {} };
struct F3 { template <class T> friend void g3(); };
template <class T = int> void g4();
