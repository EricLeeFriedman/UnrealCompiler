#define twice(a, a) a // error
#define stray(a) # // error
#define stray_name(a) #b // error
#define paste_first(a) ## a // error
#define paste_last(a) a ## // error
#define object_paste ## b // error
#undef // error
#define charize(a) #@a
#define quote(a) #a
#define variadic(...) #__VA_ARGS__
#define comma(a, ...) a, ##__VA_ARGS__
#define object_hash # ## #
#define paste(a, b) a##b
#if 0
#define skipped(a, a) #q ##
#undef
#endif
#define known 1
#undef known
#undef never_defined
int used = 0;
