// A constructor whose parameter is written with the _Atomic qualifier is a constructor.
struct Z { int z[100]; };
struct S {
    S(_Atomic Z);  // plain-data-ok: the parser is what is tested
    S(const _Atomic int&);  // plain-data-ok: the parser is what is tested
};
S::S(_Atomic Z) {}
S::S(const _Atomic int&) {}
