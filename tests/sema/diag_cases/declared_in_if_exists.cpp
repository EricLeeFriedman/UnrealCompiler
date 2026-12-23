// The declarations in the braces of an __if_exists whose name is declared, or of an __if_not_exists whose name is not, are
// ones of the scope around them ("__if_not_exists(Font) { struct Font : IFontDisp {}; }" of comdef.h).
struct Known { int a; void f(); };
__if_not_exists(Font) { struct Font : Known { }; }
Font* font;
__if_exists(Font) { int from_font; }
__if_not_exists(Font) { this is not read; }
__if_exists(Missing) { nor is this; }
__if_exists(Known::a) { int with_a; }
__if_exists(Known::f) { int with_f; }
__if_exists(Known::zz) { not read; }
__if_not_exists(Known::zz) { int without_zz; }
namespace N { __if_exists(::Known) { int in_a_namespace; } }
int sum() { return from_font + with_a + with_f + without_zz + N::in_a_namespace; }
struct WithMember {
  __if_exists(Known) { int m; }
  __if_not_exists(Known) { not read; }
};
int member(WithMember w) { return w.m; }
int statement() {
  __if_not_exists(Known) { not read; }
  __if_exists(Missing) { not read; }
  return 2;
}
template <class T> struct Of {
  __if_exists(T::a) { typedef int Number; }
  int get() { return from_font; }
};
template <class T> int in_template(T t) {
  __if_exists(T::a) { return t.a; }
  __if_not_exists(T::a) { return t.zz; }
}
int used = in_template(Known()) + Of<Known>().get();
int wrong() { return only_in_braces; }  // error
