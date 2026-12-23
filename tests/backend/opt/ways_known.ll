; A block that only decides by which way it was come to is gone past: nothing remembers what was decided.
; gone: phi i1|switch
target triple = "x86_64-pc-windows-msvc"
@numbers = global [6 x i32] [i32 4, i32 9, i32 -1, i32 12, i32 9, i32 3]
@seen = global i32 0

; "return" inside a loop, as a flag that is tested each time round and after the loop.
define i32 @find(ptr %p, i32 %n, i32 %what) noinline {
entry:
  br label %head
head:
  %i = phi i32 [ 10, %entry ], [ %i2, %next ]
  %j = sub i32 %i, 10
  %more = icmp slt i32 %j, %n
  br i1 %more, label %body, label %out
body:
  %at = getelementptr i32, ptr %p, i32 %j
  %x = load i32, ptr %at
  %is = icmp eq i32 %x, %what
  br i1 %is, label %hit, label %miss
hit:
  br label %after
miss:
  br label %after
after:
  %found = phi i1 [ true, %hit ], [ false, %miss ]
  br i1 %found, label %out, label %next
next:
  %i2 = add i32 %i, 1
  br label %head
out:
  %there = phi i1 [ false, %head ], [ true, %after ]
  br i1 %there, label %good, label %bad
good:
  ret i32 %j
bad:
  ret i32 -1
}
; The way on after cleaning up, as a number.
define i32 @clean_up(i32 %a, i32 %b) noinline {
entry:
  %c = icmp sgt i32 %a, 0
  br i1 %c, label %one, label %two
one:
  store i32 %b, ptr @seen
  br label %clean
two:
  %d = icmp sgt i32 %b, 0
  br i1 %d, label %three, label %four
three:
  %v = mul i32 %b, 7
  store i32 %v, ptr @seen
  br label %clean
four:
  store i32 5, ptr @seen
  br label %clean
clean:
  %way = phi i32 [ 0, %one ], [ 1, %three ], [ 2, %four ]
  %old = load volatile i32, ptr @seen
  switch i32 %way, label %never [
    i32 0, label %w0
    i32 1, label %w1
    i32 2, label %w2
  ]
w0:
  %r0 = add i32 %old, 100
  ret i32 %r0
w1:
  %r1 = add i32 %old, 200
  ret i32 %r1
w2:
  %r2 = add i32 %old, 300
  ret i32 %r2
never:
  unreachable
}
define i32 @main() {
  %a = call i32 @find(ptr @numbers, i32 6, i32 9)
  %b = call i32 @find(ptr @numbers, i32 6, i32 77)
  %c = call i32 @find(ptr @numbers, i32 0, i32 4)
  %d = call i32 @clean_up(i32 1, i32 2)
  %e = call i32 @clean_up(i32 -1, i32 2)
  %f = call i32 @clean_up(i32 -1, i32 -2)
  %x1 = icmp eq i32 %a, 1
  %x2 = icmp eq i32 %b, -1
  %x3 = icmp eq i32 %c, -1
  %x4 = icmp eq i32 %d, 102
  %x5 = icmp eq i32 %e, 214
  %x6 = icmp eq i32 %f, 305
  %y1 = and i1 %x1, %x2
  %y2 = and i1 %x3, %x4
  %y3 = and i1 %x5, %x6
  %y4 = and i1 %y1, %y2
  %y5 = and i1 %y4, %y3
  %r = select i1 %y5, i32 0, i32 1
  ret i32 %r
}
