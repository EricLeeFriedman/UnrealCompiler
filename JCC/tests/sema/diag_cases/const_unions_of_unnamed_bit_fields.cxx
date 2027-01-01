// A const object needs no value where its class has no member: a bit-field with no name is none.
union U { int : 3; };
union V { int : 3; int : 0; };
struct W { U a; };
struct S { int : 3; };
const U u;
const V v;
const W w;
const S s;
union X { int : 3; int x; };
const X x;  // error
struct Y { X a; };
const Y y;  // error
union Z { int : 3; int x = 2; };
const Z z;
