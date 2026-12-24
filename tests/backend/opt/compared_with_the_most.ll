; No number is less than the least there is or more than the most, and a number that was widened with its sign is compared as it was.
; gone: icmp slt i64 %
; gone: icmp sgt i64 %
; gone: icmp ugt i8 %
; gone: sext
; want: icmp eq i32 %v\d+, -?\d+
target triple = "x86_64-pc-windows-msvc"
define i1 @in_range(i64 %x) noinline {
  %a = icmp slt i64 %x, -9223372036854775808
  %b = icmp sgt i64 %x, 9223372036854775807
  %c = or i1 %a, %b
  ret i1 %c
}
define i1 @byte(i8 %x) noinline {
  %a = icmp ugt i8 %x, -1
  ret i1 %a
}
define i1 @least(i32 %x) noinline {
  %a = icmp sle i32 %x, -2147483648
  ret i1 %a
}
define i1 @not_least(i32 %x) noinline {
  %a = icmp sgt i32 %x, -2147483648
  ret i1 %a
}
define i1 @most(i32 %x) noinline {
  %a = icmp sge i32 %x, 2147483647
  ret i1 %a
}
define i1 @below_most(i16 %x) noinline {
  %a = icmp ult i16 %x, -1
  ret i1 %a
}
define i1 @widened(i32 %x) noinline {
  %w = sext i32 %x to i64
  %a = icmp slt i64 %w, 40
  ret i1 %a
}
define i1 @never(i32 %x) noinline {
  %w = sext i32 %x to i64
  %a = icmp sgt i64 %w, 2147483648
  ret i1 %a
}
define i1 @always(i8 %x) noinline {
  %w = sext i8 %x to i32
  %a = icmp sge i32 %w, -129
  ret i1 %a
}
define i32 @main() {
  %a0 = call i1 @in_range(i64 -9223372036854775808)
  %a1 = call i1 @byte(i8 -1)
  %a2 = call i1 @least(i32 -2147483648)
  %a3 = call i1 @least(i32 -2147483647)
  %a4 = call i1 @not_least(i32 -2147483648)
  %a5 = call i1 @not_least(i32 5)
  %a6 = call i1 @most(i32 2147483647)
  %a7 = call i1 @most(i32 2147483646)
  %a8 = call i1 @below_most(i16 -1)
  %a9 = call i1 @below_most(i16 -2)
  %b0 = call i1 @widened(i32 -3)
  %b1 = call i1 @widened(i32 40)
  %b2 = call i1 @never(i32 2147483647)
  %b3 = call i1 @always(i8 -128)
  %z0 = zext i1 %a0 to i32
  %z1 = zext i1 %a1 to i32
  %z2 = zext i1 %a2 to i32
  %z3 = zext i1 %a3 to i32
  %z4 = zext i1 %a4 to i32
  %z5 = zext i1 %a5 to i32
  %z6 = zext i1 %a6 to i32
  %z7 = zext i1 %a7 to i32
  %z8 = zext i1 %a8 to i32
  %z9 = zext i1 %a9 to i32
  %y0 = zext i1 %b0 to i32
  %y1 = zext i1 %b1 to i32
  %y2 = zext i1 %b2 to i32
  %y3 = zext i1 %b3 to i32
  %s1 = shl i32 %z1, 1
  %s2 = shl i32 %z2, 2
  %s3 = shl i32 %z3, 3
  %s4 = shl i32 %z4, 4
  %s5 = shl i32 %z5, 5
  %s6 = shl i32 %z6, 6
  %s7 = shl i32 %z7, 7
  %s8 = shl i32 %z8, 8
  %s9 = shl i32 %z9, 9
  %t0 = shl i32 %y0, 10
  %t1 = shl i32 %y1, 11
  %t2 = shl i32 %y2, 12
  %t3 = shl i32 %y3, 13
  %o1 = or i32 %z0, %s1
  %o2 = or i32 %o1, %s2
  %o3 = or i32 %o2, %s3
  %o4 = or i32 %o3, %s4
  %o5 = or i32 %o4, %s5
  %o6 = or i32 %o5, %s6
  %o7 = or i32 %o6, %s7
  %o8 = or i32 %o7, %s8
  %o9 = or i32 %o8, %s9
  %p0 = or i32 %o9, %t0
  %p1 = or i32 %p0, %t1
  %p2 = or i32 %p1, %t2
  %p3 = or i32 %p2, %t3
  %good = icmp eq i32 %p3, 9828
  %r = select i1 %good, i32 0, i32 1
  ret i32 %r
}
