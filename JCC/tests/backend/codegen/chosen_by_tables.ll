; One of two values, by a comparison of what a table has for each: the values, both places in the table and
; what was read there are wanted at once. What an address read earlier in the same instruction was made of no
; longer needs its registers.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@rank = internal constant [6 x i32] [i32 1, i32 4, i32 2, i32 5, i32 0, i32 3], align 4
@bits = internal constant [6 x i64] [i64 1, i64 2, i64 4, i64 3, i64 12, i64 8], align 8

define internal i8 @higher(i8 %a, i8 %b) noinline {
entry:
  %x = zext i8 %a to i64
  %p = getelementptr i32, ptr @rank, i64 %x
  %m = load i32, ptr %p, align 4
  %y = zext i8 %b to i64
  %q = getelementptr i32, ptr @rank, i64 %y
  %n = load i32, ptr %q, align 4
  %c = icmp sgt i32 %m, %n
  %r = select i1 %c, i8 %a, i8 %b
  ret i8 %r
}

define internal i8 @apart(i8 %a, i8 %b) noinline {
entry:
  %x = zext i8 %a to i64
  %p = getelementptr i64, ptr @bits, i64 %x
  %m = load i64, ptr %p, align 8
  %y = zext i8 %b to i64
  %q = getelementptr i64, ptr @bits, i64 %y
  %n = load i64, ptr %q, align 8
  %both = and i64 %m, %n
  %c = icmp eq i64 %both, 0
  %r = select i1 %c, i8 %a, i8 %b
  ret i8 %r
}

define i32 @main() {
entry:
  %a = call i8 @higher(i8 3, i8 1)
  %b = call i8 @higher(i8 4, i8 5)
  %c = call i8 @higher(i8 2, i8 0)
  %d = call i8 @apart(i8 0, i8 1)
  %e = call i8 @apart(i8 3, i8 1)
  %f = call i8 @apart(i8 4, i8 2)
  %ab = mul i8 %a, 6
  %abc = add i8 %ab, %b
  %c6 = mul i8 %c, 36
  %all = add i8 %abc, %c6
  %good = icmp eq i8 %all, 95
  %d3 = mul i8 %d, 36
  %e3 = mul i8 %e, 6
  %de = add i8 %d3, %e3
  %def = add i8 %de, %f
  %fine = icmp eq i8 %def, 8
  %ok = and i1 %good, %fine
  %status = select i1 %ok, i32 0, i32 1
  ret i32 %status
}
