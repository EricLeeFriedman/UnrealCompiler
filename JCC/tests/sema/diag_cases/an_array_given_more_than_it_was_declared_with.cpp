// "int a[] = {...};" of an array declared with a bound before has that bound: fewer values are right, more are not.
struct R {
    static const unsigned char few[6];
    static char word[3];
    static int open[];
};
const unsigned char R::few[] = {1, 2};
int R::open[] = {1, 2, 3};
char R::word[] = "abcd";  // error
extern int a[2];
int a[] = {1, 2, 3};  // error
namespace N { extern int b[3]; }
int N::b[] = {1};
template <class T> struct Q { static T q[5]; };
template <class T> T Q<T>::q[] = {1, 2};
int* p = Q<int>::q;
