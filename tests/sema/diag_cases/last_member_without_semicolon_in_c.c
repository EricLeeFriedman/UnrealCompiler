// Valid C: clang takes the last member of a struct or union without its ";" with a warning.
union { int large_bitfield: 31; char c } u2;
struct T { int a; char b } t;
