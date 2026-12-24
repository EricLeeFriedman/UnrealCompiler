; A loop that does the same to one element after the other does several at a time: bytes widened as they are copied, a sum, a fill,
; numbers of two arrays worked with. What is left over, and all of it when the arrays are too near each other, is done by the loop
; as it was. The last function goes on with what it stored itself, so it stays as it is.
; want: = load i64, ptr %v\d+, align 1
; want: store <8 x i16>
; count 5: = add <4 x i32>
; want: store <4 x i32> <i32 9, i32 9, i32 9, i32 9>
; want: = fmul <4 x float>
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@text = global [40 x i8] c"abcdefghijklmnopqrstuvwxyz0123456789ABC\FF"
@wide = global [44 x i16] zeroinitializer
@numbers = global [40 x i32] zeroinitializer
@ones = global [20 x float] zeroinitializer
@twos = global [20 x float] zeroinitializer

define void @widen(ptr %to, ptr %from, i32 %n) noinline {
entry:
  %any = icmp sgt i32 %n, 0
  br i1 %any, label %loop, label %end
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %at = sext i32 %i to i64
  %from.i = getelementptr i8, ptr %from, i64 %at
  %c = load i8, ptr %from.i
  %w = sext i8 %c to i16
  %to.i = getelementptr i16, ptr %to, i64 %at
  store i16 %w, ptr %to.i
  %next = add i32 %i, 1
  %more = icmp slt i32 %next, %n
  br i1 %more, label %loop, label %end
end:
  ret void
}

define i32 @sum(ptr %from, i32 %n) noinline {
entry:
  %any = icmp sgt i32 %n, 0
  br i1 %any, label %loop, label %end
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %s = phi i32 [ 5, %entry ], [ %s.next, %loop ]
  %at = sext i32 %i to i64
  %from.i = getelementptr i32, ptr %from, i64 %at
  %x = load i32, ptr %from.i
  %s.next = add i32 %s, %x
  %next = add i32 %i, 1
  %more = icmp slt i32 %next, %n
  br i1 %more, label %loop, label %end
end:
  %r = phi i32 [ 5, %entry ], [ %s.next, %loop ]
  ret i32 %r
}

define void @fill(ptr %from, ptr %to) noinline {
entry:
  %any = icmp ne ptr %from, %to
  br i1 %any, label %loop, label %end
loop:
  %p = phi ptr [ %from, %entry ], [ %next, %loop ]
  store i32 9, ptr %p
  %next = getelementptr i8, ptr %p, i64 4
  %more = icmp ne ptr %next, %to
  br i1 %more, label %loop, label %end
end:
  ret void
}

define void @scale(ptr %a, ptr %b, float %k, i64 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %next, %loop ]
  %a.i = getelementptr float, ptr %a, i64 %i
  %b.i = getelementptr float, ptr %b, i64 %i
  %x = load float, ptr %a.i
  %y = load float, ptr %b.i
  %m = fmul float %x, %k
  %z = fadd float %m, %y
  store float %z, ptr %a.i
  %next = add i64 %i, 1
  %more = icmp ult i64 %next, %n
  br i1 %more, label %loop, label %end
end:
  ret void
}

define void @powers(ptr %p, i64 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %next, %loop ]
  %p.i = getelementptr i32, ptr %p, i64 %i
  %x = load i32, ptr %p.i
  %y = add i32 %x, %x
  %p.next = getelementptr i8, ptr %p.i, i64 4
  store i32 %y, ptr %p.next
  %next = add i64 %i, 1
  %more = icmp ult i64 %next, %n
  br i1 %more, label %loop, label %end
end:
  ret void
}

define i32 @main() {
  call void @widen(ptr @wide, ptr @text, i32 40)
  %z = load i16, ptr getelementptr ([44 x i16], ptr @wide, i64 0, i64 25)
  %last = load i16, ptr getelementptr ([44 x i16], ptr @wide, i64 0, i64 39)
  %behind = load i16, ptr getelementptr ([44 x i16], ptr @wide, i64 0, i64 40)
  %z.ok = icmp eq i16 %z, 122
  %last.ok = icmp eq i16 %last, -1
  %behind.ok = icmp eq i16 %behind, 0
  ; Over itself: the third byte is read after the second number, which is there, was written.
  call void @widen(ptr @wide, ptr @wide, i32 9)
  %over = load i16, ptr getelementptr ([44 x i16], ptr @wide, i64 0, i64 2)
  %over.ok = icmp eq i16 %over, 0
  call void @fill(ptr @numbers, ptr getelementptr ([40 x i32], ptr @numbers, i64 0, i64 37))
  %sum = call i32 @sum(ptr @numbers, i32 40)
  %sum.ok = icmp eq i32 %sum, 338
  %none = call i32 @sum(ptr @numbers, i32 0)
  %none.ok = icmp eq i32 %none, 5
  store float 3.0, ptr getelementptr ([20 x float], ptr @ones, i64 0, i64 18)
  store float 0.5, ptr getelementptr ([20 x float], ptr @twos, i64 0, i64 18)
  call void @scale(ptr @ones, ptr @twos, float 2.0, i64 19)
  %f = load float, ptr getelementptr ([20 x float], ptr @ones, i64 0, i64 18)
  %f.ok = fcmp oeq float %f, 6.5
  store i32 1, ptr @numbers
  call void @powers(ptr @numbers, i64 20)
  %power = load i32, ptr getelementptr ([40 x i32], ptr @numbers, i64 0, i64 20)
  %power.ok = icmp eq i32 %power, 1048576
  %1 = and i1 %z.ok, %last.ok
  %2 = and i1 %1, %behind.ok
  %3 = and i1 %2, %over.ok
  %4 = and i1 %3, %sum.ok
  %5 = and i1 %4, %none.ok
  %6 = and i1 %5, %f.ok
  %7 = and i1 %6, %power.ok
  %code = select i1 %7, i32 0, i32 1
  ret i32 %code
}
