; llvm.ucmp and llvm.scmp: -1, 0 or 1. The number has any width of two bits and more, of whatever width the two are.
; (LLVM's -O2 makes them of `(a > b) - (a < b)`, and of what an operator<=> becomes.)
target triple = "x86_64-pc-windows-msvc"
@small = global i8 200
@wide = global i64 -5
@big = global i128 -5
@four = global <4 x i32> <i32 1, i32 -2, i32 3, i32 0>
declare i32 @llvm.ucmp.i32.i64(i64, i64)
declare i32 @llvm.scmp.i32.i64(i64, i64)
declare i8 @llvm.ucmp.i8.i8(i8, i8)
declare i8 @llvm.scmp.i8.i8(i8, i8)
declare i64 @llvm.scmp.i64.i128(i128, i128)
declare i2 @llvm.ucmp.i2.i32(i32, i32)
declare <4 x i32> @llvm.scmp.v4i32.v4i32(<4 x i32>, <4 x i32>)
declare <4 x i8> @llvm.ucmp.v4i8.v4i32(<4 x i32>, <4 x i32>)
declare i32 @llvm.vector.reduce.add.v4i32(<4 x i32>)
define internal i32 @check(i32 %is, i32 %want) noinline {
  %d = icmp ne i32 %is, %want
  %r = zext i1 %d to i32
  ret i32 %r
}
define internal i32 @numbers(i64 %a, i64 %b, i32 %u, i32 %s) noinline {
  %x = call i32 @llvm.ucmp.i32.i64(i64 %a, i64 %b)
  %y = tail call noundef range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64 noundef %a, i64 noundef %b)
  %1 = call i32 @check(i32 %x, i32 %u)
  %2 = call i32 @check(i32 %y, i32 %s)
  %r = add i32 %1, %2
  ret i32 %r
}
; The operand is read before what makes it.
define internal i32 @later(i32 %n) noinline {
  br label %first
second:
  %c = call i32 @llvm.scmp.i32.i64(i64 %w, i64 7)
  ret i32 %c
first:
  %w = sext i32 %n to i64
  br label %second
}
define i32 @main() {
  %w = load volatile i64, ptr @wide
  %n1 = call i32 @numbers(i64 %w, i64 3, i32 1, i32 -1)
  %n2 = call i32 @numbers(i64 3, i64 %w, i32 -1, i32 1)
  %n3 = call i32 @numbers(i64 %w, i64 -5, i32 0, i32 0)
  %b = load volatile i8, ptr @small
  %b1 = call i8 @llvm.ucmp.i8.i8(i8 %b, i8 7)
  %b2 = call i8 @llvm.scmp.i8.i8(i8 %b, i8 7)
  %b3 = sext i8 %b1 to i32
  %b4 = sext i8 %b2 to i32
  %n4 = call i32 @check(i32 %b3, i32 1)
  %n5 = call i32 @check(i32 %b4, i32 -1)
  %g = load volatile i128, ptr @big
  %g1 = call i64 @llvm.scmp.i64.i128(i128 %g, i128 18446744073709551616)
  %g2 = trunc i64 %g1 to i32
  %n6 = call i32 @check(i32 %g2, i32 -1)
  %t = trunc i64 %w to i32
  %t1 = call i2 @llvm.ucmp.i2.i32(i32 9, i32 %t)
  %t2 = sext i2 %t1 to i32
  %n7 = call i32 @check(i32 %t2, i32 -1)
  %v = load volatile <4 x i32>, ptr @four
  %v1 = call <4 x i32> @llvm.scmp.v4i32.v4i32(<4 x i32> %v, <4 x i32> <i32 1, i32 1, i32 1, i32 1>)
  %v2 = mul <4 x i32> %v1, <i32 1, i32 10, i32 100, i32 1000>
  %v3 = call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %v2)
  %n8 = call i32 @check(i32 %v3, i32 -910)
  %u1 = call <4 x i8> @llvm.ucmp.v4i8.v4i32(<4 x i32> %v, <4 x i32> <i32 1, i32 1, i32 1, i32 1>)
  %u2 = sext <4 x i8> %u1 to <4 x i32>
  %u3 = mul <4 x i32> %u2, <i32 1, i32 10, i32 100, i32 1000>
  %u4 = call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %u3)
  %n9 = call i32 @check(i32 %u4, i32 -890)
  %l = call i32 @later(i32 8)
  %n10 = call i32 @check(i32 %l, i32 1)
  %s1 = add i32 %n1, %n2
  %s2 = add i32 %s1, %n3
  %s3 = add i32 %s2, %n4
  %s4 = add i32 %s3, %n5
  %s5 = add i32 %s4, %n6
  %s6 = add i32 %s5, %n7
  %s7 = add i32 %s6, %n8
  %s8 = add i32 %s7, %n9
  %s9 = add i32 %s8, %n10
  ret i32 %s9
}
