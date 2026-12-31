// flags: -Wfloat-conversion -Wimplicit-float-conversion
// Floating values put in a smaller floating type or an integer, and those that lose nothing.
float narrowed(double d) { return d; }  // error
int cut(double d) { return d; }  // error
double same_here(long double d) { return d; }  // ("long double" is a "double")
float held() { return 0.5; }
float not_held() { return 0.1; }  // error
float infinite() { return 1.0 / 0.0; }
float over_zero(double d) { return d / 0.0; }  // error
void added(float& a, double d) {
    a += d;  // error
    a += 1.0f;
}
float written(double d) { return static_cast<float>(d); }
