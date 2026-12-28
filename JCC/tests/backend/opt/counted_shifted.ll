; A counter that is only wanted shifted is counted that way: the places of a table's groups go up by 16 and wrap at 4096. What it
; starts with is shifted once, before the loop. Not one that is wanted as it is too, and not one that is shifted in two ways.
; count 1: = and i32 %v\d+, 4080$
; count 2: = and i32 %v\d+, 255$
; want: = phi i64 \[ 160, %b0 \]
; count 2: = and i32 %v\d+, 224$
target triple = "x86_64-pc-windows-msvc"

@table = internal global [4096 x i8] zeroinitializer, align 16

define i32 @group(i32 %first) noinline {
b0:
  %start = lshr i32 %first, 24
  br label %b1
b1:
  %g = phi i32 [ %start, %b0 ], [ %next, %b2 ]
  %at = shl i32 %g, 4
  %l = zext i32 %at to i64
  %p = getelementptr i8, ptr @table, i64 %l
  %t = load volatile i8, ptr %p, align 1
  %found = icmp ne i8 %t, 0
  br i1 %found, label %b3, label %b2
b2:
  %more = add i32 %g, 1
  %next = and i32 %more, 255
  br label %b1
b3:
  ret i32 %at
}
; (Its first value is a constant, and it goes down.)
define i64 @down(i8 %what) noinline {
b0:
  br label %b1
b1:
  %g = phi i64 [ 5, %b0 ], [ %next, %b1 ]
  %at = shl i64 %g, 5
  %p = getelementptr i8, ptr @table, i64 %at
  store volatile i8 %what, ptr %p, align 1
  %next = add i64 %g, -1
  %last = icmp eq i64 %at, 0
  br i1 %last, label %b2, label %b1
b2:
  ret i64 %at
}
define i32 @wanted_too(i32 %first) noinline {
b0:
  br label %b1
b1:
  %g = phi i32 [ %first, %b0 ], [ %next, %b2 ]
  %at = shl i32 %g, 4
  %l = zext i32 %at to i64
  %p = getelementptr i8, ptr @table, i64 %l
  %t = load volatile i8, ptr %p, align 1
  %found = icmp ne i8 %t, 0
  br i1 %found, label %b3, label %b2
b2:
  %more = add i32 %g, 3
  %next = and i32 %more, 255
  br label %b1
b3:
  ret i32 %g
}
define i32 @two_ways(i32 %first) noinline {
b0:
  br label %b1
b1:
  %g = phi i32 [ %first, %b0 ], [ %next, %b2 ]
  %at = shl i32 %g, 4
  %l = zext i32 %at to i64
  %p = getelementptr i8, ptr @table, i64 %l
  %t = load volatile i8, ptr %p, align 1
  %found = icmp ne i8 %t, 0
  br i1 %found, label %b3, label %b2
b2:
  %more = add i32 %g, 3
  %next = and i32 %more, 255
  br label %b1
b3:
  %by = shl i32 %g, 7
  ret i32 %by
}
; An inner counter that starts at the outer one: both are shifted, or neither.
define i32 @nested(i32 %first) noinline {
b0:
  br label %b1
b1:
  %g = phi i32 [ %first, %b0 ], [ %g.next, %b3 ]
  br label %b2
b2:
  %h = phi i32 [ %g, %b1 ], [ %h.next, %b2 ]
  %sum = phi i32 [ 0, %b1 ], [ %sum.next, %b2 ]
  %at = shl i32 %h, 5
  %l = zext i32 %at to i64
  %p = getelementptr i8, ptr @table, i64 %l
  %t = load volatile i8, ptr %p, align 1
  %u = zext i8 %t to i32
  %sum.a = add i32 %sum, %u
  %sum.next = add i32 %sum.a, %at
  %h.more = add i32 %h, 1
  %h.next = and i32 %h.more, 7
  %h.last = icmp ne i8 %t, 0
  br i1 %h.last, label %b3, label %b2
b3:
  %g.more = add i32 %g, 1
  %g.next = and i32 %g.more, 7
  %g.at = shl i32 %g.next, 5
  %g.l = zext i32 %g.at to i64
  %g.p = getelementptr i8, ptr @table, i64 %g.l
  %g.t = load volatile i8, ptr %g.p, align 1
  %g.last = icmp ne i8 %g.t, 0
  br i1 %g.last, label %b4, label %b1
b4:
  ret i32 %sum.next
}
define i32 @main() {
  store i8 1, ptr getelementptr inbounds ([4096 x i8], ptr @table, i64 0, i64 48), align 1
  %a = call i32 @group(i32 4210752250)
  %a.bad = icmp ne i32 %a, 48
  %b = call i32 @wanted_too(i32 250)
  %b.bad = icmp ne i32 %b, 3
  %c = call i32 @two_ways(i32 253)
  %c.bad = icmp ne i32 %c, 384
  ; (The last round of the outer loop has the inner one at 2 and 3.)
  store i8 1, ptr getelementptr inbounds ([4096 x i8], ptr @table, i64 0, i64 96), align 1
  %n = call i32 @nested(i32 1)
  %n.bad = icmp ne i32 %n, 161
  %d = call i64 @down(i8 1)
  %d.at = load i8, ptr getelementptr inbounds ([4096 x i8], ptr @table, i64 0, i64 160), align 1
  %d.e = zext i8 %d.at to i64
  %d.f = add i64 %d, %d.e
  %d.bad = icmp ne i64 %d.f, 1
  %n.or = or i1 %a.bad, %n.bad
  %x = or i1 %n.or, %b.bad
  %y = or i1 %c.bad, %d.bad
  %z = or i1 %x, %y
  %r = zext i1 %z to i32
  ret i32 %r
}
