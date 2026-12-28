; not interpreted: llvm.vector.reduce.fadd and fmul
; Sums and products of the elements of a vector, one after another from a number, against the same written out.
target triple = "x86_64-pc-windows-msvc"

@f = global [8 x float] [float 0x3FB99999A0000000, float 1.0e8, float -3.5, float 0x3FD5555560000000, float -1.0e8, float 7.25, float 0x3F50624DE0000000, float 2.0]
@d = global [4 x double] [double 0.1, double 1.0e17, double -1.0e17, double 0.3]

declare float @llvm.vector.reduce.fadd.v4f32(float, <4 x float>)
declare float @llvm.vector.reduce.fadd.v8f32(float, <8 x float>)
declare float @llvm.vector.reduce.fmul.v2f32(float, <2 x float>)
declare double @llvm.vector.reduce.fadd.v2f64(double, <2 x double>)
declare double @llvm.vector.reduce.fmul.v4f64(double, <4 x double>)

define float @chain(i32 %count, float %start, i1 %product) noinline {
entry:
  br label %next
next:
  %i = phi i32 [ 0, %entry ], [ %more, %next ]
  %sum = phi float [ %start, %entry ], [ %new, %next ]
  %p = getelementptr [8 x float], ptr @f, i64 0, i32 %i
  %x = load float, ptr %p
  %plus = fadd float %sum, %x
  %times = fmul float %sum, %x
  %new = select i1 %product, float %times, float %plus
  %more = add i32 %i, 1
  %end = icmp eq i32 %more, %count
  br i1 %end, label %done, label %next
done:
  ret float %new
}

define double @chain_double(i32 %count, double %start, i1 %product) noinline {
entry:
  br label %next
next:
  %i = phi i32 [ 0, %entry ], [ %more, %next ]
  %sum = phi double [ %start, %entry ], [ %new, %next ]
  %p = getelementptr [4 x double], ptr @d, i64 0, i32 %i
  %x = load double, ptr %p
  %plus = fadd double %sum, %x
  %times = fmul double %sum, %x
  %new = select i1 %product, double %times, double %plus
  %more = add i32 %i, 1
  %end = icmp eq i32 %more, %count
  br i1 %end, label %done, label %next
done:
  ret double %new
}

define i32 @main() {
  %v2 = load <2 x float>, ptr @f
  %v4 = load <4 x float>, ptr @f
  %v8 = load <8 x float>, ptr @f
  %w2 = load <2 x double>, ptr @d
  %w4 = load <4 x double>, ptr @d
  %a = call float @llvm.vector.reduce.fadd.v4f32(float 0.5, <4 x float> %v4)
  %b = call float @llvm.vector.reduce.fadd.v8f32(float -0.0, <8 x float> %v8)
  %c = call float @llvm.vector.reduce.fmul.v2f32(float 3.0, <2 x float> %v2)
  %d = call double @llvm.vector.reduce.fadd.v2f64(double 0.7, <2 x double> %w2)
  %e = call double @llvm.vector.reduce.fmul.v4f64(double 1.1, <4 x double> %w4)
  %a2 = call float @chain(i32 4, float 0.5, i1 false)
  %b2 = call float @chain(i32 8, float -0.0, i1 false)
  %c2 = call float @chain(i32 2, float 3.0, i1 true)
  %d2 = call double @chain_double(i32 2, double 0.7, i1 false)
  %e2 = call double @chain_double(i32 4, double 1.1, i1 true)
  %a3 = fcmp une float %a, %a2
  %b3 = fcmp une float %b, %b2
  %c3 = fcmp une float %c, %c2
  %d3 = fcmp une double %d, %d2
  %e3 = fcmp une double %e, %e2
  %1 = select i1 %a3, i32 1, i32 0
  %2 = select i1 %b3, i32 2, i32 %1
  %3 = select i1 %c3, i32 3, i32 %2
  %4 = select i1 %d3, i32 4, i32 %3
  %5 = select i1 %e3, i32 5, i32 %4
  ret i32 %5
}
