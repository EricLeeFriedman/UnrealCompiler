; Slots of inlined functions share a place, in a function with a branch whose condition the generator knows (undef is
; zero to it) and the optimizer leaves: the block it never goes to has no code, and no place in the order of the blocks.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

define internal void @fill(ptr %p, i32 %n) noinline {
  br label %loop
loop:
  %i = phi i64 [ 0, %0 ], [ %next, %loop ]
  %at = getelementptr inbounds i32, ptr %p, i64 %i
  %k = trunc i64 %i to i32
  %v = add i32 %k, %n
  store volatile i32 %v, ptr %at, align 4
  %next = add i64 %i, 1
  %done = icmp eq i64 %next, 16
  br i1 %done, label %out, label %loop
out:
  ret void
}

define internal i32 @one(i32 %n) alwaysinline {
  %s = alloca [16 x i32], align 16
  call void @fill(ptr %s, i32 %n)
  %at = getelementptr inbounds i32, ptr %s, i64 3
  %v = load volatile i32, ptr %at, align 4
  ret i32 %v
}

define internal i32 @other(i32 %n) alwaysinline {
  %s = alloca [16 x i32], align 16
  %t = alloca [16 x i32], align 16
  call void @fill(ptr %s, i32 %n)
  %known = icmp eq i32 undef, 5
  br i1 %known, label %never, label %go
never:
  call void @fill(ptr %t, i32 1)
  call void @fill(ptr %s, i32 2)
  br label %go
go:
  %at = getelementptr inbounds i32, ptr %s, i64 4
  %v = load volatile i32, ptr %at, align 4
  ret i32 %v
}

define internal i32 @both(i32 %n) noinline {
  %a = call i32 @one(i32 %n)
  %b = call i32 @other(i32 %a)
  %c = call i32 @one(i32 %b)
  %d = call i32 @other(i32 %c)
  ret i32 %d
}

define dso_local i32 @main() {
  %r = call i32 @both(i32 10)
  %bad = icmp ne i32 %r, 24
  %code = zext i1 %bad to i32
  ret i32 %code
}
