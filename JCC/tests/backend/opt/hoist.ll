; What does not change in a loop is computed before it; what might fault, or might change, stays where it is.
; want: mul i32 %v1, %v2\n  br label %b\d+\nb\d+:\n  %v\d+ = phi
; want: sdiv i32 %v\d+, 7\n  br label
; count 1: mul i32 %v1, %v2
target triple = "x86_64-pc-windows-msvc"

@cells = global [8 x i32] [i32 5, i32 9, i32 2, i32 0, i32 7, i32 1, i32 1, i32 1]
@limit = global i32 4
@zero = global i32 0

; The product leaves both loops.
define i32 @product(i32 %a, i32 %b, i32 %n) noinline {
entry:
  br label %outer
outer:
  %i = phi i32 [ 0, %entry ], [ %i2, %after ]
  %s = phi i32 [ 0, %entry ], [ %s2, %after ]
  br label %inner
inner:
  %j = phi i32 [ 0, %outer ], [ %j2, %inner ]
  %s1 = phi i32 [ %s, %outer ], [ %s2, %inner ]
  %p = mul i32 %a, %b
  %q = xor i32 %p, %j
  %s2 = add i32 %s1, %q
  %j2 = add i32 %j, 1
  %more = icmp slt i32 %j2, %n
  br i1 %more, label %inner, label %after
after:
  %i2 = add i32 %i, 1
  %again = icmp slt i32 %i2, 3
  br i1 %again, label %outer, label %end
end:
  ret i32 %s2
}

; The address is null when no round reads through it, and the divisor 0 when none divides by it.
define i32 @only_sometimes(ptr %p, i32 %by, i32 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %i2, %next ]
  %s = phi i32 [ 1, %entry ], [ %s3, %next ]
  %is = icmp ne i32 %by, 0
  br i1 %is, label %use, label %next
use:
  %v = load i32, ptr %p
  %d = sdiv i32 %v, %by
  %e = sdiv i32 %by, 7
  %s1 = add i32 %s, %d
  %s2 = add i32 %s1, %e
  br label %next
next:
  %s3 = phi i32 [ %s, %loop ], [ %s2, %use ]
  %i2 = add i32 %i, 1
  %more = icmp slt i32 %i2, %n
  br i1 %more, label %loop, label %end
end:
  ret i32 %s3
}

; The limit is written in the loop, by a store that may reach it and by a function that is called.
define i32 @moving(ptr %p, i32 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %i2, %loop ]
  %s = phi i32 [ 0, %entry ], [ %s2, %loop ]
  %v = load i32, ptr @limit
  %s2 = add i32 %s, %v
  %up = add i32 %v, 1
  store i32 %up, ptr %p
  %i2 = add i32 %i, 1
  %more = icmp slt i32 %i2, %n
  br i1 %more, label %loop, label %end
end:
  ret i32 %s2
}
define void @reset() noinline {
  store i32 100, ptr @limit
  ret void
}
define i32 @calls(i32 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %i2, %loop ]
  %s = phi i32 [ 0, %entry ], [ %s2, %loop ]
  %v = load i32, ptr @limit
  %s2 = add i32 %s, %v
  call void @reset()
  %i2 = add i32 %i, 1
  %more = icmp slt i32 %i2, %n
  br i1 %more, label %loop, label %end
end:
  ret i32 %s2
}

; Two ways into a loop that has something to compute before it, each with a value of its own.
define i32 @two_ways(i1 %which, i32 %a, i32 %b) noinline {
entry:
  br i1 %which, label %one, label %other
one:
  store i32 1, ptr @zero
  br label %loop
other:
  store i32 2, ptr @zero
  br label %loop
loop:
  %i = phi i32 [ 0, %one ], [ 5, %other ], [ %i2, %loop ]
  %s = phi i32 [ 100, %one ], [ %a, %other ], [ %s2, %loop ]
  %k = load i32, ptr @zero
  %m = mul i32 %b, %k
  %s2 = add i32 %s, %m
  %i2 = add i32 %i, 1
  %more = icmp slt i32 %i2, 8
  br i1 %more, label %loop, label %end
end:
  ret i32 %s2
}

define i32 @main() {
  %a = call i32 @product(i32 6, i32 7, i32 4)
  %b = call i32 @only_sometimes(ptr null, i32 0, i32 3)
  %c = call i32 @only_sometimes(ptr @cells, i32 14, i32 3)
  %d = call i32 @moving(ptr @limit, i32 3)
  %e = call i32 @calls(i32 3)
  %f = call i32 @two_ways(i1 true, i32 7, i32 3)
  %g = call i32 @two_ways(i1 false, i32 7, i32 3)
  %a1 = icmp eq i32 %a, 498
  %b1 = icmp eq i32 %b, 1
  %c1 = icmp eq i32 %c, 7
  %d1 = icmp eq i32 %d, 15
  %e1 = icmp eq i32 %e, 207
  %f1 = icmp eq i32 %f, 124
  %g1 = icmp eq i32 %g, 25
  %x1 = and i1 %a1, %b1
  %x2 = and i1 %x1, %c1
  %x3 = and i1 %x2, %d1
  %x4 = and i1 %x3, %e1
  %x5 = and i1 %x4, %f1
  %x6 = and i1 %x5, %g1
  %r = select i1 %x6, i32 0, i32 1
  ret i32 %r
}
