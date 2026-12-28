; expect: 0
; Two loops, one in the other, that start with the same block: what only the outer one changes stays as it is on the inner
; one's way back. Floats that both use, numbers of either, and a way out of each.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@from = internal global [6 x float] [float 1.0, float 2.0, float 2.5, float 4.0, float 9.0, float 9.5], align 16

; How many pairs i < j have from[j] <= from[i] + 2, and the sum of i * 16 + j over those with an even j.
define internal i64 @pairs(ptr %p, i32 %n) noinline {
entry:
  %a0 = load float, ptr %p, align 4
  %e0 = fadd float %a0, 2.0
  br label %head
head:
  %count = phi i64 [ 0, %entry ], [ %count.j, %back ], [ %count.i, %outer ]
  %sum = phi i64 [ 0, %entry ], [ %sum.j, %back ], [ %sum.i, %outer ]
  %j = phi i32 [ 1, %entry ], [ %j.next, %back ], [ %i.after, %outer ]
  %i = phi i64 [ 0, %entry ], [ %i, %back ], [ %i.wide, %outer ]
  %end = phi float [ %e0, %entry ], [ %end, %back ], [ %e, %outer ]
  %i.next = phi i32 [ 1, %entry ], [ %i.next, %back ], [ %i.after, %outer ]
  %jw = zext i32 %j to i64
  %pj = getelementptr inbounds float, ptr %p, i64 %jw
  %vj = load float, ptr %pj, align 4
  %near = fcmp ole float %vj, %end
  br i1 %near, label %in, label %outer
in:
  %count.in = add i64 %count, 1
  %odd = and i32 %j, 1
  %is.odd = icmp eq i32 %odd, 1
  br i1 %is.odd, label %back, label %even
even:
  %ih = mul i64 %i, 16
  %ij = add i64 %ih, %jw
  %sum.in = add i64 %sum, %ij
  br label %back
back:
  %count.j = phi i64 [ %count.in, %in ], [ %count.in, %even ]
  %sum.j = phi i64 [ %sum, %in ], [ %sum.in, %even ]
  %j.next = add i32 %j, 1
  %more = icmp ult i32 %j.next, %n
  br i1 %more, label %head, label %outer
outer:
  %count.i = phi i64 [ %count, %head ], [ %count.j, %back ]
  %sum.i = phi i64 [ %sum, %head ], [ %sum.j, %back ]
  %i.wide = zext i32 %i.next to i64
  %pi = getelementptr inbounds float, ptr %p, i64 %i.wide
  %vi = load float, ptr %pi, align 4
  %e = fadd float %vi, 2.0
  %i.after = add i32 %i.next, 1
  %again = icmp ult i32 %i.after, %n
  br i1 %again, label %head, label %done
done:
  %big = mul i64 %count.i, 1000
  %r = add i64 %big, %sum.i
  ret i64 %r
}

define i32 @main() {
  %r = call i64 @pairs(ptr @from, i32 6)
  %bad = icmp ne i64 %r, 6020
  %x = zext i1 %bad to i32
  ret i32 %x
}
