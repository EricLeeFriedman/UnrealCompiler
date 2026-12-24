; A byte or two that are loaded have zeroes above them in the register, so what is widened from them is the same register: with
; the narrow one used too, in a loop, kept over a call, and beside the same with its sign.
; bytes 1: 44390481740f0fb644020180f8ff75f0
target triple = "x86_64-pc-windows-msvc"

@next = global [6 x i8] [i8 0, i8 3, i8 -1, i8 0, i8 1, i8 -1]
@keys = global [5 x i32] [i32 10, i32 20, i32 30, i32 40, i32 50]
@shorts = global [3 x i16] [i16 -2, i16 7, i16 300]
@sum = global i64 0

; The index of `key` in a list that starts at `first`, or -1.
define i32 @find(ptr %keys, ptr %next, i32 %key, i8 %first) noinline {
entry:
  %start = zext i8 %first to i32
  br label %head
head:
  %i = phi i32 [ %start, %entry ], [ %wide, %on ]
  %at = zext i32 %i to i64
  %k = getelementptr i32, ptr %keys, i64 %at
  %v = load i32, ptr %k
  %is = icmp eq i32 %v, %key
  br i1 %is, label %out, label %on
on:
  %n = getelementptr i8, ptr %next, i64 %at
  %n1 = getelementptr i8, ptr %n, i64 1
  %b = load i8, ptr %n1
  %wide = zext i8 %b to i32
  %end = icmp eq i8 %b, -1
  br i1 %end, label %out, label %head
out:
  %r = phi i32 [ %i, %head ], [ -1, %on ]
  ret i32 %r
}

define void @add(i64 %v) noinline {
  %s = load i64, ptr @sum
  %t = add i64 %s, %v
  store i64 %t, ptr @sum
  ret void
}

; Kept over calls, in more registers than there are.
define i64 @kept(ptr %p) noinline {
  %a = load i8, ptr %p
  %p1 = getelementptr i8, ptr %p, i64 1
  %b = load i8, ptr %p1
  %p2 = getelementptr i8, ptr %p, i64 2
  %c = load i8, ptr %p2
  %p3 = getelementptr i8, ptr %p, i64 3
  %d = load i8, ptr %p3
  %p4 = getelementptr i8, ptr %p, i64 4
  %e = load i8, ptr %p4
  %p5 = getelementptr i8, ptr %p, i64 5
  %f = load i8, ptr %p5
  %q = load i16, ptr @shorts
  %q1 = load i16, ptr getelementptr (i16, ptr @shorts, i64 1)
  %q2 = load i16, ptr getelementptr (i16, ptr @shorts, i64 2)
  %aw = zext i8 %a to i64
  %bw = zext i8 %b to i64
  %cw = zext i8 %c to i64
  %dw = zext i8 %d to i64
  %ew = zext i8 %e to i64
  %fw = zext i8 %f to i64
  %qw = zext i16 %q to i64
  %q1w = zext i16 %q1 to i64
  %q2w = zext i16 %q2 to i64
  %cs = sext i8 %c to i64
  %qs = sext i16 %q to i64
  call void @add(i64 %aw)
  call void @add(i64 %bw)
  call void @add(i64 %cw)
  call void @add(i64 %cs)
  call void @add(i64 %dw)
  call void @add(i64 %ew)
  call void @add(i64 %fw)
  call void @add(i64 %qw)
  call void @add(i64 %qs)
  call void @add(i64 %q1w)
  call void @add(i64 %q2w)
  %x1 = add i8 %a, %b
  %x2 = add i8 %x1, %c
  %x3 = add i8 %x2, %d
  %x4 = add i8 %x3, %e
  %x5 = add i8 %x4, %f
  %y1 = add i16 %q, %q1
  %y2 = add i16 %y1, %q2
  %z = zext i8 %x5 to i64
  %zy = zext i16 %y2 to i64
  %s1 = add i64 %z, %zy
  %s2 = add i64 %s1, %aw
  %s3 = add i64 %s2, %bw
  %s4 = add i64 %s3, %cw
  %s5 = add i64 %s4, %dw
  %s6 = add i64 %s5, %ew
  %s7 = add i64 %s6, %fw
  %s8 = add i64 %s7, %qw
  %s9 = add i64 %s8, %q1w
  %sa = add i64 %s9, %q2w
  ret i64 %sa
}

define i32 @main() {
  %a = call i32 @find(ptr @keys, ptr @next, i32 40, i8 0)
  %b = call i32 @find(ptr @keys, ptr @next, i32 50, i8 0)
  %c = call i32 @find(ptr @keys, ptr @next, i32 11, i8 1)
  %a1 = icmp ne i32 %a, 3
  %b1 = icmp ne i32 %b, -1
  %c1 = icmp ne i32 %c, -1
  %k = call i64 @kept(ptr @next)
  %s = load i64, ptr @sum
  %k1 = icmp ne i64 %k, 66662
  %s1 = icmp ne i64 %s, 66352
  %m1 = select i1 %a1, i32 1, i32 0
  %m2 = select i1 %b1, i32 2, i32 %m1
  %m3 = select i1 %c1, i32 4, i32 %m2
  %m4 = select i1 %k1, i32 8, i32 %m3
  %m5 = select i1 %s1, i32 16, i32 %m4
  ret i32 %m5
}
