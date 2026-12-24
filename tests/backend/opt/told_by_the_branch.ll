; What a branch asks is known on each of its ways, also where they lead straight to a phi: a loop that goes on while a flag holds
; does not ask again what its own test just said. And a bit of a number that is the same as the bit itself is not zero.
; gone: phi i1.*\[ %v
; gone: icmp eq i32 %v[0-9]+, 2097152
; gone: icmp ne i32 %v[0-9]+, -2147483648
target triple = "x86_64-pc-windows-msvc"

@numbers = global [6 x i32] [i32 1, i32 2, i32 3, i32 -4, i32 5, i32 6]

define i32 @edges(ptr %from, i32 %count) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %latch ]
  %goes = phi i1 [ true, %entry ], [ %more, %latch ]
  %at = getelementptr i32, ptr %from, i32 %i
  %n = load i32, ptr %at
  %bad = icmp slt i32 %n, 0
  br i1 %bad, label %out, label %latch
latch:
  %next = add nsw i32 %i, 1
  %more = icmp slt i32 %next, %count
  br i1 %more, label %loop, label %out
out:
  %where = phi i32 [ %i, %loop ], [ %next, %latch ]
  %left = phi i1 [ %goes, %loop ], [ %more, %latch ]
  %k = select i1 %left, i32 100, i32 200
  %r = add i32 %k, %where
  ret i32 %r
}

define i32 @bit(i32 %flags) noinline {
  %a = and i32 %flags, 2097152
  %is = icmp eq i32 %a, 2097152
  %b = and i32 %flags, -2147483648
  %not = icmp ne i32 %b, -2147483648
  %x = zext i1 %is to i32
  %y = select i1 %not, i32 2, i32 0
  %r = add i32 %x, %y
  ret i32 %r
}

define i32 @main() {
  %a = call i32 @edges(ptr @numbers, i32 6)
  %b = call i32 @edges(ptr @numbers, i32 3)
  %c = call i32 @bit(i32 2097153)
  %d = call i32 @bit(i32 -2147483648)
  %e = call i32 @bit(i32 -1)
  %1 = icmp ne i32 %a, 103
  %2 = icmp ne i32 %b, 203
  %3 = icmp ne i32 %c, 3
  %4 = icmp ne i32 %d, 0
  %5 = icmp ne i32 %e, 1
  %6 = or i1 %1, %2
  %7 = or i1 %3, %4
  %8 = or i1 %6, %7
  %9 = or i1 %8, %5
  %r = zext i1 %9 to i32
  ret i32 %r
}
