// flags: -Werror -Wignored-attributes
struct S {};
struct __declspec(novtable) A {};
class __declspec(dllimport) __declspec(novtable) B {};
union __declspec(empty_bases) U { int i; };
template <class T> struct __declspec(empty_bases) C : T {};
struct [[nodiscard]] __attribute__((packed)) __declspec(novtable) D {};
enum __declspec(novtable) E {};  // error
int __declspec(empty_bases) i;  // error
typedef struct S __declspec(novtable) N;  // error
#pragma clang diagnostic ignored "-Wignored-attributes"
int __declspec(novtable) j;
