; What a round of a loop loads from where the round before stored it stays in a register, and is loaded once before the
; loop: not when something else in the loop may write there. What guards a loop is known in it, a call of a function that
; only makes a number is made once, and what becomes a constant late folds.
; count 1: = phi float
; count 2: = load float, ptr %v[0-9]+, align 4$
; count 2: = load i32
; count 1: call i32 @mixed
target triple = "x86_64-pc-windows-msvc"

@x = global [4 x float] [float 1.0, float 2.0, float 3.0, float 4.0], align 16
@total = global float 0.5, align 4
@cells = global [4 x i32] [i32 1, i32 2, i32 3, i32 4]

define void @sum(ptr %total, ptr %x, i64 %n) noinline {
entry:
  %some = icmp sgt i64 %n, 0
  br i1 %some, label %loop, label %end
loop:
  %i = phi i64 [ 0, %entry ], [ %i1, %loop ]
  %t = load float, ptr %total, align 4
  %p = getelementptr inbounds float, ptr %x, i64 %i
  %v = load float, ptr %p, align 4
  %t1 = fadd float %t, %v
  store float %t1, ptr %total, align 4
  %i1 = add nsw i64 %i, 1
  %more = icmp slt i64 %i1, %n
  br i1 %more, label %loop, label %end
end:
  ret void
}
; The store of the round may be where the count is.
define void @fill(ptr %count, ptr %p, i64 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i1, %loop ]
  %c = load i32, ptr %count
  %c1 = add i32 %c, 1
  store i32 %c1, ptr %count
  %q = getelementptr inbounds i32, ptr %p, i64 %i
  store i32 7, ptr %q
  %i1 = add nsw i64 %i, 1
  %more = icmp slt i64 %i1, %n
  br i1 %more, label %loop, label %end
end:
  ret void
}
define i32 @mixed(i32 %a) noinline {
  %b = mul i32 %a, 7
  %c = xor i32 %b, 5
  ret i32 %c
}
; The inner loop's guard is the outer one's.
define i32 @twice(i32 %n) noinline {
entry:
  %some = icmp sgt i32 %n, 0
  br i1 %some, label %outer, label %end
outer:
  %i = phi i32 [ 0, %entry ], [ %i1, %next ]
  %s = phi i32 [ 0, %entry ], [ %s2, %next ]
  %again = icmp sgt i32 %n, 0
  br i1 %again, label %inner, label %next
inner:
  %j = phi i32 [ 0, %outer ], [ %j1, %inner ]
  %t = phi i32 [ %s, %outer ], [ %t1, %inner ]
  %k = call i32 @mixed(i32 %n)
  %t1 = add i32 %t, %k
  %j1 = add nsw i32 %j, 1
  %m = icmp slt i32 %j1, %n
  br i1 %m, label %inner, label %next
next:
  %s2 = phi i32 [ %s, %outer ], [ %t1, %inner ]
  %i1 = add nsw i32 %i, 1
  %o = icmp slt i32 %i1, %n
  br i1 %o, label %outer, label %end
end:
  %r = phi i32 [ 0, %entry ], [ %s2, %next ]
  ret i32 %r
}
define i32 @main() {
  call void @sum(ptr @total, ptr @x, i64 4)
  %t = load float, ptr @total, align 4
  %ok0 = fcmp oeq float %t, 10.5
  %second = getelementptr i8, ptr @cells, i64 4
  call void @fill(ptr %second, ptr @cells, i64 4)
  %c = load i32, ptr %second
  %ok1 = icmp eq i32 %c, 9
  %w = call i32 @twice(i32 3)
  %ok2 = icmp eq i32 %w, 144
  %a = and i1 %ok0, %ok1
  %b = and i1 %a, %ok2
  %fail = xor i1 %b, true
  %code = zext i1 %fail to i32
  ret i32 %code
}
