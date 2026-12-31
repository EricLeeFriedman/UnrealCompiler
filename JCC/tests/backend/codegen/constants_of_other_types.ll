; Vectors and numbers written as the bits of a constant of another type, which is how clang writes a vector of shorts
; where the program has a vector of 64-bit numbers. The exit status is the check that failed.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

@one = internal global i64 1, align 8
@out = internal global <2 x i64> zeroinitializer, align 16
@made = internal global [2 x <2 x i64>] [<2 x i64> bitcast (<4 x i32> <i32 1, i32 2, i32 3, i32 4> to <2 x i64>), <2 x i64> bitcast (<4 x float> <float 1.0, float 2.0, float 0.0, float -1.0> to <2 x i64>)], align 16

define internal i64 @element(ptr %p, i64 %i) noinline {
  %at = getelementptr inbounds i64, ptr %p, i64 %i
  %v = load volatile i64, ptr %at, align 8
  ret i64 %v
}

define internal <4 x float> @same(<4 x float> %v) noinline {
  ret <4 x float> %v
}

define i32 @main() {
  store <2 x i64> bitcast (<8 x i16> <i16 2608, i16 0, i16 1, i16 0, i16 -1, i16 undef, i16 0, i16 2> to <2 x i64>), ptr @out, align 16
  %a = call i64 @element(ptr @out, i64 0)
  %a.ok = icmp eq i64 %a, 4294969904
  br i1 %a.ok, label %second, label %bad1
second:
  %b = call i64 @element(ptr @out, i64 1)
  %b.high = lshr i64 %b, 32
  %b.ok = icmp eq i64 %b.high, 131072
  br i1 %b.ok, label %third, label %bad2
third:
  %c = call i64 @element(ptr @made, i64 1)
  %c.ok = icmp eq i64 %c, 17179869187
  br i1 %c.ok, label %fourth, label %bad3
fourth:
  %d = call i64 @element(ptr @made, i64 2)
  %d.ok = icmp eq i64 %d, 4611686019492741120
  br i1 %d.ok, label %fifth, label %bad4
fifth:
  %e = call <4 x float> @same(<4 x float> bitcast (<2 x i64> <i64 4611686019492741120, i64 0> to <4 x float>))
  %e1 = extractelement <4 x float> %e, i32 1
  %e.ok = fcmp oeq float %e1, 2.0
  br i1 %e.ok, label %sixth, label %bad5
sixth:
  store double bitcast (<2 x i32> <i32 0, i32 1072693248> to double), ptr @out, align 16
  %f = load volatile double, ptr @out, align 16
  %f.ok = fcmp oeq double %f, 1.0
  br i1 %f.ok, label %seventh, label %bad6
; (Truth values, a bit each, the lowest first: LLVM -O2 writes them so where a program looks at single bits of a vector.)
seventh:
  %first = load volatile i64, ptr @one, align 8
  %some = icmp eq i64 %first, 1
  br i1 %some, label %left, label %right
left:
  br label %eighth
right:
  br label %eighth
eighth:
  %bits = phi <16 x i1> [ bitcast (<2 x i8> <i8 34, i8 -4> to <16 x i1>), %left ], [ zeroinitializer, %right ]
  %g = bitcast <16 x i1> %bits to i16
  %g.ok = icmp eq i16 %g, -990
  br i1 %g.ok, label %ninth, label %bad7
ninth:
  %bit9 = extractelement <16 x i1> %bits, i32 9
  %bit10 = extractelement <16 x i1> %bits, i32 10
  %not9 = xor i1 %bit9, true
  %h.ok = and i1 %not9, %bit10
  br i1 %h.ok, label %good, label %bad8
good:
  ret i32 0
bad1:
  ret i32 1
bad2:
  ret i32 2
bad3:
  ret i32 3
bad4:
  ret i32 4
bad5:
  ret i32 5
bad6:
  ret i32 6
bad7:
  ret i32 7
bad8:
  ret i32 8
}
