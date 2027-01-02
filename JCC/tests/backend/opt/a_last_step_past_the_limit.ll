; count 2: store <4 x i32>
; do { *p++ = 7; i += 4; } while (i < n): of 33 there are 9 rounds, of which the last is not a whole step. Counted without it there
; would be 8, which the vectors do, and the loop would be left without the last one.
target triple = "x86_64-pc-windows-msvc"

@limit = global i32 33
@numbers = global [16 x i32] zeroinitializer

define internal void @fill(ptr %p, i32 %n) {
entry:
  br label %loop

loop:
  %at = phi ptr [ %p, %entry ], [ %next, %loop ]
  %i = phi i32 [ 0, %entry ], [ %more, %loop ]
  store i32 7, ptr %at, align 4
  %next = getelementptr inbounds i8, ptr %at, i64 4
  %more = add nsw i32 %i, 4
  %again = icmp slt i32 %more, %n
  br i1 %again, label %loop, label %done

done:
  ret void
}

define i32 @main() {
  %n = load volatile i32, ptr @limit
  call void @fill(ptr @numbers, i32 %n)
  %eighth = load i32, ptr getelementptr inbounds (i8, ptr @numbers, i64 28)
  %ninth = load i32, ptr getelementptr inbounds (i8, ptr @numbers, i64 32)
  %tenth = load i32, ptr getelementptr inbounds (i8, ptr @numbers, i64 36)
  %a = icmp ne i32 %eighth, 7
  %b = icmp ne i32 %ninth, 7
  %c = icmp ne i32 %tenth, 0
  %d = or i1 %a, %b
  %e = or i1 %d, %c
  %r = zext i1 %e to i32
  ret i32 %r
}
