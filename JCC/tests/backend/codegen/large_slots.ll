; A buffer in a function that is called on a path seldom taken does not become part of each frame of its caller:
; here 2000 frames of 256 KB would be more than any stack.
target triple = "x86_64-pc-windows-msvc"

@seen = global i32 0

define internal i32 @report(i32 %n) {
entry:
  %text = alloca [262144 x i8], align 16
  %at = getelementptr i8, ptr %text, i32 %n
  store volatile i8 7, ptr %at
  %x = load volatile i8, ptr %at
  %r = zext i8 %x to i32
  ret i32 %r
}

; Many small ones together are as bad as one that is large.
define internal i32 @small(i32 %n) {
entry:
  %text = alloca [3000 x i8], align 16
  %at = getelementptr i8, ptr %text, i32 %n
  store volatile i8 3, ptr %at
  %x = load volatile i8, ptr %at
  %r = zext i8 %x to i32
  ret i32 %r
}

define i32 @down(i32 %n) noinline {
entry:
  %last = icmp eq i32 %n, 0
  br i1 %last, label %end, label %more
end:
  %a = call i32 @report(i32 5)
  %s0 = call i32 @small(i32 0)
  %t0 = add i32 %a, %s0
  %s1 = call i32 @small(i32 1)
  %t1 = add i32 %t0, %s1
  %s2 = call i32 @small(i32 2)
  %t2 = add i32 %t1, %s2
  %s3 = call i32 @small(i32 3)
  %t3 = add i32 %t2, %s3
  %s4 = call i32 @small(i32 4)
  %t4 = add i32 %t3, %s4
  %s5 = call i32 @small(i32 5)
  %t5 = add i32 %t4, %s5
  %s6 = call i32 @small(i32 6)
  %t6 = add i32 %t5, %s6
  %s7 = call i32 @small(i32 7)
  %t7 = add i32 %t6, %s7
  %s8 = call i32 @small(i32 8)
  %t8 = add i32 %t7, %s8
  %s9 = call i32 @small(i32 9)
  %t9 = add i32 %t8, %s9
  ret i32 %t9
more:
  %m = sub i32 %n, 1
  %below = call i32 @down(i32 %m)
  %r = add i32 %below, 1
  ret i32 %r
}

define i32 @main() {
  %r = call i32 @down(i32 2000)
  %c = icmp ne i32 %r, 2037
  %s = zext i1 %c to i32
  ret i32 %s
}
