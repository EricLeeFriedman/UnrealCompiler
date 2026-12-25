; "&a[i] - 56" taken out of a loop: an address before the array, and before the whole frame, kept as "a - 56" until it is used.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@last = global ptr null

define internal i64 @sum(i64 %first, i64 %last) noinline {
entry:
  %a = alloca [4 x i64], align 16
  store i64 1, ptr %a, align 16
  %a1 = getelementptr i8, ptr %a, i64 8
  store i64 20, ptr %a1, align 8
  %a2 = getelementptr i8, ptr %a, i64 16
  store i64 300, ptr %a2, align 16
  %a3 = getelementptr i8, ptr %a, i64 24
  store i64 4000, ptr %a3, align 8
  %before = getelementptr i8, ptr %a, i64 -56
  br label %loop

loop:
  %i = phi i64 [ %first, %entry ], [ %next, %loop ]
  %s = phi i64 [ 0, %entry ], [ %t, %loop ]
  %p = getelementptr i8, ptr %before, i64 %i
  %v = load i64, ptr %p, align 8
  store ptr %p, ptr @last
  %t = add i64 %s, %v
  %next = add i64 %i, 8
  %more = icmp ult i64 %next, %last
  br i1 %more, label %loop, label %done

done:
  ret i64 %t
}

define dso_local i32 @main() {
  %s = call i64 @sum(i64 56, i64 88)
  %ok = icmp eq i64 %s, 4321
  %r = select i1 %ok, i32 0, i32 1
  ret i32 %r
}
