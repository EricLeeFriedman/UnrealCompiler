; A number that moves until it comes to one of two limits, in a loop that keeps the limits in registers: they are compared there, not
; copied first, and the product is made in the register of the sum it is used up for.
; optimized bytes 1: 0f28e3f30f59e6f3420f5824890f2efc76
target triple = "x86_64-pc-windows-msvc"
@p = internal global [4 x float] [float 1.0, float 48.0, float -49.0, float 0.0], align 16
@v = internal global [4 x float] [float 8.0, float 160.0, float -128.0, float 0.0], align 16

define void @move(ptr %p, ptr %v, i32 %n) noinline {
  br label %loop
loop:
  %i = phi i32 [ 0, %0 ], [ %j, %put ]
  %at = zext i32 %i to i64
  %pa = getelementptr float, ptr %p, i64 %at
  %va = getelementptr float, ptr %v, i64 %at
  %x = load float, ptr %pa
  %y = load float, ptr %va
  %step = fmul float %y, 0x3F90000000000000
  %to = fadd float %x, %step
  %low = fcmp olt float %to, -5.000000e+01
  br i1 %low, label %turn, label %up
up:
  %high = fcmp ogt float %to, 5.000000e+01
  br i1 %high, label %turn, label %put
turn:
  %limit = phi float [ -5.000000e+01, %loop ], [ 5.000000e+01, %up ]
  %back = fneg float %y
  store float %back, ptr %va
  br label %put
put:
  %new = phi float [ %to, %up ], [ %limit, %turn ]
  store float %new, ptr %pa
  %j = add i32 %i, 1
  %more = icmp ult i32 %j, %n
  br i1 %more, label %loop, label %done
done:
  ret void
}

define i32 @main() {
  call void @move(ptr @p, ptr @v, i32 4)
  call void @move(ptr @p, ptr @v, i32 4)
  %a = load <4 x float>, ptr @p
  %b = load <4 x float>, ptr @v
  %x = fcmp une <4 x float> %a, <float 1.25, float 47.5, float -48.0, float 0.0>
  %y = fcmp une <4 x float> %b, <float 8.0, float -160.0, float 128.0, float 0.0>
  %z = or <4 x i1> %x, %y
  %w = sext <4 x i1> %z to <4 x i32>
  %w0 = extractelement <4 x i32> %w, i32 0
  %w1 = extractelement <4 x i32> %w, i32 1
  %w2 = extractelement <4 x i32> %w, i32 2
  %w3 = extractelement <4 x i32> %w, i32 3
  %r0 = or i32 %w0, %w1
  %r1 = or i32 %w2, %w3
  %r = or i32 %r0, %r1
  %e = and i32 %r, 1
  ret i32 %e
}
