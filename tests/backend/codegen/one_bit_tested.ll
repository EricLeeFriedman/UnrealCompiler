; Whether a bit is set whose number is known only then is one instruction, `bt`, however it is asked.
; bytes 3: 0fa3
; bytes 1: 410fa3
; (Nor is the number cut to what fits: `and edx, 31`.)
; bytes 0: 83e21f
target triple = "x86_64-pc-windows-msvc"
@words = global [2 x i32] [i32 5, i32 -2147483648]
define i32 @shifted_one(i32 %x, i32 %n) noinline {
  %bit = shl i32 1, %n
  %some = and i32 %bit, %x
  %c = icmp eq i32 %some, 0
  br i1 %c, label %a, label %b
a:
  ret i32 10
b:
  ret i32 20
}
define i32 @shifted_down(i64 %x, i64 %n) noinline {
  %down = lshr i64 %x, %n
  %bit = and i64 %down, 1
  %c = icmp ne i64 %bit, 0
  %r = select i1 %c, i32 3, i32 4
  ret i32 %r
}
define i32 @in_memory(ptr %p, i32 %n) noinline {
  %word = lshr i32 %n, 5
  %at = and i32 %n, 31
  %w = zext i32 %word to i64
  %q = getelementptr i32, ptr %p, i64 %w
  %x = load i32, ptr %q
  %bit = shl i32 1, %at
  %some = and i32 %x, %bit
  %c = icmp ne i32 %some, 0
  br i1 %c, label %a, label %b
a:
  ret i32 1
b:
  ret i32 0
}
define i32 @kept(i32 %x, i32 %n) noinline {
  %bit = shl i32 1, %n
  %some = and i32 %bit, %x
  %c = icmp eq i32 %some, 0
  %r = select i1 %c, i32 7, i32 %bit
  ret i32 %r
}
define i32 @main() {
  %r0 = call i32 @shifted_one(i32 8, i32 3)
  %r1 = call i32 @shifted_one(i32 8, i32 2)
  %r2 = call i32 @shifted_down(i64 1099511627776, i64 40)
  %r3 = call i32 @shifted_down(i64 1099511627776, i64 41)
  %r4 = call i32 @in_memory(ptr @words, i32 63)
  %r5 = call i32 @in_memory(ptr @words, i32 1)
  %r6 = call i32 @kept(i32 8, i32 3)
  %r7 = call i32 @kept(i32 8, i32 5)
  %s1 = shl i32 %r1, 5
  %s2 = shl i32 %r2, 10
  %s3 = shl i32 %r3, 13
  %s4 = shl i32 %r4, 16
  %s5 = shl i32 %r5, 17
  %s6 = shl i32 %r6, 18
  %s7 = shl i32 %r7, 22
  %t1 = add i32 %r0, %s1
  %t2 = add i32 %t1, %s2
  %t3 = add i32 %t2, %s3
  %t4 = add i32 %t3, %s4
  %t5 = add i32 %t4, %s5
  %t6 = add i32 %t5, %s6
  %t7 = add i32 %t6, %s7
  %ok = icmp eq i32 %t7, 31558996
  %e = select i1 %ok, i32 0, i32 1
  ret i32 %e
}
