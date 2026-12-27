// flags: -Wdangling -Wreturn-stack-address
// A reference to an object made from a pointer into a temporary keeps that object, which clang says nothing of: "const FName& name = *(text() + L"x");".
struct FString{ FString(const wchar_t*); ~FString(); const wchar_t* operator*() const [[clang::lifetimebound]]; FString operator+(const wchar_t*) const; };
struct FName{ FName(const wchar_t*); int a,b; };
struct FName2{ template<class C> FName2(const C*, int=0); int a; };
struct T{ FString ToString() const; }; enum EN{A};
const wchar_t* pw();
void use(const FName&);
void f(T t){
  const FName& N=*(t.ToString()+L"C");
  const FName2& N2=*(t.ToString()+L"C");
  const FName& N3=*FString(L"C");
  const FString& S=*(t.ToString()+L"C");
  const wchar_t* W=*(t.ToString()+L"C");  // error
  const wchar_t* const& W2=*(t.ToString()+L"C");  // error
  FName&& N4=*FString(L"C");
  struct H{ const FName& n; }; H h{*FString(L"x")};
}
const FName& g(T t){ return *t.ToString(); }  // error
struct [[gsl::Pointer]] View{ View(const FString&); View(const wchar_t* p [[clang::lifetimebound]]); };
struct Conv{ operator View() const; ~Conv(); };
void f2(T t){ const View& a=t.ToString(); const View& b=*t.ToString(); View c=*t.ToString(); View d=t.ToString(); View&& e=*FString(L"a"); const View& k=Conv(); }  // error
const View& g2(T t){ return *t.ToString(); }  // error
struct Dn:FString{ Dn(); const FString& self() const [[clang::lifetimebound]]; }; void f3(){ const FString& a=Dn().self(); const FString& b=Dn(); }  // error
