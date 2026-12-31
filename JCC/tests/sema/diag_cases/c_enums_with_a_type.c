enum us : unsigned short { us_max = 65535,
  us_over, };                                                       // error
enum E1 : short;
enum E1 : short { m11 };
enum E2 : short;
enum E2 : long { m21 };                                             // error
enum E3 { m31 };
enum E3 : int;                                                      // error
enum E4 : unsigned long long { m41 = 18446744073709551615ull,
  m42 };                                                            // error
enum us2 : unsigned short { c = 65535, d = c + 1 };
struct bits { enum us2 : 3; enum us2 e : 4; };
