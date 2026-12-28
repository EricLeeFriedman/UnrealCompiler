// Mistakes in overriding, declaring and calling.
struct UObject { virtual ~UObject(); virtual void Tick(float); virtual UObject* Self(); };
struct AActor : UObject { AActor* Self() override; };
struct FOther {};
struct FBase { virtual UObject* Make(); virtual void Run(); };
struct FBad : FBase {
    FOther* Make() override; // error
    static void Run(); // error
};
struct IThing { virtual void A() = 0; };
struct FThing : IThing {};
struct FGood : IThing { void A() override {} };
template<class T> void MakeOne() { T Value; T(); T{}; }
void UseConcrete() { MakeOne<FGood>(); FGood(); FGood{}; }
void Temporary() { FThing(); } // error
void Braced() { FThing{}; } // error
struct FStatics {
    static int Count;
    void Instance();
    static void Shared();
    static void Bad() { Instance(); } // error
    static void Good(FStatics& S) { Shared(); S.Instance(); }
    static void Later();
};
void FStatics::Later() { Instance(); } // error
enum class EMode { Off, On };
enum class EMode { Other }; // error
void NotScoped(EMode M) { bool B = !M; } // error
enum class EOk { A };
bool operator!(EOk);
bool Negated() { return !EOk::A; }
void Jumps(int K) {
    for (;;) {
        auto L = [] { break; }; // error
        auto C = [] { continue; }; // error
        auto Ok = [](int X) { for (;;) { if (X) break; continue; } };
        break;
    }
}
void Function();
void AssignFunction() { Function = nullptr; } // error
