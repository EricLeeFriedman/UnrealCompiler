; Two conditions in a loop that lead to the same return, one of them known and never going there: the block that returns has
; one way to it, and is written once.
target triple = "x86_64-pc-windows-msvc"

define i32 @find(ptr %p, i32 %n, i32 %what) noinline {
entry:
  br label %head
head:
  %i = phi i32 [ 0, %entry ], [ %next, %back ]
  %at = getelementptr inbounds i32, ptr %p, i32 %i
  %x = load i32, ptr %at, align 4
  %same = icmp eq i32 %x, %what
  br i1 %same, label %found, label %middle
middle:
  br i1 false, label %found, label %back
back:
  %next = add i32 %i, 1
  %more = icmp slt i32 %next, %n
  br i1 %more, label %head, label %none
found:
  ret i32 %i
none:
  ret i32 -1
}

@numbers = private constant [4 x i32] [i32 3, i32 5, i32 7, i32 9]

define i32 @main() {
entry:
  %a = call i32 @find(ptr @numbers, i32 4, i32 7)
  %b = call i32 @find(ptr @numbers, i32 4, i32 8)
  %good_a = icmp eq i32 %a, 2
  %good_b = icmp eq i32 %b, -1
  %good = and i1 %good_a, %good_b
  %status = select i1 %good, i32 0, i32 1
  ret i32 %status
}
