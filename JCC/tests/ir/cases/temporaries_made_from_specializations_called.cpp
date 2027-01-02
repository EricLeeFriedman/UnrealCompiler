// "T(f<0>());" makes a T and ends it: no block declares a specialization of a function, whatever its "()" looks like.
struct Counted {
    Counted(int n);
    ~Counted();
};
template <int N> int value() { return N; }
namespace names { template <class T> int given(T); }
void statements(int a) {
    Counted(value<5>());
    Counted((value<6>()));
    Counted(names::given<int>(a));
}
