; A loop on a counter that other loops inside it count on, as when numbers are sorted: a phi for each place where ways meet. All are
; widened together, so only what leaves the loop is, and the bound. In @hops the counter comes from memory on one way, so it stays.
; count 2: = sext i32 %v\d+ to i64$
target triple = "x86_64-pc-windows-msvc"
@numbers = global [9 x i32] [i32 5, i32 -3, i32 9, i32 5, i32 0, i32 7, i32 1, i32 -8, i32 2]
@next = global [6 x i32] [i32 1, i32 -4, i32 5, i32 -2, i32 0, i32 9]
define void @sort(ptr %a, i32 %n) noinline {
entry:
  %few = icmp slt i32 %n, 2
  br i1 %few, label %done, label %start
start:
  %half = lshr i32 %n, 1
  %at = zext i32 %half to i64
  %middle = getelementptr inbounds i32, ptr %a, i64 %at
  %p = load i32, ptr %middle
  %last = add nsw i32 %n, -1
  br label %up
up:
  %i0 = phi i32 [ 0, %start ], [ %i3, %both ]
  %j0 = phi i32 [ %last, %start ], [ %j3, %both ]
  br label %forward
forward:
  %i = phi i32 [ %i0, %up ], [ %i1, %onward ]
  %iw = sext i32 %i to i64
  %ia = getelementptr inbounds i32, ptr %a, i64 %iw
  %iv = load i32, ptr %ia
  %less = icmp slt i32 %iv, %p
  br i1 %less, label %onward, label %backward
onward:
  %i1 = add nsw i32 %i, 1
  br label %forward
backward:
  %j = phi i32 [ %j0, %forward ], [ %j1, %back ]
  %jw = sext i32 %j to i64
  %ja = getelementptr inbounds i32, ptr %a, i64 %jw
  %jv = load i32, ptr %ja
  %more = icmp sgt i32 %jv, %p
  br i1 %more, label %back, label %meet
back:
  %j1 = add nsw i32 %j, -1
  br label %backward
meet:
  %apart = icmp sle i32 %i, %j
  br i1 %apart, label %swap, label %both
swap:
  store i32 %jv, ptr %ia
  store i32 %iv, ptr %ja
  %i2 = add nsw i32 %i, 1
  %j2 = add nsw i32 %j, -1
  br label %both
both:
  %i3 = phi i32 [ %i, %meet ], [ %i2, %swap ]
  %j3 = phi i32 [ %j, %meet ], [ %j2, %swap ]
  %again = icmp sle i32 %i3, %j3
  br i1 %again, label %up, label %rest
rest:
  %left = add nsw i32 %j3, 1
  call void @sort(ptr %a, i32 %left)
  %to = sext i32 %i3 to i64
  %b = getelementptr inbounds i32, ptr %a, i64 %to
  %right = sub nsw i32 %n, %i3
  call void @sort(ptr %b, i32 %right)
  br label %done
done:
  ret void
}
define i32 @hops(ptr %a, i32 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %to, %again ]
  %hops = phi i32 [ 0, %entry ], [ %hops1, %again ]
  %w = sext i32 %i to i64
  %p = getelementptr inbounds i32, ptr %a, i64 %w
  %v = load i32, ptr %p
  %neg = icmp slt i32 %v, 0
  br i1 %neg, label %jump, label %step
jump:
  %there = sub i32 0, %v
  br label %again
step:
  %i1 = add nsw i32 %i, 1
  br label %again
again:
  %to = phi i32 [ %there, %jump ], [ %i1, %step ]
  %hops1 = add nsw i32 %hops, 1
  %on = icmp slt i32 %to, %n
  br i1 %on, label %loop, label %out
out:
  ret i32 %hops1
}
define i32 @main() {
entry:
  call void @sort(ptr @numbers, i32 9)
  %h = call i32 @hops(ptr @next, i32 5)
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i1, %loop ]
  %h1 = phi i32 [ 0, %entry ], [ %h3, %loop ]
  %p = getelementptr inbounds i32, ptr @numbers, i64 %i
  %v = load i32, ptr %p
  %h2 = mul i32 %h1, 7
  %h3 = add i32 %h2, %v
  %i1 = add nuw nsw i64 %i, 1
  %on = icmp ult i64 %i1, 9
  br i1 %on, label %loop, label %check
check:
  %all = add i32 %h3, %h
  %bad = sub i32 %all, -48565407
  ret i32 %bad
}
