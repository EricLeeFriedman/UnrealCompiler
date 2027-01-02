// (libc++ asks for an mbstate_t: there is no <wchar.h> here.)
typedef struct { int __state[2]; } mbstate_t;
