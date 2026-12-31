int *ip; float fl; int i; int arr[3]; int f(int x);
int g(void) { return; }                                              // error
void v(void) { return; }
void h(void) { ip = (int*)fl; }                                      // error
void h2(void) { fl = (float)ip; }                                    // error
void h3(void) { i = ip == fl; }                                      // error
void h4(void) { i = 1.0 != ip; }                                     // error
void ok(void) { i = (int)ip; ip = (int*)i; fl = (float)i; i = ip != 0; i = arr == ip; ip = (int*)arr; ip = (int*)f; }
