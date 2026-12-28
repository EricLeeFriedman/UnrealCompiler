; "The smaller of two" that is given two addresses and gives one: what is loaded from it is one of two values, and
; nothing stays in memory. Also of three, and where one of the two is a place that was just read.
; count 0: = alloca
; count 0: select i1 .*, ptr
target triple = "x86_64-pc-windows-msvc"
@numbers = global [4 x i64] [i64 7, i64 -2, i64 9, i64 30]

define internal ptr @smaller(ptr %a, ptr %b) {
entry:
  %x = load i64, ptr %a
  %y = load i64, ptr %b
  %c = icmp slt i64 %x, %y
  br i1 %c, label %yes, label %no
yes:
  br label %join
no:
  br label %join
join:
  %r = phi ptr [ %a, %yes ], [ %b, %no ]
  ret ptr %r
}
define i64 @two(i64 %a, i64 %b) noinline {
  %pa = alloca i64
  %pb = alloca i64
  store i64 %a, ptr %pa
  store i64 %b, ptr %pb
  %p = call ptr @smaller(ptr %pa, ptr %pb)
  %r = load i64, ptr %p
  ret i64 %r
}
define i64 @three(i64 %a, i64 %b, i64 %c) noinline {
  %pa = alloca i64
  %pb = alloca i64
  %pc = alloca i64
  store i64 %a, ptr %pa
  store i64 %b, ptr %pb
  store i64 %c, ptr %pc
  %p = call ptr @smaller(ptr %pa, ptr %pb)
  %q = call ptr @smaller(ptr %p, ptr %pc)
  %r = load i64, ptr %q
  ret i64 %r
}
define i64 @one_elsewhere(ptr %p, i64 %n, i64 %most) noinline {
entry:
  %limit = alloca i64
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i2, %loop ]
  %s = phi i64 [ 0, %entry ], [ %s2, %loop ]
  store i64 %most, ptr %limit
  %at = getelementptr i64, ptr %p, i64 %i
  %q = call ptr @smaller(ptr %at, ptr %limit)
  %x = load i64, ptr %q
  %s2 = add i64 %s, %x
  %i2 = add i64 %i, 1
  %more = icmp ult i64 %i2, %n
  br i1 %more, label %loop, label %end
end:
  ret i64 %s2
}
define i32 @main() {
  %a = call i64 @two(i64 3, i64 -4)
  %b = call i64 @two(i64 -5, i64 6)
  %c = call i64 @three(i64 8, i64 9, i64 1)
  %d = call i64 @three(i64 8, i64 2, i64 100)
  %e = call i64 @one_elsewhere(ptr @numbers, i64 4, i64 10)
  %x1 = icmp eq i64 %a, -4
  %x2 = icmp eq i64 %b, -5
  %x3 = icmp eq i64 %c, 1
  %x4 = icmp eq i64 %d, 2
  %x5 = icmp eq i64 %e, 24
  %y1 = and i1 %x1, %x2
  %y2 = and i1 %x3, %x4
  %y3 = and i1 %y1, %y2
  %y4 = and i1 %y3, %x5
  %r = select i1 %y4, i32 0, i32 1
  ret i32 %r
}
