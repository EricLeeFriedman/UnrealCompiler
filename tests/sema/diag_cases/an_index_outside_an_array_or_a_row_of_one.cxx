// Constants that read past the end of an array, or of a row of an array of arrays.
constexpr int one[3] = {1, 2, 3};
constexpr int rows[2][3] = {{1, 2, 3}, {4, 5, 6}};
struct Object { int m[2][3]; int k; };
constexpr Object object{{{1, 2, 3}, {4, 5, 6}}, 7};
constexpr const int (&row)[3] = rows[0];
constexpr const int (*second)[3] = rows + 1;
constexpr int a = one[2];
constexpr int b = one[3]; // error
constexpr int c = rows[0][3]; // error
constexpr int d = rows[0][2];
constexpr int e = rows[2][0]; // error
constexpr int f = rows[1][-1]; // error
constexpr int g = row[3]; // error
constexpr int h = row[2];
constexpr int i = object.m[0][3]; // error
constexpr int j = object.m[1][2];
constexpr int k = (*second)[2] + second[-1][0];
constexpr int l = (*second)[-1]; // error
constexpr int m = second[0][3]; // error
int held[rows[1][2]];
