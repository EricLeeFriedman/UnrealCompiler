; Two stores next to each other, one of which writes what the first instruction of the function reads: they are not two
; constants. The exit status is the check that failed.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

@list = internal global ptr @node, align 8
@node = internal global [2 x i64] [i64 5, i64 6], align 8

define internal void @clear() noinline {
  %p = load ptr, ptr @list, align 8
  store ptr %p, ptr %p, align 8
  %count = getelementptr i8, ptr %p, i64 8
  store i64 0, ptr %count, align 8
  ret void
}

define i32 @main() {
  call void @clear()
  %a = load volatile ptr, ptr @node, align 8
  %a.ok = icmp eq ptr %a, @node
  br i1 %a.ok, label %second, label %bad1
second:
  %b = load volatile i64, ptr getelementptr (i8, ptr @node, i64 8), align 8
  %b.ok = icmp eq i64 %b, 0
  br i1 %b.ok, label %good, label %bad2
good:
  ret i32 0
bad1:
  ret i32 1
bad2:
  ret i32 2
}
