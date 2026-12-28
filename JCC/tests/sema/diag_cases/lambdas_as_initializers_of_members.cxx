// Lambdas given to members, file-level variables and parameters that cannot take them.
struct X26{X26(double);};
struct G {
    int m=[](int x){return x;};  // error
    X26 k=[](int x){return x;};  // error
    X26 k2=[](int x){return x;}(1);
};
void u13(){
    struct D{
        X26 m=[](int x){return x;};  // error
        int n=[](int x){return x;};  // error
        int n1=[]{return "a";}();  // error
        int n2="a";  // error
        X26 n3{[]{return 1;}};  // error
        X26 n4=1;
        int (*f)(int)=[](int x){return x;};
        int (*f2)(int*)=[](int x){return x;};  // error
    }d;
    struct D2{ D2() : a([](int x){return x;}) {}  // error
        int a; };
    struct D3{ D3() :
        a([](int x){return x;}) {}  // error
        X26 a; };
    auto l = [] { struct D {
            int n=[](int x){return x;};  // error
            int n2=[](int x){return x;}(3);
        }; };
}
int g1 = [](int x){return x;};  // error
X26 g2 = [](int x){return x;};  // error
int (*g3)(int) = [](int x){return x;};
int (*g4)(int) = [&](int x){return x;};  // error
auto g5 = [](int x){return x;};
const auto& g6 = [](auto x){return x;};
int (*g7)(int) = [](auto x){return x;};
bool g8 = []{};
bool g9 = [y=1]{return y;};  // error
struct L { template <class T> L(T); };
struct M { static inline auto a = []{ return 1; }; static constexpr int b = []{ return 1; }(); L l = []{}; static inline L k = [](int){}; decltype([]{}) z = {}; };
void fd(int x = []{}, L l = []{}, int (*f)() = []{ return 1; }, int (*g)() = [] { return "a"; });  // error
template <class T> struct TT { T b = []{}; L c = []{}; };
TT<L> tt;
