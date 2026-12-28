#if 0
int a;
#else
int b;
#else // error
#endif
#if 1
#else
#elif 1 // error
#endif
#ifdef NOT_DEFINED
#elif 0
#elif 1
#else
#endif
#if 1
#if 0
#else
#endif
#else
#endif
#if 0
#if 1
#else
#else // error
#endif
#endif
