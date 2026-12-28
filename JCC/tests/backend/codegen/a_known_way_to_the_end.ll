; A branch whose condition is known has one way out, and leads to where the program ends. Then there is no other way that could come first.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.40.33811"

declare void @exit(i32) noreturn

define internal void @ends(i32 %n) noinline {
entry:
  br i1 true, label %last, label %other
other:
  %more = add i32 %n, 1
  call void @exit(i32 %more)
  br label %last
last:
  call void @exit(i32 %n)
  unreachable
}

define internal void @ends_either_way(i32 %n) noinline {
entry:
  %none = icmp eq i32 %n, 5
  br i1 %none, label %last, label %last
last:
  call void @exit(i32 %n)
  unreachable
}

define i32 @main(i32 %argc, ptr %argv) {
entry:
  %many = icmp sgt i32 %argc, 1000
  br i1 %many, label %first, label %second
first:
  call void @ends_either_way(i32 1)
  br label %second
second:
  call void @ends(i32 0)
  ret i32 2
}
