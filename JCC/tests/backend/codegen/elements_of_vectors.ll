; The address of one number of a vector in memory, by an index that is not known. The exit status is the check that failed.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

%two = type { i64, <8 x i16> }

@ints = internal global [2 x <4 x i32>] [<4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> <i32 5, i32 6, i32 7, i32 8>], align 16
@inside = internal global [2 x %two] [%two { i64 0, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8> }, %two { i64 0, <8 x i16> <i16 11, i16 12, i16 13, i16 14, i16 15, i16 16, i16 17, i16 18> }], align 16

define internal i32 @one(i64 %i) noinline {
  %p = getelementptr inbounds <4 x i32>, ptr @ints, i64 0, i64 %i
  %v = load i32, ptr %p, align 4
  ret i32 %v
}

define internal i32 @two(i64 %i, i32 %j) noinline {
  %p = getelementptr inbounds [2 x <4 x i32>], ptr @ints, i64 0, i64 %i, i32 %j
  %v = load i32, ptr %p, align 4
  ret i32 %v
}

define internal i16 @three(i64 %i, i64 %j) noinline {
  %p = getelementptr inbounds [2 x %two], ptr @inside, i64 0, i64 %i, i32 1, i64 %j
  %v = load i16, ptr %p, align 2
  ret i16 %v
}

define i32 @main() {
  %a = call i32 @one(i64 2)
  %a.ok = icmp eq i32 %a, 3
  br i1 %a.ok, label %second, label %bad1
second:
  %b = call i32 @two(i64 1, i32 3)
  %b.ok = icmp eq i32 %b, 8
  br i1 %b.ok, label %third, label %bad2
third:
  %c = call i16 @three(i64 1, i64 5)
  %c.ok = icmp eq i16 %c, 16
  %r = select i1 %c.ok, i32 0, i32 3
  ret i32 %r
bad1:
  ret i32 1
bad2:
  ret i32 2
}
