int a;
float a; // error
extern int bounded[3];
extern int bounded[4]; // error
extern int open_bound[];
int open_bound[3];
extern const int c;
extern int c; // error
extern int *p;
extern int *p;
extern int **p; // error
