; A byte or a character that was widened only to be compared is compared as it was, but not with a constant that takes 16 bits.
; count 2: icmp u(?:gt|ge) i16
; count 1: icmp ul(?:t|e) i8
; count 1: icmp [su]gt i32
; count 1: zext i16
target triple = "x86_64-pc-windows-msvc"
define i1 @not_ascii(i16 %c) noinline {
  %w = zext i16 %c to i32
  %r = icmp sgt i32 %w, 127
  ret i1 %r
}
define i1 @in_64_bits(i16 %c) noinline {
  %w = zext i16 %c to i64
  %r = icmp uge i64 %w, 33
  ret i1 %r
}
define i1 @byte(i8 %c) noinline {
  %w = zext i8 %c to i32
  %r = icmp slt i32 %w, 200
  ret i1 %r
}
define i1 @far(i16 %c) noinline {
  %w = zext i16 %c to i32
  %r = icmp sgt i32 %w, 8191
  ret i1 %r
}
define i32 @main() {
  %a = call i1 @not_ascii(i16 -2)
  %b = call i1 @not_ascii(i16 127)
  %c = call i1 @in_64_bits(i16 33)
  %d = call i1 @byte(i8 -57)
  %e = call i1 @byte(i8 -56)
  %f = call i1 @far(i16 -32768)
  %g = call i1 @far(i16 8191)
  %n1 = select i1 %a, i32 1, i32 0
  %n2 = select i1 %b, i32 2, i32 0
  %n3 = select i1 %c, i32 4, i32 0
  %n4 = select i1 %d, i32 8, i32 0
  %n5 = select i1 %e, i32 16, i32 0
  %n6 = select i1 %f, i32 32, i32 0
  %n7 = select i1 %g, i32 64, i32 0
  %s1 = or i32 %n1, %n2
  %s2 = or i32 %s1, %n3
  %s3 = or i32 %s2, %n4
  %s4 = or i32 %s3, %n5
  %s5 = or i32 %s4, %n6
  %s6 = or i32 %s5, %n7
  %r = sub i32 %s6, 45
  ret i32 %r
}
