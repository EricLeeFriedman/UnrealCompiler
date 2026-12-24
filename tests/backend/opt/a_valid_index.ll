; "Is this an index of the array" asked with two tests that are widened before they are joined, of a number that counts up
; from nothing: the first test holds always, and the second is the branch. (Of the function that is
; only asked, the test before it is split is still there, unused.)
; count 2: icmp sge
; gone: zext i1
; gone: and i32
target triple = "x86_64-pc-windows-msvc"
@numbers = global [8 x i32] [i32 3, i32 1, i32 4, i32 1, i32 5, i32 9, i32 2, i32 6]
@wrong = global i32 0
define internal i32 @sum(ptr %p, i32 %count, i32 %there) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %next, %step ]
  %s = phi i32 [ 0, %entry ], [ %s1, %step ]
  %low = icmp sge i64 %i, 0
  %j = trunc i64 %i to i32
  %high = icmp slt i32 %j, %there
  %a = zext i1 %low to i32
  %b = zext i1 %high to i32
  %c = and i32 %a, %b
  %d = icmp ne i32 %c, 0
  br i1 %d, label %step, label %bad
bad:
  %w = load i32, ptr @wrong
  %w1 = add i32 %w, 1
  store i32 %w1, ptr @wrong
  br label %step
step:
  %at = getelementptr i32, ptr %p, i64 %i
  %v = load i32, ptr %at
  %s1 = add i32 %s, %v
  %next = add nsw i64 %i, 1
  %n = sext i32 %count to i64
  %more = icmp slt i64 %next, %n
  br i1 %more, label %loop, label %end
end:
  ret i32 %s1
}
; One that is only asked of an argument keeps both tests, a branch each.
define internal i32 @ask(i32 %i, i32 %count) noinline {
  %low = icmp sge i32 %i, 0
  %high = icmp slt i32 %i, %count
  %a = zext i1 %low to i32
  %b = zext i1 %high to i32
  %c = and i32 %a, %b
  %d = icmp ne i32 %c, 0
  br i1 %d, label %yes, label %no
yes:
  %w = load i32, ptr @wrong
  %w1 = add i32 %w, 100
  store i32 %w1, ptr @wrong
  ret i32 1
no:
  ret i32 0
}
; What a byte can be is less than 256, and not below zero.
define internal i32 @byte(i8 %x) noinline {
  %y = zext i8 %x to i32
  %a = icmp slt i32 %y, 256
  %b = icmp sgt i32 %y, -1
  %c = icmp ugt i32 %y, 255
  %a1 = select i1 %a, i32 1, i32 0
  %b1 = select i1 %b, i32 2, i32 0
  %c1 = select i1 %c, i32 4, i32 0
  %d = or i32 %a1, %b1
  %e = or i32 %d, %c1
  ret i32 %e
}
define i32 @main() {
  %a = call i32 @sum(ptr @numbers, i32 8, i32 6)
  %b = call i32 @ask(i32 -1, i32 5)
  %c = call i32 @ask(i32 5, i32 5)
  %d = call i32 @ask(i32 4, i32 5)
  %e = call i32 @byte(i8 -1)
  %w = load i32, ptr @wrong
  %x1 = shl i32 %b, 1
  %x2 = shl i32 %c, 2
  %x3 = shl i32 %d, 3
  %y1 = add i32 %x1, %x2
  %y2 = add i32 %y1, %x3
  %y3 = add i32 %y2, %a
  %y4 = add i32 %y3, %w
  %y5 = add i32 %y4, %e
  %r = sub i32 %y5, 144
  ret i32 %r
}
