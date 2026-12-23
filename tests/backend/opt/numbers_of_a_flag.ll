; A flag that is set on two ways and then widened, compared and negated is the number that comes of it.
; gone: icmp ne|zext|sext|urem|srem
target triple = "x86_64-pc-windows-msvc"

define i32 @log2_or_zero(i32 %x) noinline {
entry:
  %none = icmp eq i32 %x, 0
  br i1 %none, label %join, label %some
some:
  %z = call i32 @llvm.ctlz.i32(i32 %x, i1 true)
  %at = sub i32 31, %z
  br label %join
join:
  %there = phi i8 [ 0, %entry ], [ 1, %some ]
  %n = phi i32 [ 99, %entry ], [ %at, %some ]
  %w = zext i8 %there to i32
  %c = icmp ne i32 %w, 0
  %s = sext i1 %c to i32
  %r = and i32 %n, %s
  ret i32 %r
}
; The quotient and the rest of one division: one multiplication for the two.
define i64 @digits(i64 %x) noinline {
  %rest = urem i64 %x, 10
  %all = udiv i64 %x, 10
  %a = mul i64 %rest, 1000
  %b = add i64 %a, %all
  ret i64 %b
}
define i32 @signed_rest(i32 %x) noinline {
  %rest = srem i32 %x, -7
  ret i32 %rest
}
declare i32 @llvm.ctlz.i32(i32, i1)
define i32 @main() {
  %a = call i32 @log2_or_zero(i32 0)
  %b = call i32 @log2_or_zero(i32 5000)
  %c = call i64 @digits(i64 1234567)
  %d = call i32 @signed_rest(i32 -100)
  %e = call i32 @signed_rest(i32 100)
  %x1 = icmp eq i32 %a, 0
  %x2 = icmp eq i32 %b, 12
  %x3 = icmp eq i64 %c, 130456
  %x4 = icmp eq i32 %d, -2
  %x5 = icmp eq i32 %e, 2
  %y1 = and i1 %x1, %x2
  %y2 = and i1 %x3, %x4
  %y3 = and i1 %y1, %y2
  %y4 = and i1 %y3, %x5
  %r = select i1 %y4, i32 0, i32 1
  ret i32 %r
}
