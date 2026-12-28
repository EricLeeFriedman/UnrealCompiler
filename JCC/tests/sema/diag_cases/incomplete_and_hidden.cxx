struct UThing;
struct FString { FString(const wchar_t*); };
void TakeValue(UThing);
void TakeRef(UThing&);
struct FHolder { void Take(UThing); };
struct FHidden { private: int Value; };
struct FBase { private: FBase(); };
struct FDerived : FBase {};
struct FOpen { private: FOpen(); friend struct FFriend; };
struct FFriend : FOpen {};
class FWrites { FWrites(); public: FWrites(int); };
struct FWritten : FWrites { FWritten() : FWrites(1) {} };
void Run(UThing* Ptr, FHolder& Holder) {
    TakeValue(*Ptr);  // error
    Holder.Take(*Ptr);  // error
    TakeRef(*Ptr);
    int Size = sizeof(*Ptr);  // error
    FHidden A{1};  // error
    FHidden B{};
    FDerived* C = new FDerived;  // error
    FFriend* D = new FFriend;
    FWritten* E = new FWritten;
    const char* F = "a" + "b";  // error
    const char* G = "abc" + 1;
}
