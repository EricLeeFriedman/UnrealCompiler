// __VA_OPT__ in a variadic macro's body must have its parentheses, not nest, and not start or end its argument with ##.
#define OK1(x, ...) x __VA_OPT__(, ) __VA_ARGS__
#define OK2(x, ...) __VA_OPT__(a ## b) x
#define OK3(x, ...) # __VA_OPT__(x)
#define BAD1(...) __VA_OPT__  // error
#define BAD2(...) __VA_OPT__(  // error
#define BAD3(...) __VA_OPT__(__VA_OPT__())  // error
#define BAD4(...) a __VA_OPT__(## b)  // error
#define BAD5(...) a __VA_OPT__(b ##)  // error
int ok = 0;
