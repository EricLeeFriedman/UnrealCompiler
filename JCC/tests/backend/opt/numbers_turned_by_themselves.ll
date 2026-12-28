; expect: 0
; gone: <4 x float>
; count 4: fneg float
; Four numbers that lie apart, and get another sign on one of two ways, are used one by one after that. To put them together for one
; operation and take them apart again is more work than four.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@x = internal global [4 x float] [float 1.0, float 2.0, float 3.0, float 4.0], align 16
@y = internal global [4 x float] [float 2.0, float 4.0, float 6.0, float 8.0], align 16
@z = internal global [4 x float] [float 3.0, float 6.0, float 9.0, float 12.0], align 16
@w = internal global [4 x float] [float 4.0, float 8.0, float 12.0, float 16.0], align 16
@out = internal global [4 x float] zeroinitializer, align 16

define void @turn(ptr %x, ptr %y, ptr %z, ptr %w, ptr %out, i64 %i) noinline {
entry:
  %xp = getelementptr float, ptr %x, i64 %i
  %yp = getelementptr float, ptr %y, i64 %i
  %zp = getelementptr float, ptr %z, i64 %i
  %wp = getelementptr float, ptr %w, i64 %i
  %a = load float, ptr %xp, align 4
  %b = load float, ptr %yp, align 4
  %c = load float, ptr %zp, align 4
  %d = load float, ptr %wp, align 4
  %ab = fmul float %a, %b
  %cd = fmul float %c, %d
  %dot = fsub float %ab, %cd
  %below = fcmp olt float %dot, 0.0
  br i1 %below, label %other, label %join
other:
  %na = fneg float %a
  %nb = fneg float %b
  %nc = fneg float %c
  %nd = fneg float %d
  br label %join
join:
  %pa = phi float [ %a, %entry ], [ %na, %other ]
  %pb = phi float [ %b, %entry ], [ %nb, %other ]
  %pc = phi float [ %c, %entry ], [ %nc, %other ]
  %pd = phi float [ %d, %entry ], [ %nd, %other ]
  %s1 = fadd float %pa, %pb
  %s2 = fmul float %s1, %pc
  %s3 = fsub float %s2, %pd
  %op = getelementptr float, ptr %out, i64 %i
  store float %s3, ptr %op, align 4
  ret void
}

define i32 @main() {
  call void @turn(ptr @x, ptr @y, ptr @z, ptr @w, ptr @out, i64 1)
  %p = getelementptr float, ptr @out, i64 1
  %v = load float, ptr %p, align 4
  %bad = fcmp une float %v, 44.0
  %r = zext i1 %bad to i32
  ret i32 %r
}
