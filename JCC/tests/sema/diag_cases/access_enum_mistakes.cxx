// Operators an enumeration does not have, enumerator values, and private names used from outside.
enum class EMode { Off, On };
enum ELegacy { LegacyOff };
enum class EFlags { A = 1 };
EFlags operator~(EFlags);
EFlags operator-(EFlags);
EFlags& operator++(EFlags&);
void Operators() {
    EMode M = EMode::Off;
    ++M; // error
    --M; // error
    auto A = -EMode::Off; // error
    auto B = ~EMode::Off; // error
    auto C = +EMode::Off; // error
    ELegacy L = LegacyOff;
    ++L; // error
    int D = -LegacyOff + ~LegacyOff + +LegacyOff;
    bool E = !LegacyOff;
    EFlags F = EFlags::A;
    ++F;
    F = ~F;
    F = -F;
}
enum class EFloat { a = 1.5 }; // error
enum class EByte : unsigned char { a = 300 }; // error
enum class EByteFits : unsigned char { a = 0, b = 255 };
enum EPlain { Big = 0x7FFFFFFF, Negative = -1 };

class COwner {
    struct FHidden { int v; };
    typedef int HiddenInt;
public:
    struct FShown { int v; };
    typedef int ShownInt;
    FHidden Get();
    void Use(HiddenInt Value) { FHidden H; HiddenInt I = Value; }
    COwner();
private:
    COwner(const COwner&);
    void Copy(COwner& Other) { COwner Mine = Other; }
};
struct FDerived : COwner {
    FHidden Member; // error
    HiddenInt Count; // error
    FShown Shown;
    ShownInt Number;
    void F() {
        FHidden H; // error
        FShown S;
        ShownInt N = 0;
    }
};
template<class T> struct TDerived : COwner {
    FShown Shown;
    void F() { FShown S; ShownInt N = 0; }
};
template struct TDerived<int>;
template<class T> struct TUnused : COwner {
    ShownInt Number;
};
void Copies() {
    COwner A;
    COwner B = A; // error
    COwner& R = A;
}
class CNest {
    struct FTimer {};
    struct FFrame { FTimer* Timers; FTimer One; void F() { FTimer T; } };
    struct FOuter { struct FDeep { FTimer T; }; };
};
struct FSameBase { struct FData { int v; }; public: int x; };
class CHidden {
    struct FData { int v; };
    typedef int FDone;
public:
    int y;
};
struct FSameName : CHidden {
    mutable struct FData { int v; } Data;
    int FDone;
    void F(int Value) { int Local = FDone + Value; }
};

// Operators that a using-directive or a declaration inside the function brings in are found from there.
enum class EBrought : unsigned char { a };
namespace NBrought {
EBrought operator~(EBrought);
EBrought operator-(EBrought);
EBrought& operator++(EBrought&);
bool operator!(EBrought);
}
EBrought inverted(EBrought e) { using namespace NBrought; return ~e; }
EBrought negated(EBrought e) { using NBrought::operator-; return -e; }
bool stepped(EBrought e) { using namespace NBrought; ++e; return !e; }
EBrought declared(EBrought e) { EBrought operator~(EBrought); return ~e; }
EBrought left(EBrought e) { { using namespace NBrought; } return ~e; }  // error
EBrought before(EBrought e) { return ~e; } // error
enum class ENext : unsigned char { a = 254, b, c }; // error
enum class ENextFits : unsigned char { a = 254, b, c = 0, d };
enum class EOther { x };
enum class ETaken { y = EOther::x }; // error
enum class ECast { y = static_cast<int>(EOther::x), z = y };
