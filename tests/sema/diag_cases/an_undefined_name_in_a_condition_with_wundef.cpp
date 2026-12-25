// flags: -Wundef
// "#if" and "#elif" evaluate a name that is no macro as 0, which -Wundef says.
#if UNDEFINED_HERE // error
#elif UNDEFINED_THERE // error
#endif
#if 0 && SHORT_CIRCUITED
#endif
#if 1 || SHORT_CIRCUITED
#endif
#if 1
#elif NOT_EVALUATED
#endif
#ifdef NEVER_ASKED
#endif
#if defined(NEVER_ASKED) || true
#endif

#define QUIET _Pragma("clang diagnostic push") _Pragma("clang diagnostic ignored \"-Wundef\"")
#define LOUD _Pragma("clang diagnostic pop")
QUIET
#if OFF_BY_A_MACRO
#endif
#pragma clang diagnostic push
#pragma clang diagnostic pop
#if STILL_OFF
#endif
LOUD
#if ON_AGAIN // error
#endif
#pragma clang diagnostic push
#pragma clang diagnostic error "-Wundef"
#if AN_ERROR // error
#endif
#pragma clang diagnostic ignored "-Weverything"
#if OFF_WITH_ALL
#endif
#pragma clang diagnostic pop
#if ON_ONCE_MORE // error
#endif
