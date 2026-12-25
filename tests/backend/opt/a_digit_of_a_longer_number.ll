; A digit's value is worked out in 32 bits and widened: the letter is widened, and the sum made once. Where the sum could go over an
; end, or below zero without a sign, it stays as it is.
; count 1: sext
; count 2: add nsw i64 %v[0-9]+, -48
; count 1: zext i32 %v[0-9]+ to i64
target triple = "x86_64-pc-windows-msvc"

define i64 @digits(i8 %c, i64 %n) noinline {
  %w = zext i8 %c to i32
  %d = sub nsw i32 %w, 48
  %x = sext i32 %d to i64
  %t = mul i64 %n, 10
  %r = add i64 %t, %x
  ret i64 %r
}
define i64 @plain(i16 %c) noinline {
  %w = zext i16 %c to i32
  %d = sub i32 %w, 48
  %x = sext i32 %d to i64
  %r = xor i64 %x, 1
  ret i64 %r
}
define i64 @over(i16 %c) noinline {
  %w = zext i16 %c to i32
  %d = add i32 %w, 2147480000
  %x = sext i32 %d to i64
  ret i64 %x
}
define i64 @below(i8 %c) noinline {
  %w = zext i8 %c to i32
  %d = add i32 %w, -48
  %x = zext i32 %d to i64
  ret i64 %x
}
define i64 @above(i8 %c) noinline {
  %w = zext i8 %c to i32
  %d = add i32 %w, 48
  %x = zext i32 %d to i64
  ret i64 %x
}

define i32 @main() {
  %a = call i64 @digits(i8 55, i64 12)
  %b = call i64 @digits(i8 0, i64 0)
  %c = call i64 @plain(i16 -1)
  %d = call i64 @over(i16 -1)
  %e = call i64 @below(i8 0)
  %f = call i64 @above(i8 -1)
  %x0 = icmp ne i64 %a, 127
  %x1 = icmp ne i64 %b, -48
  %x2 = icmp ne i64 %c, 65486
  %x3 = icmp ne i64 %d, -2147421761
  %x4 = icmp ne i64 %e, 4294967248
  %x5 = icmp ne i64 %f, 303
  %y0 = or i1 %x0, %x1
  %y1 = or i1 %x2, %x3
  %y2 = or i1 %x4, %x5
  %z0 = or i1 %y0, %y1
  %z = or i1 %z0, %y2
  %r = zext i1 %z to i32
  ret i32 %r
}
