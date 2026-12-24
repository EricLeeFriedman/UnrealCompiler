; Three copies of one function, each with a slot of 48 bytes of which one is in use at a time: one place in the frame. The slot
; of the function around them is in use all the while, and has its own. In a loop, each round begins anew.
; count 5: = alloca
; bytes 1: 4881ecb8000000
target triple = "x86_64-pc-windows-msvc"
define internal void @fill(ptr %p, i32 %by) noinline {
  br label %loop
loop:
  %i = phi i64 [ 0, %0 ], [ %i1, %loop ]
  %at = getelementptr i32, ptr %p, i64 %i
  %n = trunc i64 %i to i32
  %v = add i32 %n, %by
  store volatile i32 %v, ptr %at
  %i1 = add i64 %i, 1
  %more = icmp ult i64 %i1, 12
  br i1 %more, label %loop, label %out
out:
  ret void
}
define internal i32 @sum(ptr %p) noinline {
  br label %loop
loop:
  %i = phi i64 [ 0, %0 ], [ %i1, %loop ]
  %s = phi i32 [ 0, %0 ], [ %s1, %loop ]
  %at = getelementptr i32, ptr %p, i64 %i
  %v = load volatile i32, ptr %at
  %s1 = add i32 %s, %v
  %i1 = add i64 %i, 1
  %more = icmp ult i64 %i1, 12
  br i1 %more, label %loop, label %out
out:
  ret i32 %s1
}
define internal i32 @one(i32 %by) alwaysinline {
  %s = alloca [12 x i32], align 4
  call void @fill(ptr %s, i32 %by)
  %r = call i32 @sum(ptr %s)
  ret i32 %r
}
define internal i32 @around(i32 %by) alwaysinline {
  %s = alloca [12 x i32], align 4
  call void @fill(ptr %s, i32 %by)
  %a = call i32 @one(i32 1)
  %b = call i32 @one(i32 2)
  %r = call i32 @sum(ptr %s)
  %c = add i32 %a, %b
  %d = add i32 %c, %r
  ret i32 %d
}
define i32 @main() {
  %t = alloca [12 x i32], align 4
  call void @fill(ptr %t, i32 3)
  br label %loop
loop:
  %i = phi i32 [ 0, %0 ], [ %i1, %loop ]
  %s = phi i32 [ 0, %0 ], [ %s2, %loop ]
  %a = call i32 @around(i32 %i)
  %b = call i32 @one(i32 %i)
  %s1 = add i32 %s, %a
  %s2 = add i32 %s1, %b
  %i1 = add i32 %i, 1
  %more = icmp ult i32 %i1, 20
  br i1 %more, label %loop, label %out
out:
  %k = call i32 @sum(ptr %t)
  %r = add i32 %k, %s2
  %d = sub i32 %r, 10662
  ret i32 %d
}
