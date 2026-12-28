int v;
int& const a = v; // error
int& volatile b = v; // error
typedef int& R;
const R c = v;
int* const p = &v;
int* const& d = p;
