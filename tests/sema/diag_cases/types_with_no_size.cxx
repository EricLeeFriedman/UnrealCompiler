// sizeof and alignof of what has no size.
int function(int);
void nothing();
struct Never;
extern int later[];
int a = sizeof(function);     // error
int b = sizeof(int(int));     // error
int c = sizeof(void);         // error
int d = alignof(int(int));    // error
int e = sizeof(int[]);        // error
int f = alignof(int[]);
int g = sizeof(Never);        // error
int h = sizeof(&function);
int i = sizeof(function(1));
int later[] = {1, 2};
int j = sizeof(later);
template <class T> int dependent() { return sizeof(T); }
