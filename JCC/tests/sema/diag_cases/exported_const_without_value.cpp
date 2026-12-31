__declspec(dllexport) int const j;                                  // error
typedef const int CInt;
__declspec(dllexport) CInt k;                                       // error
extern __declspec(dllimport) const int m;
__declspec(selectany) extern const int n;
__declspec(dllexport) extern const int o;
__declspec(dllexport) int plain;
