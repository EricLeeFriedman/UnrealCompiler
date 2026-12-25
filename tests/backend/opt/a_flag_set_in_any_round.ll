; A loop that copies and remembers whether it saw something is done in vectors, the flag too: as a byte it is from round to round, and
; what is asked of the elements decides it. With what it is before the loop, and in the elements that are left after the vectors.
; count 1: phi <8 x i16>
; count 4: = or <8 x i16>
target triple = "x86_64-pc-windows-msvc"

@from = internal global [40 x i16] zeroinitializer, align 16
@to = internal global [48 x i8] zeroinitializer, align 16

define i8 @narrow(ptr %to, ptr %from, i64 %n, i8 %known) noinline {
entry:
  %any = icmp sgt i64 %n, 0
  br i1 %any, label %loop, label %end
loop:
  %seen = phi i8 [ %known, %entry ], [ %seen.n, %loop ]
  %i = phi i64 [ 0, %entry ], [ %i.n, %loop ]
  %f = getelementptr i16, ptr %from, i64 %i
  %c = load i16, ptr %f, align 2
  %b = trunc i16 %c to i8
  %t = getelementptr i8, ptr %to, i64 %i
  store i8 %b, ptr %t, align 1
  %wide = icmp ugt i16 %c, 127
  %was = trunc i8 %seen to i1
  %either = or i1 %wide, %was
  %seen.n = zext i1 %either to i8
  %i.n = add nsw i64 %i, 1
  %more = icmp slt i64 %i.n, %n
  br i1 %more, label %loop, label %end
end:
  %r = phi i8 [ 2, %entry ], [ %seen.n, %loop ]
  ret i8 %r
}
define i64 @fill(i64 %n, i64 %wide_at) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i.n, %loop ]
  %f = getelementptr i16, ptr @from, i64 %i
  %t = getelementptr i8, ptr @to, i64 %i
  %k = trunc i64 %i to i16
  %here = icmp eq i64 %i, %wide_at
  %c = select i1 %here, i16 300, i16 %k
  store volatile i16 %c, ptr %f, align 2
  store volatile i8 99, ptr %t, align 1
  %i.n = add i64 %i, 1
  %more = icmp ult i64 %i.n, 40
  br i1 %more, label %loop, label %end
end:
  ret i64 %n
}
; (How many of the bytes are wrong.)
define i32 @check(i64 %n, i64 %wide_at) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i.n, %loop ]
  %bad = phi i32 [ 0, %entry ], [ %bad.n, %loop ]
  %t = getelementptr i8, ptr @to, i64 %i
  %b = load volatile i8, ptr %t, align 1
  %k = trunc i64 %i to i8
  %here = icmp eq i64 %i, %wide_at
  %c = select i1 %here, i8 44, i8 %k
  %copied = icmp slt i64 %i, %n
  %want = select i1 %copied, i8 %c, i8 99
  %wrong = icmp ne i8 %b, %want
  %w = zext i1 %wrong to i32
  %bad.n = add i32 %bad, %w
  %i.n = add i64 %i, 1
  %more = icmp ult i64 %i.n, 40
  br i1 %more, label %loop, label %end
end:
  ret i32 %bad
}
define i32 @one(i64 %n, i64 %wide_at, i8 %known, i8 %want) noinline {
  %a = call i64 @fill(i64 %n, i64 %wide_at)
  %r = call i8 @narrow(ptr @to, ptr @from, i64 %a, i8 %known)
  %bad = call i32 @check(i64 %n, i64 %wide_at)
  %other = icmp ne i8 %r, %want
  %o = zext i1 %other to i32
  %sum = add i32 %bad, %o
  ret i32 %sum
}
define i32 @main() {
  %a = call i32 @one(i64 35, i64 60, i8 0, i8 0)
  %b = call i32 @one(i64 35, i64 13, i8 0, i8 1)
  %c = call i32 @one(i64 35, i64 34, i8 0, i8 1)
  %d = call i32 @one(i64 35, i64 60, i8 1, i8 1)
  %e = call i32 @one(i64 35, i64 60, i8 2, i8 0)
  %f = call i32 @one(i64 5, i64 4, i8 0, i8 1)
  %g = call i32 @one(i64 0, i64 4, i8 0, i8 2)
  %h = call i32 @one(i64 32, i64 7, i8 0, i8 1)
  %s1 = add i32 %a, %b
  %s2 = add i32 %s1, %c
  %s3 = add i32 %s2, %d
  %s4 = add i32 %s3, %e
  %s5 = add i32 %s4, %f
  %s6 = add i32 %s5, %g
  %s7 = add i32 %s6, %h
  ret i32 %s7
}
