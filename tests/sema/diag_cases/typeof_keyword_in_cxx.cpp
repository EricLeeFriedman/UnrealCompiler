// GNU's "typeof" without underscores, and with its operand not in parentheses, in C++.
int g = 5;
typeof(g) a = 1;
typeof g b = 2;
const typeof(g)& r = g;
int h(typeof g c) { return c + a + b + r; }
int bad() { return undeclared_name; } // error
