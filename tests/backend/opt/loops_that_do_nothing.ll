; A loop that only counts is not gone through when it is sure to end: up or down, to a number or a limit, with a load in it.
; One that may never end stays, and so does one whose count is used after it.
; count 1: = phi i32
; count 1: = phi i8
; count 0: = phi i64
target triple = "x86_64-pc-windows-msvc"
@number = global i32 7
define internal void @down(ptr %p, i32 %n) noinline {
  %any = icmp ne i32 %n, 0
  br i1 %any, label %loop, label %end
loop:
  %i = phi i32 [ %n, %0 ], [ %next, %loop ]
  %next = add nsw i32 %i, -1
  %more = icmp ne i32 %next, 0
  br i1 %more, label %loop, label %end
end:
  ret void
}
define internal i32 @up(ptr %p, i64 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %next, %loop ]
  %at = getelementptr i32, ptr %p, i64 %i
  %x = load i32, ptr %at
  %next = add i64 %i, 1
  %more = icmp ult i64 %next, %n
  br i1 %more, label %loop, label %end
end:
  %r = phi i32 [ 3, %loop ]
  ret i32 %r
}
; i <= 255 of 8 bits, for a limit that is not known.
define internal i32 @maybe(i8 %limit) noinline {
entry:
  br label %loop
loop:
  %i = phi i8 [ 0, %entry ], [ %next, %loop ]
  %next = add i8 %i, 1
  %more = icmp ule i8 %next, %limit
  br i1 %more, label %loop, label %end
end:
  ret i32 5
}
define internal i32 @last(i32 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %next = add nuw nsw i32 %i, 1
  %square = mul i32 %next, %next
  %more = icmp slt i32 %square, %n
  br i1 %more, label %loop, label %end
end:
  ret i32 %next
}
; (Its first phi is the same number in every round, and is used after it.)
define internal i32 @same(i32 %x) noinline {
entry:
  br label %loop
loop:
  %y = phi i32 [ %x, %entry ], [ %y, %loop ]
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %next = add i32 %i, 1
  %more = icmp ult i32 %next, 40
  br i1 %more, label %loop, label %end
end:
  %r = mul i32 %y, 3
  ret i32 %r
}
define i32 @main() {
  call void @down(ptr @number, i32 9)
  %a = call i32 @up(ptr @number, i64 1)
  %b = call i32 @maybe(i8 9)
  %c = call i32 @last(i32 50)
  %d = add i32 %a, %b
  %e = add i32 %d, %c
  %f = call i32 @same(i32 %a)
  %g = mul i32 %a, 3
  %h = sub i32 %f, %g
  %k = add i32 %e, %h
  %r = sub i32 %k, 16
  ret i32 %r
}
