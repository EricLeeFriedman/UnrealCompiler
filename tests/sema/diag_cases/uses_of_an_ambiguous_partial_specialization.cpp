// Whatever needs a class complete that two partial specializations define equally well is an error, said once for the class.
template <int N, class T, class U> struct X {};
template <int N, class T> struct X<N, T, int> { static int m; int n; };
template <int N, class U> struct X<N, int, U> { static int m; int n; };

typedef X<1, int, int>* pointer;
void declared(X<2, int, int>);

int size = sizeof(X<3, int, int>);         // error
int member = X<4, int, int>::m;            // error
void taken(X<5, int, int> x) {}            // error
void wrong(X<6, int, int>* p) {
    p->n = 1;                              // error
    X<7, int, int>{};                      // error
    X<8, int, int> x = {};                     // error
    X<8, int, int> y = {};
}
template <class T> concept Complete = requires { sizeof(X<9, T, int>); };
static_assert(Complete<char>);
static_assert(!Complete<int>);
