; Functions with several returns, whose jumps to a short epilogue become the epilogue: with registers saved, a frame,
; both, or neither, and with nothing on the way from a branch to where the ways meet. A value of a loop that is needed on such a
; way is not written over first.
target triple = "x86_64-pc-windows-msvc"

@t = global [8 x i32] [i32 5, i32 9, i32 2, i32 7, i32 11, i32 3, i32 8, i32 1]

declare i32 @abs(i32)

define i32 @find(ptr %p, i32 %n, i32 %want) noinline {
entry:
  %none = icmp eq i32 %n, 0
  br i1 %none, label %empty, label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %more, %next ]
  %w = zext i32 %i to i64
  %at = getelementptr i32, ptr %p, i64 %w
  %v = load i32, ptr %at
  %is = icmp eq i32 %v, %want
  br i1 %is, label %found, label %next
found:
  br label %out
next:
  %more = add i32 %i, 1
  %end = icmp eq i32 %more, %n
  br i1 %end, label %missing, label %loop
missing:
  br label %out
empty:
  ret i32 -2
out:
  %r = phi i32 [ %i, %found ], [ -1, %missing ]
  ret i32 %r
}
define i32 @calls(i32 %x, i32 %y) noinline {
  %c = icmp sgt i32 %x, %y
  br i1 %c, label %a, label %b
a:
  %p = call i32 @abs(i32 %x)
  %q = call i32 @abs(i32 %y)
  %s = add i32 %p, %q
  %d = icmp sgt i32 %s, 100
  br i1 %d, label %big, label %small
big:
  ret i32 100
small:
  ret i32 %s
b:
  %u = sub i32 %y, %x
  ret i32 %u
}
define i32 @before(i32 %n, i32 %other) noinline {
entry:
  %none = icmp eq i32 %n, 0
  br i1 %none, label %out, label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %i1, %loop ]
  %x = phi i32 [ 3, %entry ], [ %y, %loop ]
  %y = mul i32 %x, 5
  %i1 = add i32 %i, 1
  %end = icmp eq i32 %i1, %n
  br i1 %end, label %done, label %loop
done:
  br label %out
out:
  %r = phi i32 [ %other, %entry ], [ %x, %done ]
  ret i32 %r
}
define i32 @main() {
  %b1 = call i32 @before(i32 3, i32 8)
  %b2 = call i32 @before(i32 0, i32 8)
  %m1 = icmp eq i32 %b1, 75
  %m2 = icmp eq i32 %b2, 8
  %m3 = and i1 %m1, %m2
  %f1 = call i32 @find(ptr @t, i32 8, i32 11)
  %f2 = call i32 @find(ptr @t, i32 8, i32 12)
  %f3 = call i32 @find(ptr @t, i32 0, i32 5)
  %c1 = call i32 @calls(i32 5, i32 -9)
  %c2 = call i32 @calls(i32 500, i32 -9)
  %c3 = call i32 @calls(i32 -4, i32 3)
  %n1 = icmp eq i32 %f1, 4
  %n2 = icmp eq i32 %f2, -1
  %n3 = icmp eq i32 %f3, -2
  %n4 = icmp eq i32 %c1, 14
  %n5 = icmp eq i32 %c2, 100
  %n6 = icmp eq i32 %c3, 7
  %a1 = and i1 %n1, %n2
  %a2 = and i1 %n3, %n4
  %a3 = and i1 %n5, %n6
  %a4 = and i1 %a1, %a2
  %a5 = and i1 %a3, %a4
  %a6 = and i1 %a5, %m3
  %r = select i1 %a6, i32 0, i32 1
  ret i32 %r
}
