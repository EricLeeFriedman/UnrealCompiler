struct FName { FName(const wchar_t*); };
template<class K, class V> struct TMap { void Add(const K&, const V&); };
template<class T> struct TOptional { TOptional(); TOptional(const T&); T* operator->(); };
template<class T> struct TRef { T* Object; };
struct FActor { void Destroy(); };
struct FPlain { FPlain(const int&); };
void Run(TMap<FName, int>& Map, FPlain& Plain) {
    Map.Add(FName(L"a"), 1);
    Map.Add(FName(L"a"), L"b");  // error
    for (int X : Map) {}  // error
    TOptional<int> Number;
    Number = 1;
    Number = L"x";  // error
    TOptional<FActor*> Actor;
    Actor->Destroy();  // error
    TRef<int> A;
    TRef<float> B;
    TRef<int> C = A;
    B = A;  // error
    Plain = 1;
    Plain = L"x";  // error
}
void Free() {
    auto F = [this] {};  // error
}
struct FMember {
    void Go() { auto F = [this] {}; }
};
struct FFail { FFail(); FFail(FFail&&); FFail(const FFail&) = delete; };
template<class T> struct TResult { TResult(FFail); TResult(const T&); };
TResult<int> Try(bool Early) {
    auto First = FFail();
    if (Early) return First;
    FFail Second;
    return (Second);
}
