; A number of one bit that is set is below one that is not, when it is compared with its sign: it is minus one.
target triple = "x86_64-pc-windows-msvc"
define internal i32 @below(i32 %x) noinline {
entry:
  br label %loop
loop:
  %bit = phi i1 [ false, %entry ], [ %bit, %loop ]
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %sum = phi i32 [ 0, %entry ], [ %sum.next, %loop ]
  %less = icmp slt i1 %bit, true
  %more = icmp sgt i1 %bit, true
  %l = zext i1 %less to i32
  %m = select i1 %more, i32 16, i32 0
  %r = or i32 %l, %m
  %sum.next = add i32 %sum, %r
  %next = add i32 %i, 1
  %on = icmp ne i32 %next, %x
  br i1 %on, label %loop, label %end
end:
  ret i32 %sum.next
}
define i32 @main() {
  %a = call i32 @below(i32 3)
  %wrong = icmp ne i32 %a, 48
  %code = zext i1 %wrong to i32
  ret i32 %code
}
