// A class converted to a base it has twice, or from a base to a class derived from it that is not told or has it as a
// virtual base: by a reference, a pointer, a pointer to member or a cast.
struct Base { int data; int method(); };
struct Left : Base {};
struct Right : Base {};
struct Both : Left, Right {};
struct Near : Base, Right {};
struct Shared : virtual Base {};
struct SharedToo : virtual Base {};
struct Diamond : Shared, SharedToo {};
struct Single : Left {};
void takes(Base&);
void takes_pointer(const Base*);
struct Taker { void take(const Base&, int); };

Base& returned(Both& b) { return b; }  // error
Base* returned(Both* b) { return b; }  // error
Base& fine(Diamond& d) { return d; }
Base& fine(Single& d) { return d; }

void initialized(Both& both, Both* p, Diamond& diamond, Single& single, Taker taker) {
  Base& a = both;  // error
  const Base& b = both;  // error
  Base&& c = static_cast<Both&&>(both);  // error
  Base& d = diamond;
  Base& e = single;
  Left& f = both;
  Base& g = static_cast<Left&>(both);
  takes(both);  // error
  takes(diamond);
  takes_pointer(p);  // error
  taker.take(both, 1);  // error
  taker.take(single, 1);
}
void cast(Both& both, Both* p, Base* base, Base& ref, Diamond* diamond, Near* near_one) {
  (void)static_cast<Base*>(p);  // error
  (void)static_cast<const Base&>(both);  // error
  (void)(Base*)p;  // error
  (void)(Base&)both;  // error
  (void)reinterpret_cast<Base*>(p);
  (void)(Base*)(void*)p;
  (void)static_cast<Base*>(diamond);
  (void)(Base*)near_one;
  (void)static_cast<Both*>(base);  // error
  (void)static_cast<Both&>(ref);  // error
  (void)(Both*)base;  // error
  (void)static_cast<Shared*>(base);  // error
  (void)(Diamond*)base;  // error
  (void)static_cast<Single*>(base);
  (void)static_cast<Both*>(static_cast<Left*>(base));
}
typedef Base* BasePointer;
void functional(Both* p) {
  (void)BasePointer(p);  // error
}
int Base::*data_pointer = &Base::data;
int (Base::*method_pointer)() = &Base::method;
void members() {
  int Left::*a = data_pointer;
  int Both::*b = data_pointer;  // error
  int (Both::*c)() = method_pointer;  // error
  int Shared::*d = data_pointer;  // error
  int Single::*e = data_pointer;
  b = data_pointer;  // error
  e = data_pointer;
  int Both::*f = 0;
  (void)static_cast<int Base::*>(f);  // error
  (void)static_cast<int Base::*>(e);
  (void)(int Base::*)d;  // error
  (void)reinterpret_cast<int Base::*>(f);
}
struct Poly { virtual ~Poly(); };
struct PolyLeft : Poly {};
struct PolyRight : Poly {};
struct PolyBoth : PolyLeft, PolyRight {};
struct PolyShared : virtual Poly {};
void dynamic(PolyBoth* both, Poly* base) {
  (void)dynamic_cast<Poly*>(both);  // error
  (void)dynamic_cast<PolyBoth*>(base);
  (void)dynamic_cast<PolyShared*>(base);
  (void)dynamic_cast<PolyLeft*>(both);
}
template <class T> Base* of(T* p) { return static_cast<Base*>(p); }
