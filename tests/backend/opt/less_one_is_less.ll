; The last of an array is in it when the array is not empty: a number less one is less than the number.
; count 1: icmp slt
; count 1: icmp ult
; gone: icmp (?:sle|ne)
target triple = "x86_64-pc-windows-msvc"
define i32 @last(ptr %p, i32 %n) noinline {
  %at = add nsw i32 %n, -1
  %from = icmp sge i32 %at, 0
  %to = icmp slt i32 %at, %n
  %in = and i1 %from, %to
  br i1 %in, label %yes, label %no
yes:
  %w = sext i32 %at to i64
  %a = getelementptr i32, ptr %p, i64 %w
  %v = load i32, ptr %a
  ret i32 %v
no:
  ret i32 0
}
define i1 @both(i32 %n) noinline {
  %x = add nsw i32 %n, 5
  %y = add nsw i32 %n, 3
  %c = icmp sle i32 %x, %y
  ret i1 %c
}
define i1 @same(i32 %n) noinline {
  %x = add nsw i32 %n, 5
  %c = icmp ne i32 %x, %n
  ret i1 %c
}
; (These may go over the end.)
define i1 @wraps(i32 %n) noinline {
  %x = add i32 %n, 1
  %c = icmp slt i32 %x, %n
  ret i1 %c
}
define i1 @below(i32 %n) noinline {
  %x = add nsw i32 %n, -1
  %c = icmp ult i32 %x, %n
  ret i1 %c
}
@numbers = global [3 x i32] [i32 4, i32 5, i32 6]
define i32 @main() {
  %a = call i32 @last(ptr @numbers, i32 3)
  %b = call i32 @last(ptr @numbers, i32 0)
  %c = call i1 @both(i32 7)
  %d = call i1 @same(i32 7)
  %e = call i1 @wraps(i32 2147483647)
  %f = call i1 @below(i32 0)
  %cc = select i1 %c, i32 10, i32 0
  %dd = select i1 %d, i32 20, i32 0
  %ee = select i1 %e, i32 40, i32 0
  %ff = select i1 %f, i32 80, i32 0
  %s1 = add i32 %a, %b
  %s2 = add i32 %s1, %cc
  %s3 = add i32 %s2, %dd
  %s4 = add i32 %s3, %ee
  %s5 = add i32 %s4, %ff
  %r = sub i32 %s5, 66
  ret i32 %r
}
