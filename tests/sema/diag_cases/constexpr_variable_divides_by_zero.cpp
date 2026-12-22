// A constexpr variable whose value divides by the literal zero is an error, in whole numbers and floating ones.
const bool plain1 = (1.0 / 0.0 == 2.0);
const int plain2 = 1 / 0;

constexpr int fine1 = 4 / 2;
constexpr int fine2 = 0 && (1 / 0);
constexpr int fine3 = sizeof(1 / 0);
constexpr double fine4 = 1.0 / 0.5;
constexpr int fine5 = 0 / 3;
constexpr int fine6 = 1 / 0x1;

constexpr bool bad1 = (1.0 / 0.0 == 2.0);  // error
constexpr int bad2(7 % 0);                 // error
constexpr int bad3 = (int)(3 / 0u);        // error
constexpr int bad4 = 2 + (5 / 0);          // error
constexpr double bad5 = 1.0 / 0.f;         // error

void function() {
    constexpr int a = 8 / 2;
    constexpr int b = 8 / 0;  // error
}
