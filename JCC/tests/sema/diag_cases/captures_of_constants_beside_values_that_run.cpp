// A const number whose value is known when compiled needs no capture, whatever stands beside or in its initializer.
int beside(int x) { const int a = 1, b = x; auto l = [] { return a; }; return l() + b; }
int size(int x, int* p) { const int a = sizeof x, b = sizeof *p + 1; auto l = [] { return a + b; }; return l(); }
int unread(int x) { const int a = true ? 3 : x; const bool b = false && x; auto l = [] { return a + b; }; return l(); }
int runs(int x) { const int a = x + 1; auto l = [] { return a; }; return l(); } // error
