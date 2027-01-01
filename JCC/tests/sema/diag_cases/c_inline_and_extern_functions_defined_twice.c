inline int a(int v) { return v; }
inline int a(int v) { return v; } // error
static __inline int b(int v) { return v; }
static __inline int b(int v) { return v; } // error
extern int c(int v) { return v; }
extern int c(int v) { return v; } // error
inline int d(int v) { return v; }
int d(int v);
extern int d(int v);
