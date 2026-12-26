// Microsoft's __if_exists is a word of C too.
typedef int Type;
__if_exists(Type) { int with; }
__if_not_exists(Type) { this is not read; }
int statement(void) {
  __if_not_exists(Missing) { int here = 1; }
  __if_exists(Missing) { not read; }
  int a[] = {0, __if_exists(Type) {2, } 3, __if_exists(Missing) {not read} 4};
  return here + with + a[1];
}
int wrong(void) { return only_in_braces; } // error
