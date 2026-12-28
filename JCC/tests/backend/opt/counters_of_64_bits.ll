; Counters of 32 bits that index arrays, forward, backward, from a number that is given, past zero, with the counter
; wanted by itself as well; one that may overflow, and one that is only 32 bits where it leaves the loop.
; count 7: = sext i32 %v\d+ to i64$
target triple = "x86_64-pc-windows-msvc"

@numbers = global [17 x i32] [i32 3, i32 1, i32 4, i32 1, i32 5, i32 9, i32 2, i32 6, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0]
@out = global [8 x i32] zeroinitializer

define i32 @sum(ptr %p, i32 %from, i32 %n) noinline {
entry:
  br label %test
test:
  %i = phi i32 [ %from, %entry ], [ %i1, %body ]
  %s = phi i32 [ 0, %entry ], [ %s1, %body ]
  %more = icmp slt i32 %i, %n
  br i1 %more, label %body, label %end
body:
  %w = sext i32 %i to i64
  %at = getelementptr inbounds i32, ptr %p, i64 %w
  %x = load i32, ptr %at
  %y = mul i32 %x, %i
  %s1 = add i32 %s, %y
  %i1 = add nsw i32 %i, 1
  br label %test
end:
  ret i32 %s
}
define void @reverse(ptr %to, ptr %from, i32 %n) noinline {
entry:
  %any = icmp sgt i32 %n, 0
  br i1 %any, label %body, label %end
body:
  %i = phi i32 [ 0, %entry ], [ %i1, %body ]
  %last = sub nsw i32 %n, 1
  %k = sub nsw i32 %last, %i
  %kw = sext i32 %k to i64
  %at = getelementptr inbounds i32, ptr %from, i64 %kw
  %x = load i32, ptr %at
  %iw = sext i32 %i to i64
  %there = getelementptr inbounds i32, ptr %to, i64 %iw
  store i32 %x, ptr %there
  %i1 = add nsw i32 %i, 1
  %more = icmp ne i32 %i1, %n
  br i1 %more, label %body, label %end
end:
  ret void
}
define i32 @down(ptr %p, i32 %n) noinline {
entry:
  br label %body
body:
  %i = phi i32 [ %n, %entry ], [ %i1, %body ]
  %s = phi i32 [ 0, %entry ], [ %s1, %body ]
  %i1 = add nsw i32 %i, -1
  %w = sext i32 %i1 to i64
  %at = getelementptr inbounds i32, ptr %p, i64 %w
  %x = load i32, ptr %at
  %s0 = mul i32 %s, 7
  %s1 = add i32 %s0, %x
  %more = icmp ugt i32 %i1, 3
  br i1 %more, label %body, label %end
end:
  %r = add i32 %s1, %i1
  ret i32 %r
}
define i32 @find(ptr %p, i32 %v) noinline {
entry:
  br label %body
body:
  %i = phi i32 [ 0, %entry ], [ %i1, %next ]
  %w = sext i32 %i to i64
  %at = getelementptr inbounds i32, ptr %p, i64 %w
  %x = load i32, ptr %at
  %is = icmp eq i32 %x, %v
  br i1 %is, label %end, label %next
next:
  %i1 = add nsw i32 %i, 1
  %more = icmp slt i32 %i1, 17
  br i1 %more, label %body, label %end
end:
  %r = phi i32 [ %i, %body ], [ -1, %next ]
  ret i32 %r
}
; (The inner counter starts at the outer one, and is compared with it.)
define i32 @pairs(ptr %p, i32 %n) noinline {
entry:
  br label %outer
outer:
  %i = phi i32 [ 0, %entry ], [ %i1, %after ]
  %s = phi i32 [ 0, %entry ], [ %s3, %after ]
  %iw = sext i32 %i to i64
  %at = getelementptr inbounds i32, ptr %p, i64 %iw
  %x = load i32, ptr %at
  br label %inner
inner:
  %j = phi i32 [ %i, %outer ], [ %j1, %inner ]
  %s1 = phi i32 [ %s, %outer ], [ %s2, %inner ]
  %jw = sext i32 %j to i64
  %there = getelementptr inbounds i32, ptr %p, i64 %jw
  %y = load i32, ptr %there
  %xy = mul i32 %x, %y
  %s2 = add i32 %s1, %xy
  %j1 = add nsw i32 %j, -1
  %more = icmp sge i32 %j1, 0
  br i1 %more, label %inner, label %after
after:
  %s3 = add i32 %s2, %j1
  %i1 = add nsw i32 %i, 1
  %again = icmp slt i32 %i1, %n
  br i1 %again, label %outer, label %end
end:
  ret i32 %s3
}
define i64 @around(i32 %n) noinline {
entry:
  br label %body
body:
  %i = phi i32 [ 2147483646, %entry ], [ %i1, %body ]
  %c = phi i32 [ 0, %entry ], [ %c1, %body ]
  %s = phi i64 [ 0, %entry ], [ %s1, %body ]
  %w = sext i32 %i to i64
  %s1 = add i64 %s, %w
  %i1 = add i32 %i, 1
  %c1 = add nsw i32 %c, 1
  %more = icmp slt i32 %c1, %n
  br i1 %more, label %body, label %end
end:
  ret i64 %s1
}
define i32 @main() {
  %a = call i32 @sum(ptr getelementptr inbounds (i8, ptr @numbers, i64 16), i32 -2, i32 3)
  %a1 = icmp ne i32 %a, 4
  call void @reverse(ptr @out, ptr @numbers, i32 8)
  %b = call i32 @sum(ptr @out, i32 0, i32 8)
  %b1 = icmp ne i32 %b, 86
  %c = call i32 @down(ptr @numbers, i32 6)
  %c1 = icmp ne i32 %c, 480
  %d = call i32 @find(ptr @numbers, i32 9)
  %d1 = icmp ne i32 %d, 5
  %e = call i32 @find(ptr @numbers, i32 8)
  %e1 = icmp ne i32 %e, -1
  %f = call i64 @around(i32 4)
  %f1 = icmp ne i64 %f, -2
  %g = call i32 @pairs(ptr @numbers, i32 4)
  %g1 = icmp ne i32 %g, 50
  %x0 = or i1 %a1, %b1
  %x1 = or i1 %x0, %g1
  %x2 = or i1 %c1, %d1
  %x3 = or i1 %e1, %f1
  %x4 = or i1 %x1, %x2
  %x5 = or i1 %x3, %x4
  %r = zext i1 %x5 to i32
  ret i32 %r
}
