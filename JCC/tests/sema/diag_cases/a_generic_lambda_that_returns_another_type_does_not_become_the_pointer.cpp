// A generic lambda becomes a pointer to a function only where its call for those parameters returns that pointer's return type.
bool b;
int fits() {
  auto f = b ? [](auto x) { return x + 1; } : [](int) { return 7; };
  auto g = b ? [](int) { return 2.0; } : [](auto x) { return x * 1.5; };
  return f(1) + (int)g(3);
}
int not_fitting() {
  auto f = b ? [](auto) { return 1.0; } : [](int) { return 7; }; // error
  return 0;
}
