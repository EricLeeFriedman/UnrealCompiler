// Jumps out of or into what they may not, and case values that are no integer.
void floating_case(int x) { switch (x) { case 1.5: break; } } // error
void string_case(int x) { switch (x) { case "a": break; } } // error
void negative_case(unsigned x) { switch (x) { case -1: break; } } // error
void out_of_lambda() { L: auto l = [] { goto L; }; } // error
void case_in_lambda(int x) { switch (x) { case 0: { auto l = [] { case 1: ; }; } } } // error
void into_constexpr_if() { goto L; if constexpr (true) { L: ; } } // error
void into_else() { goto L; if constexpr (false) {} else { L: ; } } // error
void between_branches() { if constexpr (true) { goto L; } else { L: ; } } // error
void into_consteval() { goto L; if consteval { L: ; } } // error
void case_in_constexpr_if(int x) { switch (x) { case 1: if constexpr (true) { case 2: ; } } } // error
enum E : unsigned { A, B };
void valid(int x, unsigned c, unsigned short h, E e) {
    switch (x) { case -1: case 'a': break; }
    switch (c) { case 1: case 0xffffffff: case 'b': break; }
    switch (h) { case -1: break; }
    switch (e) { case A: case B: break; }
    if constexpr (true) { goto M; M: ; }
N:  if constexpr (true) { goto N; }
    if (x) { O: ; } goto O;
    if constexpr (true) { switch (x) { case 1: break; } }
    auto l = [x] { switch (x) { case 1: break; default: return 1; } for (;;) { if (x) break; continue; } P: if (x) goto P; return 0; };
}
