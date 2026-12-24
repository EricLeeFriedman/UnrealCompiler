; What was loaded before a call of a function that writes nothing its caller sees is still known after it, and leaves a loop
; with such a call in it. One that writes through a pointer, or calls what does, or may not come back, is another matter.
target triple = "x86_64-pc-windows-msvc"

%table = type { ptr, ptr, i32 }

@numbers = internal global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16
@weights = internal global [4 x i32] [i32 10, i32 20, i32 30, i32 40], align 16
@counter = internal global i32 0, align 4

define internal i32 @find(ptr %t, i32 %key) noinline {
entry:
  %copy = alloca [4 x i32], align 16
  %from = load ptr, ptr %t, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %copy, ptr align 4 %from, i64 16, i1 false)
  %last = getelementptr inbounds [4 x i32], ptr %copy, i64 0, i64 3
  store i32 %key, ptr %last, align 4
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %w = zext i32 %i to i64
  %p = getelementptr inbounds [4 x i32], ptr %copy, i64 0, i64 %w
  %v = load i32, ptr %p, align 4
  %next = add i32 %i, 1
  %same = icmp eq i32 %v, %key
  br i1 %same, label %done, label %loop
done:
  ret i32 %i
}
define internal i32 @find_and_count(ptr %t, i32 %key) noinline {
  %c = load i32, ptr @counter, align 4
  %d = add i32 %c, 1
  store i32 %d, ptr @counter, align 4
  %r = call i32 @find(ptr %t, i32 %key)
  ret i32 %r
}
; It gives the table other weights.
define internal void @swap(ptr %t, ptr %weights) noinline {
  %p = getelementptr inbounds %table, ptr %t, i64 0, i32 1
  store ptr %weights, ptr %p, align 8
  ret void
}
define internal i32 @swap_deep(ptr %t, ptr %weights) noinline {
  call void @swap(ptr %t, ptr %weights)
  ret i32 0
}
define internal i32 @spin_or(i32 %x) noinline {
entry:
  %never = icmp eq i32 %x, 0
  br i1 %never, label %spin, label %out
spin:
  br label %spin
out:
  ret i32 %x
}

define i32 @sum(ptr %t) noinline {
entry:
  %n.at = getelementptr inbounds %table, ptr %t, i64 0, i32 2
  %weights.at = getelementptr inbounds %table, ptr %t, i64 0, i32 1
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %sum = phi i32 [ 0, %entry ], [ %sum.next, %loop ]
  %key = add i32 %i, 1
  %at = call i32 @find(ptr %t, i32 %key)
  %weights = load ptr, ptr %weights.at, align 8
  %w = zext i32 %at to i64
  %p = getelementptr inbounds i32, ptr %weights, i64 %w
  %v = load i32, ptr %p, align 4
  %sum.next = add i32 %sum, %v
  %next = add i32 %i, 1
  %n = load i32, ptr %n.at, align 8
  %more = icmp ult i32 %next, %n
  br i1 %more, label %loop, label %done
done:
  ret i32 %sum.next
}
; Counted, though what is counted is looked at before and after.
define i32 @counted(ptr %t) noinline {
  %a = load i32, ptr @counter, align 4
  %x = call i32 @find_and_count(ptr %t, i32 2)
  %b = load i32, ptr @counter, align 4
  %y = call i32 @find(ptr %t, i32 2)
  %c = load i32, ptr @counter, align 4
  %d = sub i32 %b, %a
  %e = sub i32 %c, %b
  %f = mul i32 %e, 100
  %r = add i32 %d, %f
  ret i32 %r
}
define i32 @swapped(ptr %t, ptr %weights) noinline {
  %at = getelementptr inbounds %table, ptr %t, i64 0, i32 1
  %a = load ptr, ptr %at, align 8
  %x = call i32 @swap_deep(ptr %t, ptr %weights)
  %b = load ptr, ptr %at, align 8
  %v = load i32, ptr %a, align 4
  %w = load i32, ptr %b, align 4
  %d = sub i32 %v, %w
  ret i32 %d
}
define i32 @guarded(ptr %p, i32 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %x = call i32 @spin_or(i32 %n)
  %v = load i32, ptr %p, align 4
  %next = add i32 %i, %v
  %more = icmp ult i32 %next, %x
  br i1 %more, label %loop, label %done
done:
  ret i32 %next
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

define i32 @main() {
  %t = alloca %table, align 8
  store ptr @numbers, ptr %t, align 8
  %w = getelementptr inbounds %table, ptr %t, i64 0, i32 1
  store ptr @weights, ptr %w, align 8
  %n = getelementptr inbounds %table, ptr %t, i64 0, i32 2
  store i32 4, ptr %n, align 8
  %a = call i32 @sum(ptr %t)
  %a.wrong = icmp ne i32 %a, 100
  %b = call i32 @counted(ptr %t)
  %b.wrong = icmp ne i32 %b, 1
  %c = call i32 @swapped(ptr %t, ptr @numbers)
  %c.wrong = icmp ne i32 %c, 9
  %d = call i32 @guarded(ptr @numbers, i32 5)
  %d.wrong = icmp ne i32 %d, 5
  %1 = or i1 %a.wrong, %b.wrong
  %2 = or i1 %1, %c.wrong
  %3 = or i1 %2, %d.wrong
  %r = zext i1 %3 to i32
  ret i32 %r
}
