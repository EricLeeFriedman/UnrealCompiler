// glibc's "union wait" has members named __uptr and __iptr: the pointer qualifiers' names are
// names where no pointer can follow them.
union wait;
typedef union {
    union wait *__uptr;
    int *__iptr;
} WaitStatus;
struct Pair { int __sptr; int __uptr; };
