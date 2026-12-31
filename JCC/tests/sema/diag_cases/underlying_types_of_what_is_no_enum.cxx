// Only an enumeration has an underlying type.
enum class Letter : char {};
enum Number { one };
struct Plain {};
using A = __underlying_type(Letter);
using B = __underlying_type(Number);
using C = __underlying_type(Plain);  // error
using D = __underlying_type(int);  // error
using E = __underlying_type(Letter*);  // error
template <class T>
using Under = __underlying_type(T);
using F = Under<Letter>;
template <class T>
int asked(__underlying_type(T)*);
template <class T>
long asked(...);
static_assert(sizeof(asked<Letter>(0)) == 4);
static_assert(sizeof(asked<Plain>(0)) == 4);
