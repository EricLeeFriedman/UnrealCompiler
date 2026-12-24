; -1 - n is ~n, and -~n is n + 1. (~-n and -(n ^ 1) stay.)
; count 2: = xor i32 %v\d+, -1
; count 1: = xor i64 %v\d+, -1
; count 2: = sub i32 0, %v
; count 1: = add i32 %v\d+, 1$
target triple = "x86_64-pc-windows-msvc"

define i32 @from_all_ones(i32 %n) noinline {
  %r = sub i32 -1, %n
  ret i32 %r
}
define i64 @wide(i64 %n) noinline {
  %r = sub nuw i64 -1, %n
  ret i64 %r
}
define i32 @one_more(i32 %n) noinline {
  %a = sub i32 -1, %n
  %r = sub i32 0, %a
  ret i32 %r
}
define i32 @one_less(i32 %n) noinline {
  %a = sub i32 0, %n
  %r = xor i32 %a, -1
  ret i32 %r
}
define i32 @other_bits(i32 %n) noinline {
  %a = xor i32 %n, 1
  %r = sub i32 0, %a
  ret i32 %r
}
define i1 @bit(i1 %n) noinline {
  %r = sub i1 true, %n
  ret i1 %r
}

define i32 @main() {
  %a = call i32 @from_all_ones(i32 5)
  %b = call i64 @wide(i64 -5)
  %c = call i32 @one_more(i32 41)
  %d = call i32 @one_less(i32 41)
  %e = call i32 @other_bits(i32 6)
  %f = call i1 @bit(i1 true)
  %g = call i1 @bit(i1 false)
  %a1 = icmp eq i32 %a, -6
  %b1 = icmp eq i64 %b, 4
  %c1 = icmp eq i32 %c, 42
  %d1 = icmp eq i32 %d, 40
  %e1 = icmp eq i32 %e, -7
  %x1 = and i1 %a1, %b1
  %x2 = and i1 %c1, %d1
  %x3 = and i1 %e1, %g
  %x4 = and i1 %x1, %x2
  %x5 = and i1 %x3, %x4
  %f1 = xor i1 %f, true
  %x6 = and i1 %x5, %f1
  %r = select i1 %x6, i32 0, i32 1
  ret i32 %r
}
