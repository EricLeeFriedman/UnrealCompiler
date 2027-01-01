struct B {
 private:
  int v;
 protected:
  int w;
};
template <class T> void g() {
  struct L : T { using T::w; };
  L l;
  l.w = 0;
}
template <class T> void h() {
  struct L : T { using T::v; };  // error
}
void use() {
  g<B>();
  h<B>();
}
