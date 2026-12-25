; A constant that is shifted right by a variable has no bits above its own width: as an i57, -1 is 57 ones.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define i64 @ones(i57 %by) noinline {
  %r = lshr i57 -1, %by
  %e = zext i57 %r to i64
  ret i64 %e
}

define i64 @with_its_sign(i57 %by) noinline {
  %r = ashr i57 -64, %by
  %e = sext i57 %r to i64
  ret i64 %e
}

define i32 @ones_of_32(i32 %by) noinline {
  %r = lshr i32 -1, %by
  ret i32 %r
}

define i64 @ones_of_40(i40 %by) noinline {
  %r = lshr i40 -2, %by
  %e = zext i40 %r to i64
  ret i64 %e
}

define i64 @ones_of_63(i63 %by) noinline {
  %r = lshr i63 -1, %by
  %e = zext i63 %r to i64
  ret i64 %e
}

define i32 @main() {
  %a = call i64 @ones(i57 50)
  %b = call i64 @with_its_sign(i57 4)
  %c = call i32 @ones_of_32(i32 28)
  %d = call i64 @ones_of_40(i40 36)
  %f = call i64 @ones_of_63(i63 60)
  %a1 = xor i64 %a, 127
  %b1 = xor i64 %b, -4
  %c1 = xor i32 %c, 15
  %d1 = xor i64 %d, 15
  %f1 = xor i64 %f, 7
  %c2 = zext i32 %c1 to i64
  %r1 = or i64 %a1, %b1
  %r2 = or i64 %c2, %d1
  %r3 = or i64 %r1, %r2
  %r4 = or i64 %r3, %f1
  %n = icmp ne i64 %r4, 0
  %r = zext i1 %n to i32
  ret i32 %r
}
