// flags: -Wdangling
namespace std { template<class T> struct rr{using type=T;}; template<class T> struct rr<T&>{using type=T;}; template<class T> constexpr typename rr<T>::type&& move(T&& t) noexcept { return static_cast<typename rr<T>::type&&>(t);} }
struct FString { int d; FString(); FString(const char*); ~FString(); const char* operator*() const [[clang::lifetimebound]]; const char& operator[](int) const [[clang::lifetimebound]]; FString& self() [[clang::lifetimebound]]; const char* raw() const; static FString Printf(const char*); static const char* S() ; int* data() [[clang::lifetimebound]] { return &d; } };
struct V { int a[3]; int x; int* begin() [[clang::lifetimebound]]; V(); }; V mv(); FString mk(); FString& ref(); const char* use(const char*);
template<class T> struct TA { T* d; const T& operator[](int) const [[clang::lifetimebound]]; T* GetData() [[clang::lifetimebound]]; int Num() const; TA(); ~TA(); }; TA<int> ma(); TA<int*> mpp();
struct H { const char* p; FString s; FString get() const; const FString& getr() const; };
H mh();
void f(bool b, FString& s, H h, H* ph) {
  const char* a = *mk(); // error
  const char* a2 = *FString("x"); // error
  const char* a3 = *FString::Printf("y"); // error
  const char& a4 = mk()[0]; // error
  FString& a5 = mk().self(); // error
  int* a6 = mk().data(); // error
  const char* a7 = b ? *mk() : "z"; // error
  a = *mk(); // error
  const char* a8 = *h.get(); // error
  const char* a9 = *std::move(mk());  // error
  int* v1 = mv().begin(); // error
  const int& t1 = ma()[0]; // error
  int* t2 = ma().GetData(); // error
  const char* ok1 = *s; const char* ok2 = *ref(); const char* ok3 = mk().raw(); const char* ok4 = FString::S(); const char* ok5 = *h.getr(); const char* ok6 = *ph->s;
  char ok7 = mk()[0]; FString ok8 = mk().self(); int ok9 = *mk().data(); const char* ok10 = use(*mk()); int ok11 = ma()[0]; const char* ok12 = *h.s; 
  const FString& ok13 = mk(); const char& ok14 = s[0]; const int ok15 = *mv().begin(); auto ok16 = mk(); auto&& ok17 = mk(); int*& ok18 = *mpp().GetData(); int* ok19 = mpp()[0];  // error
  use(*mk()); use(a = *FString()); // error
  auto a10 = *mk(); // error
  auto* a11 = *mk(); // error
  if (const char* c = *mk()) {} // error
}
struct T { int x; int a[3]; }; T mt(); struct R { int* p; };
int* gp = mt().a; // error
void arrays(bool b, int v, int* p, R r) {
  int* p1 = mt().a; // error
  int* p2 = mt().a + 1; // error
  p = mt().a; // error
  r.p = b ? mt().a : &v; // error
  int ok = mt().a[1]; const int& ok2 = mt().x; int (&&ok3)[3] = mt().a;
}
