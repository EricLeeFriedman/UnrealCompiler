; Bits taken from a number that has them all are changed, not kept back: "all & ~some" is "all ^ some" there, and only there.
target triple = "x86_64-pc-windows-msvc"

define i64 @from_either(i64 %x, i64 %y, i64 %m) noinline {
  %all = or i64 %x, %y
  %some = and i64 %m, %x
  %not = xor i64 %some, -1
  %r = and i64 %all, %not
  ret i64 %r
}
define i32 @from_one(i32 %x, i32 %m) noinline {
  %some = and i32 %x, %m
  %not = xor i32 %some, -1
  %r = and i32 %not, %x
  ret i32 %r
}
define i8 @itself(i8 %x, i8 %y) noinline {
  %all = or i8 %x, %y
  %not = xor i8 %y, -1
  %r = and i8 %all, %not
  ret i8 %r
}
; Some of `some` may not be in `all`.
define i32 @from_others(i32 %x, i32 %y, i32 %m) noinline {
  %all = or i32 %x, 1
  %some = and i32 %y, %m
  %not = xor i32 %some, -1
  %r = and i32 %all, %not
  ret i32 %r
}
define i1 @flags(i1 %x, i1 %y) noinline {
  %some = and i1 %x, %y
  %not = xor i1 %some, true
  %r = and i1 %x, %not
  ret i1 %r
}

define i32 @main() {
  %a = call i64 @from_either(i64 240, i64 15, i64 51)
  %a.wrong = icmp ne i64 %a, 207
  %b = call i32 @from_one(i32 255, i32 -16)
  %b.wrong = icmp ne i32 %b, 15
  %c = call i8 @itself(i8 -1, i8 9)
  %c.wrong = icmp ne i8 %c, -10
  %d = call i32 @from_others(i32 4, i32 7, i32 6)
  %d.wrong = icmp ne i32 %d, 1
  %e = call i1 @flags(i1 true, i1 false)
  %e.wrong = xor i1 %e, true
  %f = call i1 @flags(i1 true, i1 true)
  %1 = or i1 %a.wrong, %b.wrong
  %2 = or i1 %1, %c.wrong
  %3 = or i1 %2, %d.wrong
  %4 = or i1 %3, %e.wrong
  %5 = or i1 %4, %f
  %r = zext i1 %5 to i32
  ret i32 %r
}
