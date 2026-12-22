; not interpreted: the interpreter has no atomic operation on 128 bits, and other forms here are not in it either.
;
; Forms no frontend writes often: atomicrmw on i128, half and pointers, llvm.frexp, llvm.is.fpclass on
; half and vectors, llvm.maximum, reductions of floating point, the rounding mode, 32-bit pointers,
; strict floating point and halves with F16C. The number of the check that fails is the exit status, 255 for all from 255.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@one = internal global i32 1
declare <4 x i1> @llvm.is.fpclass.v4f32(<4 x float>, i32 immarg)
declare double @llvm.canonicalize.f64(double)
declare double @llvm.experimental.constrained.fadd.f64(double, double, metadata, metadata)
declare double @llvm.experimental.constrained.sqrt.f64(double, metadata, metadata)
declare double @llvm.maximum.f64(double, double)
declare double @llvm.minimum.f64(double, double)
declare float @llvm.maximum.f32(float, float)
declare float @llvm.minimum.f32(float, float)
declare float @llvm.vector.reduce.fadd.v4f32(float, <4 x float>)
declare float @llvm.vector.reduce.fmax.v4f32(<4 x float>)
declare float @llvm.vector.reduce.fmaximum.v4f32(<4 x float>)
declare float @llvm.vector.reduce.fmin.v4f32(<4 x float>)
declare float @llvm.vector.reduce.fmul.v4f32(float, <4 x float>)
declare i1 @llvm.allow.runtime.check(metadata)
declare i1 @llvm.experimental.constrained.fcmp.f64(double, double, metadata, metadata)
declare i1 @llvm.is.fpclass.f16(half, i32 immarg)
declare i32 @llvm.experimental.constrained.fptosi.i32.f64(double, metadata)
declare i32 @llvm.get.rounding()
declare i64 @llvm.x86.sse2.cvtsd2si64(<2 x double>)
declare void @llvm.eh.unwind.init()
declare void @llvm.set.rounding(i32)
declare { <2 x float>, <2 x i32> } @llvm.frexp.v2f32.v2i32(<2 x float>)
declare { double, i32 } @llvm.frexp.f64.i32(double)
declare { float, i32 } @llvm.frexp.f32.i32(float)
declare { half, i32 } @llvm.frexp.f16.i32(half)

define internal i128 @wide1(ptr %p, i128 %v) {
  %r = atomicrmw xchg ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide2(ptr %p, i128 %v) {
  %r = atomicrmw xchg ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide3(ptr %p, i128 %v) {
  %r = atomicrmw xchg ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide4(ptr %p, i128 %v) {
  %r = atomicrmw xchg ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide5(ptr %p, i128 %v) {
  %r = atomicrmw add ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide6(ptr %p, i128 %v) {
  %r = atomicrmw add ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide7(ptr %p, i128 %v) {
  %r = atomicrmw add ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide8(ptr %p, i128 %v) {
  %r = atomicrmw add ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide9(ptr %p, i128 %v) {
  %r = atomicrmw sub ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide10(ptr %p, i128 %v) {
  %r = atomicrmw sub ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide11(ptr %p, i128 %v) {
  %r = atomicrmw sub ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide12(ptr %p, i128 %v) {
  %r = atomicrmw sub ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide13(ptr %p, i128 %v) {
  %r = atomicrmw and ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide14(ptr %p, i128 %v) {
  %r = atomicrmw and ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide15(ptr %p, i128 %v) {
  %r = atomicrmw and ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide16(ptr %p, i128 %v) {
  %r = atomicrmw and ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide17(ptr %p, i128 %v) {
  %r = atomicrmw nand ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide18(ptr %p, i128 %v) {
  %r = atomicrmw nand ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide19(ptr %p, i128 %v) {
  %r = atomicrmw nand ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide20(ptr %p, i128 %v) {
  %r = atomicrmw nand ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide21(ptr %p, i128 %v) {
  %r = atomicrmw or ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide22(ptr %p, i128 %v) {
  %r = atomicrmw or ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide23(ptr %p, i128 %v) {
  %r = atomicrmw or ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide24(ptr %p, i128 %v) {
  %r = atomicrmw or ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide25(ptr %p, i128 %v) {
  %r = atomicrmw xor ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide26(ptr %p, i128 %v) {
  %r = atomicrmw xor ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide27(ptr %p, i128 %v) {
  %r = atomicrmw xor ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide28(ptr %p, i128 %v) {
  %r = atomicrmw xor ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide29(ptr %p, i128 %v) {
  %r = atomicrmw max ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide30(ptr %p, i128 %v) {
  %r = atomicrmw max ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide31(ptr %p, i128 %v) {
  %r = atomicrmw max ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide32(ptr %p, i128 %v) {
  %r = atomicrmw max ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide33(ptr %p, i128 %v) {
  %r = atomicrmw min ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide34(ptr %p, i128 %v) {
  %r = atomicrmw min ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide35(ptr %p, i128 %v) {
  %r = atomicrmw min ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide36(ptr %p, i128 %v) {
  %r = atomicrmw min ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide37(ptr %p, i128 %v) {
  %r = atomicrmw umax ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide38(ptr %p, i128 %v) {
  %r = atomicrmw umax ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide39(ptr %p, i128 %v) {
  %r = atomicrmw umax ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide40(ptr %p, i128 %v) {
  %r = atomicrmw umax ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide41(ptr %p, i128 %v) {
  %r = atomicrmw umin ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide42(ptr %p, i128 %v) {
  %r = atomicrmw umin ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide43(ptr %p, i128 %v) {
  %r = atomicrmw umin ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal i128 @wide44(ptr %p, i128 %v) {
  %r = atomicrmw umin ptr %p, i128 %v seq_cst, align 16
  ret i128 %r
}

define internal half @fp45(ptr %p, half %v) {
  %r = atomicrmw xchg ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp46(ptr %p, half %v) {
  %r = atomicrmw xchg ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp47(ptr %p, half %v) {
  %r = atomicrmw xchg ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp48(ptr %p, half %v) {
  %r = atomicrmw xchg ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp49(ptr %p, half %v) {
  %r = atomicrmw fadd ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp50(ptr %p, half %v) {
  %r = atomicrmw fadd ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp51(ptr %p, half %v) {
  %r = atomicrmw fadd ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp52(ptr %p, half %v) {
  %r = atomicrmw fadd ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp53(ptr %p, half %v) {
  %r = atomicrmw fsub ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp54(ptr %p, half %v) {
  %r = atomicrmw fsub ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp55(ptr %p, half %v) {
  %r = atomicrmw fsub ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp56(ptr %p, half %v) {
  %r = atomicrmw fsub ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp57(ptr %p, half %v) {
  %r = atomicrmw fmax ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp58(ptr %p, half %v) {
  %r = atomicrmw fmax ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp59(ptr %p, half %v) {
  %r = atomicrmw fmax ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp60(ptr %p, half %v) {
  %r = atomicrmw fmax ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp61(ptr %p, half %v) {
  %r = atomicrmw fmin ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp62(ptr %p, half %v) {
  %r = atomicrmw fmin ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp63(ptr %p, half %v) {
  %r = atomicrmw fmin ptr %p, half %v seq_cst
  ret half %r
}

define internal half @fp64(ptr %p, half %v) {
  %r = atomicrmw fmin ptr %p, half %v seq_cst
  ret half %r
}

define internal float @fp65(ptr %p, float %v) {
  %r = atomicrmw xchg ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp66(ptr %p, float %v) {
  %r = atomicrmw xchg ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp67(ptr %p, float %v) {
  %r = atomicrmw xchg ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp68(ptr %p, float %v) {
  %r = atomicrmw xchg ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp69(ptr %p, float %v) {
  %r = atomicrmw fadd ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp70(ptr %p, float %v) {
  %r = atomicrmw fadd ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp71(ptr %p, float %v) {
  %r = atomicrmw fadd ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp72(ptr %p, float %v) {
  %r = atomicrmw fadd ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp73(ptr %p, float %v) {
  %r = atomicrmw fsub ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp74(ptr %p, float %v) {
  %r = atomicrmw fsub ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp75(ptr %p, float %v) {
  %r = atomicrmw fsub ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp76(ptr %p, float %v) {
  %r = atomicrmw fsub ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp77(ptr %p, float %v) {
  %r = atomicrmw fmax ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp78(ptr %p, float %v) {
  %r = atomicrmw fmax ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp79(ptr %p, float %v) {
  %r = atomicrmw fmax ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp80(ptr %p, float %v) {
  %r = atomicrmw fmax ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp81(ptr %p, float %v) {
  %r = atomicrmw fmin ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp82(ptr %p, float %v) {
  %r = atomicrmw fmin ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp83(ptr %p, float %v) {
  %r = atomicrmw fmin ptr %p, float %v seq_cst
  ret float %r
}

define internal float @fp84(ptr %p, float %v) {
  %r = atomicrmw fmin ptr %p, float %v seq_cst
  ret float %r
}

define internal double @fp85(ptr %p, double %v) {
  %r = atomicrmw xchg ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp86(ptr %p, double %v) {
  %r = atomicrmw xchg ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp87(ptr %p, double %v) {
  %r = atomicrmw xchg ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp88(ptr %p, double %v) {
  %r = atomicrmw xchg ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp89(ptr %p, double %v) {
  %r = atomicrmw fadd ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp90(ptr %p, double %v) {
  %r = atomicrmw fadd ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp91(ptr %p, double %v) {
  %r = atomicrmw fadd ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp92(ptr %p, double %v) {
  %r = atomicrmw fadd ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp93(ptr %p, double %v) {
  %r = atomicrmw fsub ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp94(ptr %p, double %v) {
  %r = atomicrmw fsub ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp95(ptr %p, double %v) {
  %r = atomicrmw fsub ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp96(ptr %p, double %v) {
  %r = atomicrmw fsub ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp97(ptr %p, double %v) {
  %r = atomicrmw fmax ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp98(ptr %p, double %v) {
  %r = atomicrmw fmax ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp99(ptr %p, double %v) {
  %r = atomicrmw fmax ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp100(ptr %p, double %v) {
  %r = atomicrmw fmax ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp101(ptr %p, double %v) {
  %r = atomicrmw fmin ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp102(ptr %p, double %v) {
  %r = atomicrmw fmin ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp103(ptr %p, double %v) {
  %r = atomicrmw fmin ptr %p, double %v seq_cst
  ret double %r
}

define internal double @fp104(ptr %p, double %v) {
  %r = atomicrmw fmin ptr %p, double %v seq_cst
  ret double %r
}

define internal i32 @half124(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 0)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half125(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 1)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half126(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 2)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half127(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 3)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half128(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 4)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half129(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 8)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half130(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 16)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half131(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 32)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half132(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 64)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half133(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 128)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half134(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 256)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half135(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 264)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half136(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 512)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half137(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 516)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal i32 @half138(i16 %i) {
  %h = bitcast i16 %i to half
  %r = call i1 @llvm.is.fpclass.f16(half %h, i32 1023)
  %z = zext i1 %r to i32
  ret i32 %z
}

define internal <4 x float> @f16c_wide(ptr %p) noinline #1 {
  %h = load <4 x half>, ptr %p
  %f = fpext <4 x half> %h to <4 x float>
  ret <4 x float> %f
}

define internal i32 @f16c_scalar(i16 %x, i16 %y) noinline #1 {
  %a = bitcast i16 %x to half
  %b = bitcast i16 %y to half
  %s = fadd half %a, %b
  %d = fpext half %s to double
  %e = fmul double %d, 4.0
  %i = fptosi double %e to i32
  %t = sitofp i32 %i to half
  %c = fcmp oeq half %t, %b
  %z = zext i1 %c to i32
  %r = add i32 %i, %z
  ret i32 %r
}

define i32 @main() strictfp {
  %w = alloca i128, align 16
  %s = alloca i64, align 16
  store i128 18446744073709551621, ptr %w, align 16
  %r1 = call i128 @wide1(ptr %w, i128 36893488147419103231)
  %m1 = load i128, ptr %w, align 16
  %c1 = icmp ne i128 %r1, 18446744073709551621
  br i1 %c1, label %bad1, label %ok1
bad1:
  ret i32 1
ok1:
  %c2 = icmp ne i128 %m1, 36893488147419103231
  br i1 %c2, label %bad2, label %ok2
bad2:
  ret i32 2
ok2:
  store i128 -3, ptr %w, align 16
  %r2 = call i128 @wide2(ptr %w, i128 4)
  %m2 = load i128, ptr %w, align 16
  %c3 = icmp ne i128 %r2, -3
  br i1 %c3, label %bad3, label %ok3
bad3:
  ret i32 3
ok3:
  %c4 = icmp ne i128 %m2, 4
  br i1 %c4, label %bad4, label %ok4
bad4:
  ret i32 4
ok4:
  store i128 -129127208515966861303, ptr %w, align 16
  %r3 = call i128 @wide3(ptr %w, i128 -129127208515966861302)
  %m3 = load i128, ptr %w, align 16
  %c5 = icmp ne i128 %r3, -129127208515966861303
  br i1 %c5, label %bad5, label %ok5
bad5:
  ret i32 5
ok5:
  %c6 = icmp ne i128 %m3, -129127208515966861302
  br i1 %c6, label %bad6, label %ok6
bad6:
  ret i32 6
ok6:
  store i128 85070591730234615865843651857942052864, ptr %w, align 16
  %r4 = call i128 @wide4(ptr %w, i128 -1)
  %m4 = load i128, ptr %w, align 16
  %c7 = icmp ne i128 %r4, 85070591730234615865843651857942052864
  br i1 %c7, label %bad7, label %ok7
bad7:
  ret i32 7
ok7:
  %c8 = icmp ne i128 %m4, -1
  br i1 %c8, label %bad8, label %ok8
bad8:
  ret i32 8
ok8:
  store i128 18446744073709551621, ptr %w, align 16
  %r5 = call i128 @wide5(ptr %w, i128 36893488147419103231)
  %m5 = load i128, ptr %w, align 16
  %c9 = icmp ne i128 %r5, 18446744073709551621
  br i1 %c9, label %bad9, label %ok9
bad9:
  ret i32 9
ok9:
  %c10 = icmp ne i128 %m5, 55340232221128654852
  br i1 %c10, label %bad10, label %ok10
bad10:
  ret i32 10
ok10:
  store i128 -3, ptr %w, align 16
  %r6 = call i128 @wide6(ptr %w, i128 4)
  %m6 = load i128, ptr %w, align 16
  %c11 = icmp ne i128 %r6, -3
  br i1 %c11, label %bad11, label %ok11
bad11:
  ret i32 11
ok11:
  %c12 = icmp ne i128 %m6, 1
  br i1 %c12, label %bad12, label %ok12
bad12:
  ret i32 12
ok12:
  store i128 -129127208515966861303, ptr %w, align 16
  %r7 = call i128 @wide7(ptr %w, i128 -129127208515966861302)
  %m7 = load i128, ptr %w, align 16
  %c13 = icmp ne i128 %r7, -129127208515966861303
  br i1 %c13, label %bad13, label %ok13
bad13:
  ret i32 13
ok13:
  %c14 = icmp ne i128 %m7, -258254417031933722605
  br i1 %c14, label %bad14, label %ok14
bad14:
  ret i32 14
ok14:
  store i128 85070591730234615865843651857942052864, ptr %w, align 16
  %r8 = call i128 @wide8(ptr %w, i128 -1)
  %m8 = load i128, ptr %w, align 16
  %c15 = icmp ne i128 %r8, 85070591730234615865843651857942052864
  br i1 %c15, label %bad15, label %ok15
bad15:
  ret i32 15
ok15:
  %c16 = icmp ne i128 %m8, 85070591730234615865843651857942052863
  br i1 %c16, label %bad16, label %ok16
bad16:
  ret i32 16
ok16:
  store i128 18446744073709551621, ptr %w, align 16
  %r9 = call i128 @wide9(ptr %w, i128 36893488147419103231)
  %m9 = load i128, ptr %w, align 16
  %c17 = icmp ne i128 %r9, 18446744073709551621
  br i1 %c17, label %bad17, label %ok17
bad17:
  ret i32 17
ok17:
  %c18 = icmp ne i128 %m9, -18446744073709551610
  br i1 %c18, label %bad18, label %ok18
bad18:
  ret i32 18
ok18:
  store i128 -3, ptr %w, align 16
  %r10 = call i128 @wide10(ptr %w, i128 4)
  %m10 = load i128, ptr %w, align 16
  %c19 = icmp ne i128 %r10, -3
  br i1 %c19, label %bad19, label %ok19
bad19:
  ret i32 19
ok19:
  %c20 = icmp ne i128 %m10, -7
  br i1 %c20, label %bad20, label %ok20
bad20:
  ret i32 20
ok20:
  store i128 -129127208515966861303, ptr %w, align 16
  %r11 = call i128 @wide11(ptr %w, i128 -129127208515966861302)
  %m11 = load i128, ptr %w, align 16
  %c21 = icmp ne i128 %r11, -129127208515966861303
  br i1 %c21, label %bad21, label %ok21
bad21:
  ret i32 21
ok21:
  %c22 = icmp ne i128 %m11, -1
  br i1 %c22, label %bad22, label %ok22
bad22:
  ret i32 22
ok22:
  store i128 85070591730234615865843651857942052864, ptr %w, align 16
  %r12 = call i128 @wide12(ptr %w, i128 -1)
  %m12 = load i128, ptr %w, align 16
  %c23 = icmp ne i128 %r12, 85070591730234615865843651857942052864
  br i1 %c23, label %bad23, label %ok23
bad23:
  ret i32 23
ok23:
  %c24 = icmp ne i128 %m12, 85070591730234615865843651857942052865
  br i1 %c24, label %bad24, label %ok24
bad24:
  ret i32 24
ok24:
  store i128 18446744073709551621, ptr %w, align 16
  %r13 = call i128 @wide13(ptr %w, i128 36893488147419103231)
  %m13 = load i128, ptr %w, align 16
  %c25 = icmp ne i128 %r13, 18446744073709551621
  br i1 %c25, label %bad25, label %ok25
bad25:
  ret i32 25
ok25:
  %c26 = icmp ne i128 %m13, 18446744073709551621
  br i1 %c26, label %bad26, label %ok26
bad26:
  ret i32 26
ok26:
  store i128 -3, ptr %w, align 16
  %r14 = call i128 @wide14(ptr %w, i128 4)
  %m14 = load i128, ptr %w, align 16
  %c27 = icmp ne i128 %r14, -3
  br i1 %c27, label %bad27, label %ok27
bad27:
  ret i32 27
ok27:
  %c28 = icmp ne i128 %m14, 4
  br i1 %c28, label %bad28, label %ok28
bad28:
  ret i32 28
ok28:
  store i128 -129127208515966861303, ptr %w, align 16
  %r15 = call i128 @wide15(ptr %w, i128 -129127208515966861302)
  %m15 = load i128, ptr %w, align 16
  %c29 = icmp ne i128 %r15, -129127208515966861303
  br i1 %c29, label %bad29, label %ok29
bad29:
  ret i32 29
ok29:
  %c30 = icmp ne i128 %m15, -129127208515966861304
  br i1 %c30, label %bad30, label %ok30
bad30:
  ret i32 30
ok30:
  store i128 85070591730234615865843651857942052864, ptr %w, align 16
  %r16 = call i128 @wide16(ptr %w, i128 -1)
  %m16 = load i128, ptr %w, align 16
  %c31 = icmp ne i128 %r16, 85070591730234615865843651857942052864
  br i1 %c31, label %bad31, label %ok31
bad31:
  ret i32 31
ok31:
  %c32 = icmp ne i128 %m16, 85070591730234615865843651857942052864
  br i1 %c32, label %bad32, label %ok32
bad32:
  ret i32 32
ok32:
  store i128 18446744073709551621, ptr %w, align 16
  %r17 = call i128 @wide17(ptr %w, i128 36893488147419103231)
  %m17 = load i128, ptr %w, align 16
  %c33 = icmp ne i128 %r17, 18446744073709551621
  br i1 %c33, label %bad33, label %ok33
bad33:
  ret i32 33
ok33:
  %c34 = icmp ne i128 %m17, -18446744073709551622
  br i1 %c34, label %bad34, label %ok34
bad34:
  ret i32 34
ok34:
  store i128 -3, ptr %w, align 16
  %r18 = call i128 @wide18(ptr %w, i128 4)
  %m18 = load i128, ptr %w, align 16
  %c35 = icmp ne i128 %r18, -3
  br i1 %c35, label %bad35, label %ok35
bad35:
  ret i32 35
ok35:
  %c36 = icmp ne i128 %m18, -5
  br i1 %c36, label %bad36, label %ok36
bad36:
  ret i32 36
ok36:
  store i128 -129127208515966861303, ptr %w, align 16
  %r19 = call i128 @wide19(ptr %w, i128 -129127208515966861302)
  %m19 = load i128, ptr %w, align 16
  %c37 = icmp ne i128 %r19, -129127208515966861303
  br i1 %c37, label %bad37, label %ok37
bad37:
  ret i32 37
ok37:
  %c38 = icmp ne i128 %m19, 129127208515966861303
  br i1 %c38, label %bad38, label %ok38
bad38:
  ret i32 38
ok38:
  store i128 85070591730234615865843651857942052864, ptr %w, align 16
  %r20 = call i128 @wide20(ptr %w, i128 -1)
  %m20 = load i128, ptr %w, align 16
  %c39 = icmp ne i128 %r20, 85070591730234615865843651857942052864
  br i1 %c39, label %bad39, label %ok39
bad39:
  ret i32 39
ok39:
  %c40 = icmp ne i128 %m20, -85070591730234615865843651857942052865
  br i1 %c40, label %bad40, label %ok40
bad40:
  ret i32 40
ok40:
  store i128 18446744073709551621, ptr %w, align 16
  %r21 = call i128 @wide21(ptr %w, i128 36893488147419103231)
  %m21 = load i128, ptr %w, align 16
  %c41 = icmp ne i128 %r21, 18446744073709551621
  br i1 %c41, label %bad41, label %ok41
bad41:
  ret i32 41
ok41:
  %c42 = icmp ne i128 %m21, 36893488147419103231
  br i1 %c42, label %bad42, label %ok42
bad42:
  ret i32 42
ok42:
  store i128 -3, ptr %w, align 16
  %r22 = call i128 @wide22(ptr %w, i128 4)
  %m22 = load i128, ptr %w, align 16
  %c43 = icmp ne i128 %r22, -3
  br i1 %c43, label %bad43, label %ok43
bad43:
  ret i32 43
ok43:
  %c44 = icmp ne i128 %m22, -3
  br i1 %c44, label %bad44, label %ok44
bad44:
  ret i32 44
ok44:
  store i128 -129127208515966861303, ptr %w, align 16
  %r23 = call i128 @wide23(ptr %w, i128 -129127208515966861302)
  %m23 = load i128, ptr %w, align 16
  %c45 = icmp ne i128 %r23, -129127208515966861303
  br i1 %c45, label %bad45, label %ok45
bad45:
  ret i32 45
ok45:
  %c46 = icmp ne i128 %m23, -129127208515966861301
  br i1 %c46, label %bad46, label %ok46
bad46:
  ret i32 46
ok46:
  store i128 85070591730234615865843651857942052864, ptr %w, align 16
  %r24 = call i128 @wide24(ptr %w, i128 -1)
  %m24 = load i128, ptr %w, align 16
  %c47 = icmp ne i128 %r24, 85070591730234615865843651857942052864
  br i1 %c47, label %bad47, label %ok47
bad47:
  ret i32 47
ok47:
  %c48 = icmp ne i128 %m24, -1
  br i1 %c48, label %bad48, label %ok48
bad48:
  ret i32 48
ok48:
  store i128 18446744073709551621, ptr %w, align 16
  %r25 = call i128 @wide25(ptr %w, i128 36893488147419103231)
  %m25 = load i128, ptr %w, align 16
  %c49 = icmp ne i128 %r25, 18446744073709551621
  br i1 %c49, label %bad49, label %ok49
bad49:
  ret i32 49
ok49:
  %c50 = icmp ne i128 %m25, 18446744073709551610
  br i1 %c50, label %bad50, label %ok50
bad50:
  ret i32 50
ok50:
  store i128 -3, ptr %w, align 16
  %r26 = call i128 @wide26(ptr %w, i128 4)
  %m26 = load i128, ptr %w, align 16
  %c51 = icmp ne i128 %r26, -3
  br i1 %c51, label %bad51, label %ok51
bad51:
  ret i32 51
ok51:
  %c52 = icmp ne i128 %m26, -7
  br i1 %c52, label %bad52, label %ok52
bad52:
  ret i32 52
ok52:
  store i128 -129127208515966861303, ptr %w, align 16
  %r27 = call i128 @wide27(ptr %w, i128 -129127208515966861302)
  %m27 = load i128, ptr %w, align 16
  %c53 = icmp ne i128 %r27, -129127208515966861303
  br i1 %c53, label %bad53, label %ok53
bad53:
  ret i32 53
ok53:
  %c54 = icmp ne i128 %m27, 3
  br i1 %c54, label %bad54, label %ok54
bad54:
  ret i32 54
ok54:
  store i128 85070591730234615865843651857942052864, ptr %w, align 16
  %r28 = call i128 @wide28(ptr %w, i128 -1)
  %m28 = load i128, ptr %w, align 16
  %c55 = icmp ne i128 %r28, 85070591730234615865843651857942052864
  br i1 %c55, label %bad55, label %ok55
bad55:
  ret i32 55
ok55:
  %c56 = icmp ne i128 %m28, -85070591730234615865843651857942052865
  br i1 %c56, label %bad56, label %ok56
bad56:
  ret i32 56
ok56:
  store i128 18446744073709551621, ptr %w, align 16
  %r29 = call i128 @wide29(ptr %w, i128 36893488147419103231)
  %m29 = load i128, ptr %w, align 16
  %c57 = icmp ne i128 %r29, 18446744073709551621
  br i1 %c57, label %bad57, label %ok57
bad57:
  ret i32 57
ok57:
  %c58 = icmp ne i128 %m29, 36893488147419103231
  br i1 %c58, label %bad58, label %ok58
bad58:
  ret i32 58
ok58:
  store i128 -3, ptr %w, align 16
  %r30 = call i128 @wide30(ptr %w, i128 4)
  %m30 = load i128, ptr %w, align 16
  %c59 = icmp ne i128 %r30, -3
  br i1 %c59, label %bad59, label %ok59
bad59:
  ret i32 59
ok59:
  %c60 = icmp ne i128 %m30, 4
  br i1 %c60, label %bad60, label %ok60
bad60:
  ret i32 60
ok60:
  store i128 -129127208515966861303, ptr %w, align 16
  %r31 = call i128 @wide31(ptr %w, i128 -129127208515966861302)
  %m31 = load i128, ptr %w, align 16
  %c61 = icmp ne i128 %r31, -129127208515966861303
  br i1 %c61, label %bad61, label %ok61
bad61:
  ret i32 61
ok61:
  %c62 = icmp ne i128 %m31, -129127208515966861302
  br i1 %c62, label %bad62, label %ok62
bad62:
  ret i32 62
ok62:
  store i128 85070591730234615865843651857942052864, ptr %w, align 16
  %r32 = call i128 @wide32(ptr %w, i128 -1)
  %m32 = load i128, ptr %w, align 16
  %c63 = icmp ne i128 %r32, 85070591730234615865843651857942052864
  br i1 %c63, label %bad63, label %ok63
bad63:
  ret i32 63
ok63:
  %c64 = icmp ne i128 %m32, 85070591730234615865843651857942052864
  br i1 %c64, label %bad64, label %ok64
bad64:
  ret i32 64
ok64:
  store i128 18446744073709551621, ptr %w, align 16
  %r33 = call i128 @wide33(ptr %w, i128 36893488147419103231)
  %m33 = load i128, ptr %w, align 16
  %c65 = icmp ne i128 %r33, 18446744073709551621
  br i1 %c65, label %bad65, label %ok65
bad65:
  ret i32 65
ok65:
  %c66 = icmp ne i128 %m33, 18446744073709551621
  br i1 %c66, label %bad66, label %ok66
bad66:
  ret i32 66
ok66:
  store i128 -3, ptr %w, align 16
  %r34 = call i128 @wide34(ptr %w, i128 4)
  %m34 = load i128, ptr %w, align 16
  %c67 = icmp ne i128 %r34, -3
  br i1 %c67, label %bad67, label %ok67
bad67:
  ret i32 67
ok67:
  %c68 = icmp ne i128 %m34, -3
  br i1 %c68, label %bad68, label %ok68
bad68:
  ret i32 68
ok68:
  store i128 -129127208515966861303, ptr %w, align 16
  %r35 = call i128 @wide35(ptr %w, i128 -129127208515966861302)
  %m35 = load i128, ptr %w, align 16
  %c69 = icmp ne i128 %r35, -129127208515966861303
  br i1 %c69, label %bad69, label %ok69
bad69:
  ret i32 69
ok69:
  %c70 = icmp ne i128 %m35, -129127208515966861303
  br i1 %c70, label %bad70, label %ok70
bad70:
  ret i32 70
ok70:
  store i128 85070591730234615865843651857942052864, ptr %w, align 16
  %r36 = call i128 @wide36(ptr %w, i128 -1)
  %m36 = load i128, ptr %w, align 16
  %c71 = icmp ne i128 %r36, 85070591730234615865843651857942052864
  br i1 %c71, label %bad71, label %ok71
bad71:
  ret i32 71
ok71:
  %c72 = icmp ne i128 %m36, -1
  br i1 %c72, label %bad72, label %ok72
bad72:
  ret i32 72
ok72:
  store i128 18446744073709551621, ptr %w, align 16
  %r37 = call i128 @wide37(ptr %w, i128 36893488147419103231)
  %m37 = load i128, ptr %w, align 16
  %c73 = icmp ne i128 %r37, 18446744073709551621
  br i1 %c73, label %bad73, label %ok73
bad73:
  ret i32 73
ok73:
  %c74 = icmp ne i128 %m37, 36893488147419103231
  br i1 %c74, label %bad74, label %ok74
bad74:
  ret i32 74
ok74:
  store i128 -3, ptr %w, align 16
  %r38 = call i128 @wide38(ptr %w, i128 4)
  %m38 = load i128, ptr %w, align 16
  %c75 = icmp ne i128 %r38, -3
  br i1 %c75, label %bad75, label %ok75
bad75:
  ret i32 75
ok75:
  %c76 = icmp ne i128 %m38, -3
  br i1 %c76, label %bad76, label %ok76
bad76:
  ret i32 76
ok76:
  store i128 -129127208515966861303, ptr %w, align 16
  %r39 = call i128 @wide39(ptr %w, i128 -129127208515966861302)
  %m39 = load i128, ptr %w, align 16
  %c77 = icmp ne i128 %r39, -129127208515966861303
  br i1 %c77, label %bad77, label %ok77
bad77:
  ret i32 77
ok77:
  %c78 = icmp ne i128 %m39, -129127208515966861302
  br i1 %c78, label %bad78, label %ok78
bad78:
  ret i32 78
ok78:
  store i128 85070591730234615865843651857942052864, ptr %w, align 16
  %r40 = call i128 @wide40(ptr %w, i128 -1)
  %m40 = load i128, ptr %w, align 16
  %c79 = icmp ne i128 %r40, 85070591730234615865843651857942052864
  br i1 %c79, label %bad79, label %ok79
bad79:
  ret i32 79
ok79:
  %c80 = icmp ne i128 %m40, -1
  br i1 %c80, label %bad80, label %ok80
bad80:
  ret i32 80
ok80:
  store i128 18446744073709551621, ptr %w, align 16
  %r41 = call i128 @wide41(ptr %w, i128 36893488147419103231)
  %m41 = load i128, ptr %w, align 16
  %c81 = icmp ne i128 %r41, 18446744073709551621
  br i1 %c81, label %bad81, label %ok81
bad81:
  ret i32 81
ok81:
  %c82 = icmp ne i128 %m41, 18446744073709551621
  br i1 %c82, label %bad82, label %ok82
bad82:
  ret i32 82
ok82:
  store i128 -3, ptr %w, align 16
  %r42 = call i128 @wide42(ptr %w, i128 4)
  %m42 = load i128, ptr %w, align 16
  %c83 = icmp ne i128 %r42, -3
  br i1 %c83, label %bad83, label %ok83
bad83:
  ret i32 83
ok83:
  %c84 = icmp ne i128 %m42, 4
  br i1 %c84, label %bad84, label %ok84
bad84:
  ret i32 84
ok84:
  store i128 -129127208515966861303, ptr %w, align 16
  %r43 = call i128 @wide43(ptr %w, i128 -129127208515966861302)
  %m43 = load i128, ptr %w, align 16
  %c85 = icmp ne i128 %r43, -129127208515966861303
  br i1 %c85, label %bad85, label %ok85
bad85:
  ret i32 85
ok85:
  %c86 = icmp ne i128 %m43, -129127208515966861303
  br i1 %c86, label %bad86, label %ok86
bad86:
  ret i32 86
ok86:
  store i128 85070591730234615865843651857942052864, ptr %w, align 16
  %r44 = call i128 @wide44(ptr %w, i128 -1)
  %m44 = load i128, ptr %w, align 16
  %c87 = icmp ne i128 %r44, 85070591730234615865843651857942052864
  br i1 %c87, label %bad87, label %ok87
bad87:
  ret i32 87
ok87:
  %c88 = icmp ne i128 %m44, 85070591730234615865843651857942052864
  br i1 %c88, label %bad88, label %ok88
bad88:
  ret i32 88
ok88:
  store half 0xH3E00, ptr %s
  %r45 = call half @fp45(ptr %s, half 0xH4080)
  %m45 = load half, ptr %s
  %b89 = bitcast half %r45 to i16
  %c89 = icmp ne i16 %b89, 15872
  br i1 %c89, label %bad89, label %ok89
bad89:
  ret i32 89
ok89:
  %b90 = bitcast half %m45 to i16
  %c90 = icmp ne i16 %b90, 16512
  br i1 %c90, label %bad90, label %ok90
bad90:
  ret i32 90
ok90:
  store half 0xHC400, ptr %s
  %r46 = call half @fp46(ptr %s, half 0xH3C00)
  %m46 = load half, ptr %s
  %b91 = bitcast half %r46 to i16
  %c91 = icmp ne i16 %b91, -15360
  br i1 %c91, label %bad91, label %ok91
bad91:
  ret i32 91
ok91:
  %b92 = bitcast half %m46 to i16
  %c92 = icmp ne i16 %b92, 15360
  br i1 %c92, label %bad92, label %ok92
bad92:
  ret i32 92
ok92:
  store half 0xH7E00, ptr %s
  %r47 = call half @fp47(ptr %s, half 0xH4200)
  %m47 = load half, ptr %s
  %b93 = bitcast half %m47 to i16
  %c93 = icmp ne i16 %b93, 16896
  br i1 %c93, label %bad93, label %ok93
bad93:
  ret i32 93
ok93:
  store half 0xH4200, ptr %s
  %r48 = call half @fp48(ptr %s, half 0xH7E00)
  %m48 = load half, ptr %s
  %b94 = bitcast half %r48 to i16
  %c94 = icmp ne i16 %b94, 16896
  br i1 %c94, label %bad94, label %ok94
bad94:
  ret i32 94
ok94:
  %n48 = fcmp uno half %m48, %m48
  %c95 = icmp ne i1 %n48, true
  br i1 %c95, label %bad95, label %ok95
bad95:
  ret i32 95
ok95:
  store half 0xH3E00, ptr %s
  %r49 = call half @fp49(ptr %s, half 0xH4080)
  %m49 = load half, ptr %s
  %b96 = bitcast half %r49 to i16
  %c96 = icmp ne i16 %b96, 15872
  br i1 %c96, label %bad96, label %ok96
bad96:
  ret i32 96
ok96:
  %b97 = bitcast half %m49 to i16
  %c97 = icmp ne i16 %b97, 17280
  br i1 %c97, label %bad97, label %ok97
bad97:
  ret i32 97
ok97:
  store half 0xHC400, ptr %s
  %r50 = call half @fp50(ptr %s, half 0xH3C00)
  %m50 = load half, ptr %s
  %b98 = bitcast half %r50 to i16
  %c98 = icmp ne i16 %b98, -15360
  br i1 %c98, label %bad98, label %ok98
bad98:
  ret i32 98
ok98:
  %b99 = bitcast half %m50 to i16
  %c99 = icmp ne i16 %b99, -15872
  br i1 %c99, label %bad99, label %ok99
bad99:
  ret i32 99
ok99:
  store half 0xH7E00, ptr %s
  %r51 = call half @fp51(ptr %s, half 0xH4200)
  %m51 = load half, ptr %s
  %n51 = fcmp uno half %m51, %m51
  %c100 = icmp ne i1 %n51, true
  br i1 %c100, label %bad100, label %ok100
bad100:
  ret i32 100
ok100:
  store half 0xH4200, ptr %s
  %r52 = call half @fp52(ptr %s, half 0xH7E00)
  %m52 = load half, ptr %s
  %b101 = bitcast half %r52 to i16
  %c101 = icmp ne i16 %b101, 16896
  br i1 %c101, label %bad101, label %ok101
bad101:
  ret i32 101
ok101:
  %n52 = fcmp uno half %m52, %m52
  %c102 = icmp ne i1 %n52, true
  br i1 %c102, label %bad102, label %ok102
bad102:
  ret i32 102
ok102:
  store half 0xH3E00, ptr %s
  %r53 = call half @fp53(ptr %s, half 0xH4080)
  %m53 = load half, ptr %s
  %b103 = bitcast half %r53 to i16
  %c103 = icmp ne i16 %b103, 15872
  br i1 %c103, label %bad103, label %ok103
bad103:
  ret i32 103
ok103:
  %b104 = bitcast half %m53 to i16
  %c104 = icmp ne i16 %b104, -17920
  br i1 %c104, label %bad104, label %ok104
bad104:
  ret i32 104
ok104:
  store half 0xHC400, ptr %s
  %r54 = call half @fp54(ptr %s, half 0xH3C00)
  %m54 = load half, ptr %s
  %b105 = bitcast half %r54 to i16
  %c105 = icmp ne i16 %b105, -15360
  br i1 %c105, label %bad105, label %ok105
bad105:
  ret i32 105
ok105:
  %b106 = bitcast half %m54 to i16
  %c106 = icmp ne i16 %b106, -15104
  br i1 %c106, label %bad106, label %ok106
bad106:
  ret i32 106
ok106:
  store half 0xH7E00, ptr %s
  %r55 = call half @fp55(ptr %s, half 0xH4200)
  %m55 = load half, ptr %s
  %n55 = fcmp uno half %m55, %m55
  %c107 = icmp ne i1 %n55, true
  br i1 %c107, label %bad107, label %ok107
bad107:
  ret i32 107
ok107:
  store half 0xH4200, ptr %s
  %r56 = call half @fp56(ptr %s, half 0xH7E00)
  %m56 = load half, ptr %s
  %b108 = bitcast half %r56 to i16
  %c108 = icmp ne i16 %b108, 16896
  br i1 %c108, label %bad108, label %ok108
bad108:
  ret i32 108
ok108:
  %n56 = fcmp uno half %m56, %m56
  %c109 = icmp ne i1 %n56, true
  br i1 %c109, label %bad109, label %ok109
bad109:
  ret i32 109
ok109:
  store half 0xH3E00, ptr %s
  %r57 = call half @fp57(ptr %s, half 0xH4080)
  %m57 = load half, ptr %s
  %b110 = bitcast half %r57 to i16
  %c110 = icmp ne i16 %b110, 15872
  br i1 %c110, label %bad110, label %ok110
bad110:
  ret i32 110
ok110:
  %b111 = bitcast half %m57 to i16
  %c111 = icmp ne i16 %b111, 16512
  br i1 %c111, label %bad111, label %ok111
bad111:
  ret i32 111
ok111:
  store half 0xHC400, ptr %s
  %r58 = call half @fp58(ptr %s, half 0xH3C00)
  %m58 = load half, ptr %s
  %b112 = bitcast half %r58 to i16
  %c112 = icmp ne i16 %b112, -15360
  br i1 %c112, label %bad112, label %ok112
bad112:
  ret i32 112
ok112:
  %b113 = bitcast half %m58 to i16
  %c113 = icmp ne i16 %b113, 15360
  br i1 %c113, label %bad113, label %ok113
bad113:
  ret i32 113
ok113:
  store half 0xH7E00, ptr %s
  %r59 = call half @fp59(ptr %s, half 0xH4200)
  %m59 = load half, ptr %s
  %b114 = bitcast half %m59 to i16
  %c114 = icmp ne i16 %b114, 16896
  br i1 %c114, label %bad114, label %ok114
bad114:
  ret i32 114
ok114:
  store half 0xH4200, ptr %s
  %r60 = call half @fp60(ptr %s, half 0xH7E00)
  %m60 = load half, ptr %s
  %b115 = bitcast half %r60 to i16
  %c115 = icmp ne i16 %b115, 16896
  br i1 %c115, label %bad115, label %ok115
bad115:
  ret i32 115
ok115:
  %b116 = bitcast half %m60 to i16
  %c116 = icmp ne i16 %b116, 16896
  br i1 %c116, label %bad116, label %ok116
bad116:
  ret i32 116
ok116:
  store half 0xH3E00, ptr %s
  %r61 = call half @fp61(ptr %s, half 0xH4080)
  %m61 = load half, ptr %s
  %b117 = bitcast half %r61 to i16
  %c117 = icmp ne i16 %b117, 15872
  br i1 %c117, label %bad117, label %ok117
bad117:
  ret i32 117
ok117:
  %b118 = bitcast half %m61 to i16
  %c118 = icmp ne i16 %b118, 15872
  br i1 %c118, label %bad118, label %ok118
bad118:
  ret i32 118
ok118:
  store half 0xHC400, ptr %s
  %r62 = call half @fp62(ptr %s, half 0xH3C00)
  %m62 = load half, ptr %s
  %b119 = bitcast half %r62 to i16
  %c119 = icmp ne i16 %b119, -15360
  br i1 %c119, label %bad119, label %ok119
bad119:
  ret i32 119
ok119:
  %b120 = bitcast half %m62 to i16
  %c120 = icmp ne i16 %b120, -15360
  br i1 %c120, label %bad120, label %ok120
bad120:
  ret i32 120
ok120:
  store half 0xH7E00, ptr %s
  %r63 = call half @fp63(ptr %s, half 0xH4200)
  %m63 = load half, ptr %s
  %b121 = bitcast half %m63 to i16
  %c121 = icmp ne i16 %b121, 16896
  br i1 %c121, label %bad121, label %ok121
bad121:
  ret i32 121
ok121:
  store half 0xH4200, ptr %s
  %r64 = call half @fp64(ptr %s, half 0xH7E00)
  %m64 = load half, ptr %s
  %b122 = bitcast half %r64 to i16
  %c122 = icmp ne i16 %b122, 16896
  br i1 %c122, label %bad122, label %ok122
bad122:
  ret i32 122
ok122:
  %b123 = bitcast half %m64 to i16
  %c123 = icmp ne i16 %b123, 16896
  br i1 %c123, label %bad123, label %ok123
bad123:
  ret i32 123
ok123:
  store float 0x3FF8000000000000, ptr %s
  %r65 = call float @fp65(ptr %s, float 0x4002000000000000)
  %m65 = load float, ptr %s
  %b124 = bitcast float %r65 to i32
  %c124 = icmp ne i32 %b124, 1069547520
  br i1 %c124, label %bad124, label %ok124
bad124:
  ret i32 124
ok124:
  %b125 = bitcast float %m65 to i32
  %c125 = icmp ne i32 %b125, 1074790400
  br i1 %c125, label %bad125, label %ok125
bad125:
  ret i32 125
ok125:
  store float 0xC010000000000000, ptr %s
  %r66 = call float @fp66(ptr %s, float 0x3FF0000000000000)
  %m66 = load float, ptr %s
  %b126 = bitcast float %r66 to i32
  %c126 = icmp ne i32 %b126, -1065353216
  br i1 %c126, label %bad126, label %ok126
bad126:
  ret i32 126
ok126:
  %b127 = bitcast float %m66 to i32
  %c127 = icmp ne i32 %b127, 1065353216
  br i1 %c127, label %bad127, label %ok127
bad127:
  ret i32 127
ok127:
  store float 0x7FF8000000000000, ptr %s
  %r67 = call float @fp67(ptr %s, float 0x4008000000000000)
  %m67 = load float, ptr %s
  %b128 = bitcast float %m67 to i32
  %c128 = icmp ne i32 %b128, 1077936128
  br i1 %c128, label %bad128, label %ok128
bad128:
  ret i32 128
ok128:
  store float 0x4008000000000000, ptr %s
  %r68 = call float @fp68(ptr %s, float 0x7FF8000000000000)
  %m68 = load float, ptr %s
  %b129 = bitcast float %r68 to i32
  %c129 = icmp ne i32 %b129, 1077936128
  br i1 %c129, label %bad129, label %ok129
bad129:
  ret i32 129
ok129:
  %n68 = fcmp uno float %m68, %m68
  %c130 = icmp ne i1 %n68, true
  br i1 %c130, label %bad130, label %ok130
bad130:
  ret i32 130
ok130:
  store float 0x3FF8000000000000, ptr %s
  %r69 = call float @fp69(ptr %s, float 0x4002000000000000)
  %m69 = load float, ptr %s
  %b131 = bitcast float %r69 to i32
  %c131 = icmp ne i32 %b131, 1069547520
  br i1 %c131, label %bad131, label %ok131
bad131:
  ret i32 131
ok131:
  %b132 = bitcast float %m69 to i32
  %c132 = icmp ne i32 %b132, 1081081856
  br i1 %c132, label %bad132, label %ok132
bad132:
  ret i32 132
ok132:
  store float 0xC010000000000000, ptr %s
  %r70 = call float @fp70(ptr %s, float 0x3FF0000000000000)
  %m70 = load float, ptr %s
  %b133 = bitcast float %r70 to i32
  %c133 = icmp ne i32 %b133, -1065353216
  br i1 %c133, label %bad133, label %ok133
bad133:
  ret i32 133
ok133:
  %b134 = bitcast float %m70 to i32
  %c134 = icmp ne i32 %b134, -1069547520
  br i1 %c134, label %bad134, label %ok134
bad134:
  ret i32 134
ok134:
  store float 0x7FF8000000000000, ptr %s
  %r71 = call float @fp71(ptr %s, float 0x4008000000000000)
  %m71 = load float, ptr %s
  %n71 = fcmp uno float %m71, %m71
  %c135 = icmp ne i1 %n71, true
  br i1 %c135, label %bad135, label %ok135
bad135:
  ret i32 135
ok135:
  store float 0x4008000000000000, ptr %s
  %r72 = call float @fp72(ptr %s, float 0x7FF8000000000000)
  %m72 = load float, ptr %s
  %b136 = bitcast float %r72 to i32
  %c136 = icmp ne i32 %b136, 1077936128
  br i1 %c136, label %bad136, label %ok136
bad136:
  ret i32 136
ok136:
  %n72 = fcmp uno float %m72, %m72
  %c137 = icmp ne i1 %n72, true
  br i1 %c137, label %bad137, label %ok137
bad137:
  ret i32 137
ok137:
  store float 0x3FF8000000000000, ptr %s
  %r73 = call float @fp73(ptr %s, float 0x4002000000000000)
  %m73 = load float, ptr %s
  %b138 = bitcast float %r73 to i32
  %c138 = icmp ne i32 %b138, 1069547520
  br i1 %c138, label %bad138, label %ok138
bad138:
  ret i32 138
ok138:
  %b139 = bitcast float %m73 to i32
  %c139 = icmp ne i32 %b139, -1086324736
  br i1 %c139, label %bad139, label %ok139
bad139:
  ret i32 139
ok139:
  store float 0xC010000000000000, ptr %s
  %r74 = call float @fp74(ptr %s, float 0x3FF0000000000000)
  %m74 = load float, ptr %s
  %b140 = bitcast float %r74 to i32
  %c140 = icmp ne i32 %b140, -1065353216
  br i1 %c140, label %bad140, label %ok140
bad140:
  ret i32 140
ok140:
  %b141 = bitcast float %m74 to i32
  %c141 = icmp ne i32 %b141, -1063256064
  br i1 %c141, label %bad141, label %ok141
bad141:
  ret i32 141
ok141:
  store float 0x7FF8000000000000, ptr %s
  %r75 = call float @fp75(ptr %s, float 0x4008000000000000)
  %m75 = load float, ptr %s
  %n75 = fcmp uno float %m75, %m75
  %c142 = icmp ne i1 %n75, true
  br i1 %c142, label %bad142, label %ok142
bad142:
  ret i32 142
ok142:
  store float 0x4008000000000000, ptr %s
  %r76 = call float @fp76(ptr %s, float 0x7FF8000000000000)
  %m76 = load float, ptr %s
  %b143 = bitcast float %r76 to i32
  %c143 = icmp ne i32 %b143, 1077936128
  br i1 %c143, label %bad143, label %ok143
bad143:
  ret i32 143
ok143:
  %n76 = fcmp uno float %m76, %m76
  %c144 = icmp ne i1 %n76, true
  br i1 %c144, label %bad144, label %ok144
bad144:
  ret i32 144
ok144:
  store float 0x3FF8000000000000, ptr %s
  %r77 = call float @fp77(ptr %s, float 0x4002000000000000)
  %m77 = load float, ptr %s
  %b145 = bitcast float %r77 to i32
  %c145 = icmp ne i32 %b145, 1069547520
  br i1 %c145, label %bad145, label %ok145
bad145:
  ret i32 145
ok145:
  %b146 = bitcast float %m77 to i32
  %c146 = icmp ne i32 %b146, 1074790400
  br i1 %c146, label %bad146, label %ok146
bad146:
  ret i32 146
ok146:
  store float 0xC010000000000000, ptr %s
  %r78 = call float @fp78(ptr %s, float 0x3FF0000000000000)
  %m78 = load float, ptr %s
  %b147 = bitcast float %r78 to i32
  %c147 = icmp ne i32 %b147, -1065353216
  br i1 %c147, label %bad147, label %ok147
bad147:
  ret i32 147
ok147:
  %b148 = bitcast float %m78 to i32
  %c148 = icmp ne i32 %b148, 1065353216
  br i1 %c148, label %bad148, label %ok148
bad148:
  ret i32 148
ok148:
  store float 0x7FF8000000000000, ptr %s
  %r79 = call float @fp79(ptr %s, float 0x4008000000000000)
  %m79 = load float, ptr %s
  %b149 = bitcast float %m79 to i32
  %c149 = icmp ne i32 %b149, 1077936128
  br i1 %c149, label %bad149, label %ok149
bad149:
  ret i32 149
ok149:
  store float 0x4008000000000000, ptr %s
  %r80 = call float @fp80(ptr %s, float 0x7FF8000000000000)
  %m80 = load float, ptr %s
  %b150 = bitcast float %r80 to i32
  %c150 = icmp ne i32 %b150, 1077936128
  br i1 %c150, label %bad150, label %ok150
bad150:
  ret i32 150
ok150:
  %b151 = bitcast float %m80 to i32
  %c151 = icmp ne i32 %b151, 1077936128
  br i1 %c151, label %bad151, label %ok151
bad151:
  ret i32 151
ok151:
  store float 0x3FF8000000000000, ptr %s
  %r81 = call float @fp81(ptr %s, float 0x4002000000000000)
  %m81 = load float, ptr %s
  %b152 = bitcast float %r81 to i32
  %c152 = icmp ne i32 %b152, 1069547520
  br i1 %c152, label %bad152, label %ok152
bad152:
  ret i32 152
ok152:
  %b153 = bitcast float %m81 to i32
  %c153 = icmp ne i32 %b153, 1069547520
  br i1 %c153, label %bad153, label %ok153
bad153:
  ret i32 153
ok153:
  store float 0xC010000000000000, ptr %s
  %r82 = call float @fp82(ptr %s, float 0x3FF0000000000000)
  %m82 = load float, ptr %s
  %b154 = bitcast float %r82 to i32
  %c154 = icmp ne i32 %b154, -1065353216
  br i1 %c154, label %bad154, label %ok154
bad154:
  ret i32 154
ok154:
  %b155 = bitcast float %m82 to i32
  %c155 = icmp ne i32 %b155, -1065353216
  br i1 %c155, label %bad155, label %ok155
bad155:
  ret i32 155
ok155:
  store float 0x7FF8000000000000, ptr %s
  %r83 = call float @fp83(ptr %s, float 0x4008000000000000)
  %m83 = load float, ptr %s
  %b156 = bitcast float %m83 to i32
  %c156 = icmp ne i32 %b156, 1077936128
  br i1 %c156, label %bad156, label %ok156
bad156:
  ret i32 156
ok156:
  store float 0x4008000000000000, ptr %s
  %r84 = call float @fp84(ptr %s, float 0x7FF8000000000000)
  %m84 = load float, ptr %s
  %b157 = bitcast float %r84 to i32
  %c157 = icmp ne i32 %b157, 1077936128
  br i1 %c157, label %bad157, label %ok157
bad157:
  ret i32 157
ok157:
  %b158 = bitcast float %m84 to i32
  %c158 = icmp ne i32 %b158, 1077936128
  br i1 %c158, label %bad158, label %ok158
bad158:
  ret i32 158
ok158:
  store double 0x3FF8000000000000, ptr %s
  %r85 = call double @fp85(ptr %s, double 0x4002000000000000)
  %m85 = load double, ptr %s
  %b159 = bitcast double %r85 to i64
  %c159 = icmp ne i64 %b159, 4609434218613702656
  br i1 %c159, label %bad159, label %ok159
bad159:
  ret i32 159
ok159:
  %b160 = bitcast double %m85 to i64
  %c160 = icmp ne i64 %b160, 4612248968380809216
  br i1 %c160, label %bad160, label %ok160
bad160:
  ret i32 160
ok160:
  store double 0xC010000000000000, ptr %s
  %r86 = call double @fp86(ptr %s, double 0x3FF0000000000000)
  %m86 = load double, ptr %s
  %b161 = bitcast double %r86 to i64
  %c161 = icmp ne i64 %b161, -4607182418800017408
  br i1 %c161, label %bad161, label %ok161
bad161:
  ret i32 161
ok161:
  %b162 = bitcast double %m86 to i64
  %c162 = icmp ne i64 %b162, 4607182418800017408
  br i1 %c162, label %bad162, label %ok162
bad162:
  ret i32 162
ok162:
  store double 0x7FF8000000000000, ptr %s
  %r87 = call double @fp87(ptr %s, double 0x4008000000000000)
  %m87 = load double, ptr %s
  %b163 = bitcast double %m87 to i64
  %c163 = icmp ne i64 %b163, 4613937818241073152
  br i1 %c163, label %bad163, label %ok163
bad163:
  ret i32 163
ok163:
  store double 0x4008000000000000, ptr %s
  %r88 = call double @fp88(ptr %s, double 0x7FF8000000000000)
  %m88 = load double, ptr %s
  %b164 = bitcast double %r88 to i64
  %c164 = icmp ne i64 %b164, 4613937818241073152
  br i1 %c164, label %bad164, label %ok164
bad164:
  ret i32 164
ok164:
  %n88 = fcmp uno double %m88, %m88
  %c165 = icmp ne i1 %n88, true
  br i1 %c165, label %bad165, label %ok165
bad165:
  ret i32 165
ok165:
  store double 0x3FF8000000000000, ptr %s
  %r89 = call double @fp89(ptr %s, double 0x4002000000000000)
  %m89 = load double, ptr %s
  %b166 = bitcast double %r89 to i64
  %c166 = icmp ne i64 %b166, 4609434218613702656
  br i1 %c166, label %bad166, label %ok166
bad166:
  ret i32 166
ok166:
  %b167 = bitcast double %m89 to i64
  %c167 = icmp ne i64 %b167, 4615626668101337088
  br i1 %c167, label %bad167, label %ok167
bad167:
  ret i32 167
ok167:
  store double 0xC010000000000000, ptr %s
  %r90 = call double @fp90(ptr %s, double 0x3FF0000000000000)
  %m90 = load double, ptr %s
  %b168 = bitcast double %r90 to i64
  %c168 = icmp ne i64 %b168, -4607182418800017408
  br i1 %c168, label %bad168, label %ok168
bad168:
  ret i32 168
ok168:
  %b169 = bitcast double %m90 to i64
  %c169 = icmp ne i64 %b169, -4609434218613702656
  br i1 %c169, label %bad169, label %ok169
bad169:
  ret i32 169
ok169:
  store double 0x7FF8000000000000, ptr %s
  %r91 = call double @fp91(ptr %s, double 0x4008000000000000)
  %m91 = load double, ptr %s
  %n91 = fcmp uno double %m91, %m91
  %c170 = icmp ne i1 %n91, true
  br i1 %c170, label %bad170, label %ok170
bad170:
  ret i32 170
ok170:
  store double 0x4008000000000000, ptr %s
  %r92 = call double @fp92(ptr %s, double 0x7FF8000000000000)
  %m92 = load double, ptr %s
  %b171 = bitcast double %r92 to i64
  %c171 = icmp ne i64 %b171, 4613937818241073152
  br i1 %c171, label %bad171, label %ok171
bad171:
  ret i32 171
ok171:
  %n92 = fcmp uno double %m92, %m92
  %c172 = icmp ne i1 %n92, true
  br i1 %c172, label %bad172, label %ok172
bad172:
  ret i32 172
ok172:
  store double 0x3FF8000000000000, ptr %s
  %r93 = call double @fp93(ptr %s, double 0x4002000000000000)
  %m93 = load double, ptr %s
  %b173 = bitcast double %r93 to i64
  %c173 = icmp ne i64 %b173, 4609434218613702656
  br i1 %c173, label %bad173, label %ok173
bad173:
  ret i32 173
ok173:
  %b174 = bitcast double %m93 to i64
  %c174 = icmp ne i64 %b174, -4618441417868443648
  br i1 %c174, label %bad174, label %ok174
bad174:
  ret i32 174
ok174:
  store double 0xC010000000000000, ptr %s
  %r94 = call double @fp94(ptr %s, double 0x3FF0000000000000)
  %m94 = load double, ptr %s
  %b175 = bitcast double %r94 to i64
  %c175 = icmp ne i64 %b175, -4607182418800017408
  br i1 %c175, label %bad175, label %ok175
bad175:
  ret i32 175
ok175:
  %b176 = bitcast double %m94 to i64
  %c176 = icmp ne i64 %b176, -4606056518893174784
  br i1 %c176, label %bad176, label %ok176
bad176:
  ret i32 176
ok176:
  store double 0x7FF8000000000000, ptr %s
  %r95 = call double @fp95(ptr %s, double 0x4008000000000000)
  %m95 = load double, ptr %s
  %n95 = fcmp uno double %m95, %m95
  %c177 = icmp ne i1 %n95, true
  br i1 %c177, label %bad177, label %ok177
bad177:
  ret i32 177
ok177:
  store double 0x4008000000000000, ptr %s
  %r96 = call double @fp96(ptr %s, double 0x7FF8000000000000)
  %m96 = load double, ptr %s
  %b178 = bitcast double %r96 to i64
  %c178 = icmp ne i64 %b178, 4613937818241073152
  br i1 %c178, label %bad178, label %ok178
bad178:
  ret i32 178
ok178:
  %n96 = fcmp uno double %m96, %m96
  %c179 = icmp ne i1 %n96, true
  br i1 %c179, label %bad179, label %ok179
bad179:
  ret i32 179
ok179:
  store double 0x3FF8000000000000, ptr %s
  %r97 = call double @fp97(ptr %s, double 0x4002000000000000)
  %m97 = load double, ptr %s
  %b180 = bitcast double %r97 to i64
  %c180 = icmp ne i64 %b180, 4609434218613702656
  br i1 %c180, label %bad180, label %ok180
bad180:
  ret i32 180
ok180:
  %b181 = bitcast double %m97 to i64
  %c181 = icmp ne i64 %b181, 4612248968380809216
  br i1 %c181, label %bad181, label %ok181
bad181:
  ret i32 181
ok181:
  store double 0xC010000000000000, ptr %s
  %r98 = call double @fp98(ptr %s, double 0x3FF0000000000000)
  %m98 = load double, ptr %s
  %b182 = bitcast double %r98 to i64
  %c182 = icmp ne i64 %b182, -4607182418800017408
  br i1 %c182, label %bad182, label %ok182
bad182:
  ret i32 182
ok182:
  %b183 = bitcast double %m98 to i64
  %c183 = icmp ne i64 %b183, 4607182418800017408
  br i1 %c183, label %bad183, label %ok183
bad183:
  ret i32 183
ok183:
  store double 0x7FF8000000000000, ptr %s
  %r99 = call double @fp99(ptr %s, double 0x4008000000000000)
  %m99 = load double, ptr %s
  %b184 = bitcast double %m99 to i64
  %c184 = icmp ne i64 %b184, 4613937818241073152
  br i1 %c184, label %bad184, label %ok184
bad184:
  ret i32 184
ok184:
  store double 0x4008000000000000, ptr %s
  %r100 = call double @fp100(ptr %s, double 0x7FF8000000000000)
  %m100 = load double, ptr %s
  %b185 = bitcast double %r100 to i64
  %c185 = icmp ne i64 %b185, 4613937818241073152
  br i1 %c185, label %bad185, label %ok185
bad185:
  ret i32 185
ok185:
  %b186 = bitcast double %m100 to i64
  %c186 = icmp ne i64 %b186, 4613937818241073152
  br i1 %c186, label %bad186, label %ok186
bad186:
  ret i32 186
ok186:
  store double 0x3FF8000000000000, ptr %s
  %r101 = call double @fp101(ptr %s, double 0x4002000000000000)
  %m101 = load double, ptr %s
  %b187 = bitcast double %r101 to i64
  %c187 = icmp ne i64 %b187, 4609434218613702656
  br i1 %c187, label %bad187, label %ok187
bad187:
  ret i32 187
ok187:
  %b188 = bitcast double %m101 to i64
  %c188 = icmp ne i64 %b188, 4609434218613702656
  br i1 %c188, label %bad188, label %ok188
bad188:
  ret i32 188
ok188:
  store double 0xC010000000000000, ptr %s
  %r102 = call double @fp102(ptr %s, double 0x3FF0000000000000)
  %m102 = load double, ptr %s
  %b189 = bitcast double %r102 to i64
  %c189 = icmp ne i64 %b189, -4607182418800017408
  br i1 %c189, label %bad189, label %ok189
bad189:
  ret i32 189
ok189:
  %b190 = bitcast double %m102 to i64
  %c190 = icmp ne i64 %b190, -4607182418800017408
  br i1 %c190, label %bad190, label %ok190
bad190:
  ret i32 190
ok190:
  store double 0x7FF8000000000000, ptr %s
  %r103 = call double @fp103(ptr %s, double 0x4008000000000000)
  %m103 = load double, ptr %s
  %b191 = bitcast double %m103 to i64
  %c191 = icmp ne i64 %b191, 4613937818241073152
  br i1 %c191, label %bad191, label %ok191
bad191:
  ret i32 191
ok191:
  store double 0x4008000000000000, ptr %s
  %r104 = call double @fp104(ptr %s, double 0x7FF8000000000000)
  %m104 = load double, ptr %s
  %b192 = bitcast double %r104 to i64
  %c192 = icmp ne i64 %b192, 4613937818241073152
  br i1 %c192, label %bad192, label %ok192
bad192:
  ret i32 192
ok192:
  %b193 = bitcast double %m104 to i64
  %c193 = icmp ne i64 %b193, 4613937818241073152
  br i1 %c193, label %bad193, label %ok193
bad193:
  ret i32 193
ok193:
  store ptr %w, ptr %s
  %r105 = atomicrmw xchg ptr %s, ptr %s seq_cst
  %m105 = load ptr, ptr %s
  %c194 = icmp ne ptr %r105, %w
  br i1 %c194, label %bad194, label %ok194
bad194:
  ret i32 194
ok194:
  %c195 = icmp ne ptr %m105, %s
  br i1 %c195, label %bad195, label %ok195
bad195:
  ret i32 195
ok195:
  store volatile half 0xH3C00, ptr %s
  %x106 = load volatile half, ptr %s
  %r106 = call { half, i32 } @llvm.frexp.f16.i32(half %x106)
  %f106 = extractvalue { half, i32 } %r106, 0
  %e106 = extractvalue { half, i32 } %r106, 1
  %b196 = bitcast half %f106 to i16
  %c196 = icmp ne i16 %b196, 14336
  br i1 %c196, label %bad196, label %ok196
bad196:
  ret i32 196
ok196:
  %c197 = icmp ne i32 %e106, 1
  br i1 %c197, label %bad197, label %ok197
bad197:
  ret i32 197
ok197:
  store volatile half 0xHCA40, ptr %s
  %x107 = load volatile half, ptr %s
  %r107 = call { half, i32 } @llvm.frexp.f16.i32(half %x107)
  %f107 = extractvalue { half, i32 } %r107, 0
  %e107 = extractvalue { half, i32 } %r107, 1
  %b198 = bitcast half %f107 to i16
  %c198 = icmp ne i16 %b198, -17856
  br i1 %c198, label %bad198, label %ok198
bad198:
  ret i32 198
ok198:
  %c199 = icmp ne i32 %e107, 4
  br i1 %c199, label %bad199, label %ok199
bad199:
  ret i32 199
ok199:
  store volatile half 0xH0000, ptr %s
  %x108 = load volatile half, ptr %s
  %r108 = call { half, i32 } @llvm.frexp.f16.i32(half %x108)
  %f108 = extractvalue { half, i32 } %r108, 0
  %e108 = extractvalue { half, i32 } %r108, 1
  %b200 = bitcast half %f108 to i16
  %c200 = icmp ne i16 %b200, 0
  br i1 %c200, label %bad200, label %ok200
bad200:
  ret i32 200
ok200:
  %c201 = icmp ne i32 %e108, 0
  br i1 %c201, label %bad201, label %ok201
bad201:
  ret i32 201
ok201:
  store volatile half 0xH0400, ptr %s
  %x109 = load volatile half, ptr %s
  %r109 = call { half, i32 } @llvm.frexp.f16.i32(half %x109)
  %f109 = extractvalue { half, i32 } %r109, 0
  %e109 = extractvalue { half, i32 } %r109, 1
  %b202 = bitcast half %f109 to i16
  %c202 = icmp ne i16 %b202, 14336
  br i1 %c202, label %bad202, label %ok202
bad202:
  ret i32 202
ok202:
  %c203 = icmp ne i32 %e109, -13
  br i1 %c203, label %bad203, label %ok203
bad203:
  ret i32 203
ok203:
  store volatile half 0xH63D0, ptr %s
  %x110 = load volatile half, ptr %s
  %r110 = call { half, i32 } @llvm.frexp.f16.i32(half %x110)
  %f110 = extractvalue { half, i32 } %r110, 0
  %e110 = extractvalue { half, i32 } %r110, 1
  %b204 = bitcast half %f110 to i16
  %c204 = icmp ne i16 %b204, 15312
  br i1 %c204, label %bad204, label %ok204
bad204:
  ret i32 204
ok204:
  %c205 = icmp ne i32 %e110, 10
  br i1 %c205, label %bad205, label %ok205
bad205:
  ret i32 205
ok205:
  store volatile half 0xH7C00, ptr %s
  %x111 = load volatile half, ptr %s
  %r111 = call { half, i32 } @llvm.frexp.f16.i32(half %x111)
  %f111 = extractvalue { half, i32 } %r111, 0
  %e111 = extractvalue { half, i32 } %r111, 1
  %b206 = bitcast half %f111 to i16
  %c206 = icmp ne i16 %b206, 31744
  br i1 %c206, label %bad206, label %ok206
bad206:
  ret i32 206
ok206:
  store volatile float 0x3FF0000000000000, ptr %s
  %x112 = load volatile float, ptr %s
  %r112 = call { float, i32 } @llvm.frexp.f32.i32(float %x112)
  %f112 = extractvalue { float, i32 } %r112, 0
  %e112 = extractvalue { float, i32 } %r112, 1
  %b207 = bitcast float %f112 to i32
  %c207 = icmp ne i32 %b207, 1056964608
  br i1 %c207, label %bad207, label %ok207
bad207:
  ret i32 207
ok207:
  %c208 = icmp ne i32 %e112, 1
  br i1 %c208, label %bad208, label %ok208
bad208:
  ret i32 208
ok208:
  store volatile float 0xC029000000000000, ptr %s
  %x113 = load volatile float, ptr %s
  %r113 = call { float, i32 } @llvm.frexp.f32.i32(float %x113)
  %f113 = extractvalue { float, i32 } %r113, 0
  %e113 = extractvalue { float, i32 } %r113, 1
  %b209 = bitcast float %f113 to i32
  %c209 = icmp ne i32 %b209, -1085800448
  br i1 %c209, label %bad209, label %ok209
bad209:
  ret i32 209
ok209:
  %c210 = icmp ne i32 %e113, 4
  br i1 %c210, label %bad210, label %ok210
bad210:
  ret i32 210
ok210:
  store volatile float 0x0000000000000000, ptr %s
  %x114 = load volatile float, ptr %s
  %r114 = call { float, i32 } @llvm.frexp.f32.i32(float %x114)
  %f114 = extractvalue { float, i32 } %r114, 0
  %e114 = extractvalue { float, i32 } %r114, 1
  %b211 = bitcast float %f114 to i32
  %c211 = icmp ne i32 %b211, 0
  br i1 %c211, label %bad211, label %ok211
bad211:
  ret i32 211
ok211:
  %c212 = icmp ne i32 %e114, 0
  br i1 %c212, label %bad212, label %ok212
bad212:
  ret i32 212
ok212:
  store volatile float 0x37A16C2000000000, ptr %s
  %x115 = load volatile float, ptr %s
  %r115 = call { float, i32 } @llvm.frexp.f32.i32(float %x115)
  %f115 = extractvalue { float, i32 } %r115, 0
  %e115 = extractvalue { float, i32 } %r115, 1
  %b213 = bitcast float %f115 to i32
  %c213 = icmp ne i32 %b213, 1057710336
  br i1 %c213, label %bad213, label %ok213
bad213:
  ret i32 213
ok213:
  %c214 = icmp ne i32 %e115, -132
  br i1 %c214, label %bad214, label %ok214
bad214:
  ret i32 214
ok214:
  store volatile float 0x408F400000000000, ptr %s
  %x116 = load volatile float, ptr %s
  %r116 = call { float, i32 } @llvm.frexp.f32.i32(float %x116)
  %f116 = extractvalue { float, i32 } %r116, 0
  %e116 = extractvalue { float, i32 } %r116, 1
  %b215 = bitcast float %f116 to i32
  %c215 = icmp ne i32 %b215, 1064960000
  br i1 %c215, label %bad215, label %ok215
bad215:
  ret i32 215
ok215:
  %c216 = icmp ne i32 %e116, 10
  br i1 %c216, label %bad216, label %ok216
bad216:
  ret i32 216
ok216:
  store volatile float 0x7FF0000000000000, ptr %s
  %x117 = load volatile float, ptr %s
  %r117 = call { float, i32 } @llvm.frexp.f32.i32(float %x117)
  %f117 = extractvalue { float, i32 } %r117, 0
  %e117 = extractvalue { float, i32 } %r117, 1
  %b217 = bitcast float %f117 to i32
  %c217 = icmp ne i32 %b217, 2139095040
  br i1 %c217, label %bad217, label %ok217
bad217:
  ret i32 217
ok217:
  store volatile double 0x3FF0000000000000, ptr %s
  %x118 = load volatile double, ptr %s
  %r118 = call { double, i32 } @llvm.frexp.f64.i32(double %x118)
  %f118 = extractvalue { double, i32 } %r118, 0
  %e118 = extractvalue { double, i32 } %r118, 1
  %b218 = bitcast double %f118 to i64
  %c218 = icmp ne i64 %b218, 4602678819172646912
  br i1 %c218, label %bad218, label %ok218
bad218:
  ret i32 218
ok218:
  %c219 = icmp ne i32 %e118, 1
  br i1 %c219, label %bad219, label %ok219
bad219:
  ret i32 219
ok219:
  store volatile double 0xC029000000000000, ptr %s
  %x119 = load volatile double, ptr %s
  %r119 = call { double, i32 } @llvm.frexp.f64.i32(double %x119)
  %f119 = extractvalue { double, i32 } %r119, 0
  %e119 = extractvalue { double, i32 } %r119, 1
  %b220 = bitcast double %f119 to i64
  %c220 = icmp ne i64 %b220, -4618159942891732992
  br i1 %c220, label %bad220, label %ok220
bad220:
  ret i32 220
ok220:
  %c221 = icmp ne i32 %e119, 4
  br i1 %c221, label %bad221, label %ok221
bad221:
  ret i32 221
ok221:
  store volatile double 0x0000000000000000, ptr %s
  %x120 = load volatile double, ptr %s
  %r120 = call { double, i32 } @llvm.frexp.f64.i32(double %x120)
  %f120 = extractvalue { double, i32 } %r120, 0
  %e120 = extractvalue { double, i32 } %r120, 1
  %b222 = bitcast double %f120 to i64
  %c222 = icmp ne i64 %b222, 0
  br i1 %c222, label %bad222, label %ok222
bad222:
  ret i32 222
ok222:
  %c223 = icmp ne i32 %e120, 0
  br i1 %c223, label %bad223, label %ok223
bad223:
  ret i32 223
ok223:
  store volatile double 0x0000000000000001, ptr %s
  %x121 = load volatile double, ptr %s
  %r121 = call { double, i32 } @llvm.frexp.f64.i32(double %x121)
  %f121 = extractvalue { double, i32 } %r121, 0
  %e121 = extractvalue { double, i32 } %r121, 1
  %b224 = bitcast double %f121 to i64
  %c224 = icmp ne i64 %b224, 4602678819172646912
  br i1 %c224, label %bad224, label %ok224
bad224:
  ret i32 224
ok224:
  %c225 = icmp ne i32 %e121, -1073
  br i1 %c225, label %bad225, label %ok225
bad225:
  ret i32 225
ok225:
  store volatile double 0x408F400000000000, ptr %s
  %x122 = load volatile double, ptr %s
  %r122 = call { double, i32 } @llvm.frexp.f64.i32(double %x122)
  %f122 = extractvalue { double, i32 } %r122, 0
  %e122 = extractvalue { double, i32 } %r122, 1
  %b226 = bitcast double %f122 to i64
  %c226 = icmp ne i64 %b226, 4606971312567484416
  br i1 %c226, label %bad226, label %ok226
bad226:
  ret i32 226
ok226:
  %c227 = icmp ne i32 %e122, 10
  br i1 %c227, label %bad227, label %ok227
bad227:
  ret i32 227
ok227:
  store volatile double 0x7FF0000000000000, ptr %s
  %x123 = load volatile double, ptr %s
  %r123 = call { double, i32 } @llvm.frexp.f64.i32(double %x123)
  %f123 = extractvalue { double, i32 } %r123, 0
  %e123 = extractvalue { double, i32 } %r123, 1
  %b228 = bitcast double %f123 to i64
  %c228 = icmp ne i64 %b228, 9218868437227405312
  br i1 %c228, label %bad228, label %ok228
bad228:
  ret i32 228
ok228:
  store volatile <2 x float> <float 3.0, float 40.0>, ptr %s
  %fv = load volatile <2 x float>, ptr %s
  %fr = call { <2 x float>, <2 x i32> } @llvm.frexp.v2f32.v2i32(<2 x float> %fv)
  %fr0 = extractvalue { <2 x float>, <2 x i32> } %fr, 0
  %fr1 = extractvalue { <2 x float>, <2 x i32> } %fr, 1
  %fr01 = extractelement <2 x float> %fr0, i32 1
  %fr11 = extractelement <2 x i32> %fr1, i32 1
  %b229 = bitcast float %fr01 to i32
  %c229 = icmp ne i32 %b229, 1059061760
  br i1 %c229, label %bad229, label %ok229
bad229:
  ret i32 229
ok229:
  %c230 = icmp ne i32 %fr11, 6
  br i1 %c230, label %bad230, label %ok230
bad230:
  ret i32 230
ok230:
  %h124.0 = call i32 @half124(i16 32000)
  %g124.0 = shl i32 0, 1
  %q124.0 = or i32 %g124.0, %h124.0
  %h124.1 = call i32 @half124(i16 32256)
  %g124.1 = shl i32 %q124.0, 1
  %q124.1 = or i32 %g124.1, %h124.1
  %h124.2 = call i32 @half124(i16 -1024)
  %g124.2 = shl i32 %q124.1, 1
  %q124.2 = or i32 %g124.2, %h124.2
  %h124.3 = call i32 @half124(i16 -16384)
  %g124.3 = shl i32 %q124.2, 1
  %q124.3 = or i32 %g124.3, %h124.3
  %h124.4 = call i32 @half124(i16 -32767)
  %g124.4 = shl i32 %q124.3, 1
  %q124.4 = or i32 %g124.4, %h124.4
  %h124.5 = call i32 @half124(i16 -32768)
  %g124.5 = shl i32 %q124.4, 1
  %q124.5 = or i32 %g124.5, %h124.5
  %h124.6 = call i32 @half124(i16 0)
  %g124.6 = shl i32 %q124.5, 1
  %q124.6 = or i32 %g124.6, %h124.6
  %h124.7 = call i32 @half124(i16 1)
  %g124.7 = shl i32 %q124.6, 1
  %q124.7 = or i32 %g124.7, %h124.7
  %h124.8 = call i32 @half124(i16 15360)
  %g124.8 = shl i32 %q124.7, 1
  %q124.8 = or i32 %g124.8, %h124.8
  %h124.9 = call i32 @half124(i16 31744)
  %g124.9 = shl i32 %q124.8, 1
  %q124.9 = or i32 %g124.9, %h124.9
  %h124.10 = call i32 @half124(i16 -512)
  %g124.10 = shl i32 %q124.9, 1
  %q124.10 = or i32 %g124.10, %h124.10
  %h124.11 = call i32 @half124(i16 -768)
  %g124.11 = shl i32 %q124.10, 1
  %q124.11 = or i32 %g124.11, %h124.11
  %c231 = icmp ne i32 %q124.11, 0
  br i1 %c231, label %bad231, label %ok231
bad231:
  ret i32 231
ok231:
  %h125.0 = call i32 @half125(i16 32000)
  %g125.0 = shl i32 0, 1
  %q125.0 = or i32 %g125.0, %h125.0
  %h125.1 = call i32 @half125(i16 32256)
  %g125.1 = shl i32 %q125.0, 1
  %q125.1 = or i32 %g125.1, %h125.1
  %h125.2 = call i32 @half125(i16 -1024)
  %g125.2 = shl i32 %q125.1, 1
  %q125.2 = or i32 %g125.2, %h125.2
  %h125.3 = call i32 @half125(i16 -16384)
  %g125.3 = shl i32 %q125.2, 1
  %q125.3 = or i32 %g125.3, %h125.3
  %h125.4 = call i32 @half125(i16 -32767)
  %g125.4 = shl i32 %q125.3, 1
  %q125.4 = or i32 %g125.4, %h125.4
  %h125.5 = call i32 @half125(i16 -32768)
  %g125.5 = shl i32 %q125.4, 1
  %q125.5 = or i32 %g125.5, %h125.5
  %h125.6 = call i32 @half125(i16 0)
  %g125.6 = shl i32 %q125.5, 1
  %q125.6 = or i32 %g125.6, %h125.6
  %h125.7 = call i32 @half125(i16 1)
  %g125.7 = shl i32 %q125.6, 1
  %q125.7 = or i32 %g125.7, %h125.7
  %h125.8 = call i32 @half125(i16 15360)
  %g125.8 = shl i32 %q125.7, 1
  %q125.8 = or i32 %g125.8, %h125.8
  %h125.9 = call i32 @half125(i16 31744)
  %g125.9 = shl i32 %q125.8, 1
  %q125.9 = or i32 %g125.9, %h125.9
  %h125.10 = call i32 @half125(i16 -512)
  %g125.10 = shl i32 %q125.9, 1
  %q125.10 = or i32 %g125.10, %h125.10
  %h125.11 = call i32 @half125(i16 -768)
  %g125.11 = shl i32 %q125.10, 1
  %q125.11 = or i32 %g125.11, %h125.11
  %c232 = icmp ne i32 %q125.11, 2049
  br i1 %c232, label %bad232, label %ok232
bad232:
  ret i32 232
ok232:
  %h126.0 = call i32 @half126(i16 32000)
  %g126.0 = shl i32 0, 1
  %q126.0 = or i32 %g126.0, %h126.0
  %h126.1 = call i32 @half126(i16 32256)
  %g126.1 = shl i32 %q126.0, 1
  %q126.1 = or i32 %g126.1, %h126.1
  %h126.2 = call i32 @half126(i16 -1024)
  %g126.2 = shl i32 %q126.1, 1
  %q126.2 = or i32 %g126.2, %h126.2
  %h126.3 = call i32 @half126(i16 -16384)
  %g126.3 = shl i32 %q126.2, 1
  %q126.3 = or i32 %g126.3, %h126.3
  %h126.4 = call i32 @half126(i16 -32767)
  %g126.4 = shl i32 %q126.3, 1
  %q126.4 = or i32 %g126.4, %h126.4
  %h126.5 = call i32 @half126(i16 -32768)
  %g126.5 = shl i32 %q126.4, 1
  %q126.5 = or i32 %g126.5, %h126.5
  %h126.6 = call i32 @half126(i16 0)
  %g126.6 = shl i32 %q126.5, 1
  %q126.6 = or i32 %g126.6, %h126.6
  %h126.7 = call i32 @half126(i16 1)
  %g126.7 = shl i32 %q126.6, 1
  %q126.7 = or i32 %g126.7, %h126.7
  %h126.8 = call i32 @half126(i16 15360)
  %g126.8 = shl i32 %q126.7, 1
  %q126.8 = or i32 %g126.8, %h126.8
  %h126.9 = call i32 @half126(i16 31744)
  %g126.9 = shl i32 %q126.8, 1
  %q126.9 = or i32 %g126.9, %h126.9
  %h126.10 = call i32 @half126(i16 -512)
  %g126.10 = shl i32 %q126.9, 1
  %q126.10 = or i32 %g126.10, %h126.10
  %h126.11 = call i32 @half126(i16 -768)
  %g126.11 = shl i32 %q126.10, 1
  %q126.11 = or i32 %g126.11, %h126.11
  %c233 = icmp ne i32 %q126.11, 1026
  br i1 %c233, label %bad233, label %ok233
bad233:
  ret i32 233
ok233:
  %h127.0 = call i32 @half127(i16 32000)
  %g127.0 = shl i32 0, 1
  %q127.0 = or i32 %g127.0, %h127.0
  %h127.1 = call i32 @half127(i16 32256)
  %g127.1 = shl i32 %q127.0, 1
  %q127.1 = or i32 %g127.1, %h127.1
  %h127.2 = call i32 @half127(i16 -1024)
  %g127.2 = shl i32 %q127.1, 1
  %q127.2 = or i32 %g127.2, %h127.2
  %h127.3 = call i32 @half127(i16 -16384)
  %g127.3 = shl i32 %q127.2, 1
  %q127.3 = or i32 %g127.3, %h127.3
  %h127.4 = call i32 @half127(i16 -32767)
  %g127.4 = shl i32 %q127.3, 1
  %q127.4 = or i32 %g127.4, %h127.4
  %h127.5 = call i32 @half127(i16 -32768)
  %g127.5 = shl i32 %q127.4, 1
  %q127.5 = or i32 %g127.5, %h127.5
  %h127.6 = call i32 @half127(i16 0)
  %g127.6 = shl i32 %q127.5, 1
  %q127.6 = or i32 %g127.6, %h127.6
  %h127.7 = call i32 @half127(i16 1)
  %g127.7 = shl i32 %q127.6, 1
  %q127.7 = or i32 %g127.7, %h127.7
  %h127.8 = call i32 @half127(i16 15360)
  %g127.8 = shl i32 %q127.7, 1
  %q127.8 = or i32 %g127.8, %h127.8
  %h127.9 = call i32 @half127(i16 31744)
  %g127.9 = shl i32 %q127.8, 1
  %q127.9 = or i32 %g127.9, %h127.9
  %h127.10 = call i32 @half127(i16 -512)
  %g127.10 = shl i32 %q127.9, 1
  %q127.10 = or i32 %g127.10, %h127.10
  %h127.11 = call i32 @half127(i16 -768)
  %g127.11 = shl i32 %q127.10, 1
  %q127.11 = or i32 %g127.11, %h127.11
  %c234 = icmp ne i32 %q127.11, 3075
  br i1 %c234, label %bad234, label %ok234
bad234:
  ret i32 234
ok234:
  %h128.0 = call i32 @half128(i16 32000)
  %g128.0 = shl i32 0, 1
  %q128.0 = or i32 %g128.0, %h128.0
  %h128.1 = call i32 @half128(i16 32256)
  %g128.1 = shl i32 %q128.0, 1
  %q128.1 = or i32 %g128.1, %h128.1
  %h128.2 = call i32 @half128(i16 -1024)
  %g128.2 = shl i32 %q128.1, 1
  %q128.2 = or i32 %g128.2, %h128.2
  %h128.3 = call i32 @half128(i16 -16384)
  %g128.3 = shl i32 %q128.2, 1
  %q128.3 = or i32 %g128.3, %h128.3
  %h128.4 = call i32 @half128(i16 -32767)
  %g128.4 = shl i32 %q128.3, 1
  %q128.4 = or i32 %g128.4, %h128.4
  %h128.5 = call i32 @half128(i16 -32768)
  %g128.5 = shl i32 %q128.4, 1
  %q128.5 = or i32 %g128.5, %h128.5
  %h128.6 = call i32 @half128(i16 0)
  %g128.6 = shl i32 %q128.5, 1
  %q128.6 = or i32 %g128.6, %h128.6
  %h128.7 = call i32 @half128(i16 1)
  %g128.7 = shl i32 %q128.6, 1
  %q128.7 = or i32 %g128.7, %h128.7
  %h128.8 = call i32 @half128(i16 15360)
  %g128.8 = shl i32 %q128.7, 1
  %q128.8 = or i32 %g128.8, %h128.8
  %h128.9 = call i32 @half128(i16 31744)
  %g128.9 = shl i32 %q128.8, 1
  %q128.9 = or i32 %g128.9, %h128.9
  %h128.10 = call i32 @half128(i16 -512)
  %g128.10 = shl i32 %q128.9, 1
  %q128.10 = or i32 %g128.10, %h128.10
  %h128.11 = call i32 @half128(i16 -768)
  %g128.11 = shl i32 %q128.10, 1
  %q128.11 = or i32 %g128.11, %h128.11
  %c235 = icmp ne i32 %q128.11, 512
  br i1 %c235, label %bad235, label %ok235
bad235:
  ret i32 235
ok235:
  %h129.0 = call i32 @half129(i16 32000)
  %g129.0 = shl i32 0, 1
  %q129.0 = or i32 %g129.0, %h129.0
  %h129.1 = call i32 @half129(i16 32256)
  %g129.1 = shl i32 %q129.0, 1
  %q129.1 = or i32 %g129.1, %h129.1
  %h129.2 = call i32 @half129(i16 -1024)
  %g129.2 = shl i32 %q129.1, 1
  %q129.2 = or i32 %g129.2, %h129.2
  %h129.3 = call i32 @half129(i16 -16384)
  %g129.3 = shl i32 %q129.2, 1
  %q129.3 = or i32 %g129.3, %h129.3
  %h129.4 = call i32 @half129(i16 -32767)
  %g129.4 = shl i32 %q129.3, 1
  %q129.4 = or i32 %g129.4, %h129.4
  %h129.5 = call i32 @half129(i16 -32768)
  %g129.5 = shl i32 %q129.4, 1
  %q129.5 = or i32 %g129.5, %h129.5
  %h129.6 = call i32 @half129(i16 0)
  %g129.6 = shl i32 %q129.5, 1
  %q129.6 = or i32 %g129.6, %h129.6
  %h129.7 = call i32 @half129(i16 1)
  %g129.7 = shl i32 %q129.6, 1
  %q129.7 = or i32 %g129.7, %h129.7
  %h129.8 = call i32 @half129(i16 15360)
  %g129.8 = shl i32 %q129.7, 1
  %q129.8 = or i32 %g129.8, %h129.8
  %h129.9 = call i32 @half129(i16 31744)
  %g129.9 = shl i32 %q129.8, 1
  %q129.9 = or i32 %g129.9, %h129.9
  %h129.10 = call i32 @half129(i16 -512)
  %g129.10 = shl i32 %q129.9, 1
  %q129.10 = or i32 %g129.10, %h129.10
  %h129.11 = call i32 @half129(i16 -768)
  %g129.11 = shl i32 %q129.10, 1
  %q129.11 = or i32 %g129.11, %h129.11
  %c236 = icmp ne i32 %q129.11, 256
  br i1 %c236, label %bad236, label %ok236
bad236:
  ret i32 236
ok236:
  %h130.0 = call i32 @half130(i16 32000)
  %g130.0 = shl i32 0, 1
  %q130.0 = or i32 %g130.0, %h130.0
  %h130.1 = call i32 @half130(i16 32256)
  %g130.1 = shl i32 %q130.0, 1
  %q130.1 = or i32 %g130.1, %h130.1
  %h130.2 = call i32 @half130(i16 -1024)
  %g130.2 = shl i32 %q130.1, 1
  %q130.2 = or i32 %g130.2, %h130.2
  %h130.3 = call i32 @half130(i16 -16384)
  %g130.3 = shl i32 %q130.2, 1
  %q130.3 = or i32 %g130.3, %h130.3
  %h130.4 = call i32 @half130(i16 -32767)
  %g130.4 = shl i32 %q130.3, 1
  %q130.4 = or i32 %g130.4, %h130.4
  %h130.5 = call i32 @half130(i16 -32768)
  %g130.5 = shl i32 %q130.4, 1
  %q130.5 = or i32 %g130.5, %h130.5
  %h130.6 = call i32 @half130(i16 0)
  %g130.6 = shl i32 %q130.5, 1
  %q130.6 = or i32 %g130.6, %h130.6
  %h130.7 = call i32 @half130(i16 1)
  %g130.7 = shl i32 %q130.6, 1
  %q130.7 = or i32 %g130.7, %h130.7
  %h130.8 = call i32 @half130(i16 15360)
  %g130.8 = shl i32 %q130.7, 1
  %q130.8 = or i32 %g130.8, %h130.8
  %h130.9 = call i32 @half130(i16 31744)
  %g130.9 = shl i32 %q130.8, 1
  %q130.9 = or i32 %g130.9, %h130.9
  %h130.10 = call i32 @half130(i16 -512)
  %g130.10 = shl i32 %q130.9, 1
  %q130.10 = or i32 %g130.10, %h130.10
  %h130.11 = call i32 @half130(i16 -768)
  %g130.11 = shl i32 %q130.10, 1
  %q130.11 = or i32 %g130.11, %h130.11
  %c237 = icmp ne i32 %q130.11, 128
  br i1 %c237, label %bad237, label %ok237
bad237:
  ret i32 237
ok237:
  %h131.0 = call i32 @half131(i16 32000)
  %g131.0 = shl i32 0, 1
  %q131.0 = or i32 %g131.0, %h131.0
  %h131.1 = call i32 @half131(i16 32256)
  %g131.1 = shl i32 %q131.0, 1
  %q131.1 = or i32 %g131.1, %h131.1
  %h131.2 = call i32 @half131(i16 -1024)
  %g131.2 = shl i32 %q131.1, 1
  %q131.2 = or i32 %g131.2, %h131.2
  %h131.3 = call i32 @half131(i16 -16384)
  %g131.3 = shl i32 %q131.2, 1
  %q131.3 = or i32 %g131.3, %h131.3
  %h131.4 = call i32 @half131(i16 -32767)
  %g131.4 = shl i32 %q131.3, 1
  %q131.4 = or i32 %g131.4, %h131.4
  %h131.5 = call i32 @half131(i16 -32768)
  %g131.5 = shl i32 %q131.4, 1
  %q131.5 = or i32 %g131.5, %h131.5
  %h131.6 = call i32 @half131(i16 0)
  %g131.6 = shl i32 %q131.5, 1
  %q131.6 = or i32 %g131.6, %h131.6
  %h131.7 = call i32 @half131(i16 1)
  %g131.7 = shl i32 %q131.6, 1
  %q131.7 = or i32 %g131.7, %h131.7
  %h131.8 = call i32 @half131(i16 15360)
  %g131.8 = shl i32 %q131.7, 1
  %q131.8 = or i32 %g131.8, %h131.8
  %h131.9 = call i32 @half131(i16 31744)
  %g131.9 = shl i32 %q131.8, 1
  %q131.9 = or i32 %g131.9, %h131.9
  %h131.10 = call i32 @half131(i16 -512)
  %g131.10 = shl i32 %q131.9, 1
  %q131.10 = or i32 %g131.10, %h131.10
  %h131.11 = call i32 @half131(i16 -768)
  %g131.11 = shl i32 %q131.10, 1
  %q131.11 = or i32 %g131.11, %h131.11
  %c238 = icmp ne i32 %q131.11, 64
  br i1 %c238, label %bad238, label %ok238
bad238:
  ret i32 238
ok238:
  %h132.0 = call i32 @half132(i16 32000)
  %g132.0 = shl i32 0, 1
  %q132.0 = or i32 %g132.0, %h132.0
  %h132.1 = call i32 @half132(i16 32256)
  %g132.1 = shl i32 %q132.0, 1
  %q132.1 = or i32 %g132.1, %h132.1
  %h132.2 = call i32 @half132(i16 -1024)
  %g132.2 = shl i32 %q132.1, 1
  %q132.2 = or i32 %g132.2, %h132.2
  %h132.3 = call i32 @half132(i16 -16384)
  %g132.3 = shl i32 %q132.2, 1
  %q132.3 = or i32 %g132.3, %h132.3
  %h132.4 = call i32 @half132(i16 -32767)
  %g132.4 = shl i32 %q132.3, 1
  %q132.4 = or i32 %g132.4, %h132.4
  %h132.5 = call i32 @half132(i16 -32768)
  %g132.5 = shl i32 %q132.4, 1
  %q132.5 = or i32 %g132.5, %h132.5
  %h132.6 = call i32 @half132(i16 0)
  %g132.6 = shl i32 %q132.5, 1
  %q132.6 = or i32 %g132.6, %h132.6
  %h132.7 = call i32 @half132(i16 1)
  %g132.7 = shl i32 %q132.6, 1
  %q132.7 = or i32 %g132.7, %h132.7
  %h132.8 = call i32 @half132(i16 15360)
  %g132.8 = shl i32 %q132.7, 1
  %q132.8 = or i32 %g132.8, %h132.8
  %h132.9 = call i32 @half132(i16 31744)
  %g132.9 = shl i32 %q132.8, 1
  %q132.9 = or i32 %g132.9, %h132.9
  %h132.10 = call i32 @half132(i16 -512)
  %g132.10 = shl i32 %q132.9, 1
  %q132.10 = or i32 %g132.10, %h132.10
  %h132.11 = call i32 @half132(i16 -768)
  %g132.11 = shl i32 %q132.10, 1
  %q132.11 = or i32 %g132.11, %h132.11
  %c239 = icmp ne i32 %q132.11, 32
  br i1 %c239, label %bad239, label %ok239
bad239:
  ret i32 239
ok239:
  %h133.0 = call i32 @half133(i16 32000)
  %g133.0 = shl i32 0, 1
  %q133.0 = or i32 %g133.0, %h133.0
  %h133.1 = call i32 @half133(i16 32256)
  %g133.1 = shl i32 %q133.0, 1
  %q133.1 = or i32 %g133.1, %h133.1
  %h133.2 = call i32 @half133(i16 -1024)
  %g133.2 = shl i32 %q133.1, 1
  %q133.2 = or i32 %g133.2, %h133.2
  %h133.3 = call i32 @half133(i16 -16384)
  %g133.3 = shl i32 %q133.2, 1
  %q133.3 = or i32 %g133.3, %h133.3
  %h133.4 = call i32 @half133(i16 -32767)
  %g133.4 = shl i32 %q133.3, 1
  %q133.4 = or i32 %g133.4, %h133.4
  %h133.5 = call i32 @half133(i16 -32768)
  %g133.5 = shl i32 %q133.4, 1
  %q133.5 = or i32 %g133.5, %h133.5
  %h133.6 = call i32 @half133(i16 0)
  %g133.6 = shl i32 %q133.5, 1
  %q133.6 = or i32 %g133.6, %h133.6
  %h133.7 = call i32 @half133(i16 1)
  %g133.7 = shl i32 %q133.6, 1
  %q133.7 = or i32 %g133.7, %h133.7
  %h133.8 = call i32 @half133(i16 15360)
  %g133.8 = shl i32 %q133.7, 1
  %q133.8 = or i32 %g133.8, %h133.8
  %h133.9 = call i32 @half133(i16 31744)
  %g133.9 = shl i32 %q133.8, 1
  %q133.9 = or i32 %g133.9, %h133.9
  %h133.10 = call i32 @half133(i16 -512)
  %g133.10 = shl i32 %q133.9, 1
  %q133.10 = or i32 %g133.10, %h133.10
  %h133.11 = call i32 @half133(i16 -768)
  %g133.11 = shl i32 %q133.10, 1
  %q133.11 = or i32 %g133.11, %h133.11
  %c240 = icmp ne i32 %q133.11, 16
  br i1 %c240, label %bad240, label %ok240
bad240:
  ret i32 240
ok240:
  %h134.0 = call i32 @half134(i16 32000)
  %g134.0 = shl i32 0, 1
  %q134.0 = or i32 %g134.0, %h134.0
  %h134.1 = call i32 @half134(i16 32256)
  %g134.1 = shl i32 %q134.0, 1
  %q134.1 = or i32 %g134.1, %h134.1
  %h134.2 = call i32 @half134(i16 -1024)
  %g134.2 = shl i32 %q134.1, 1
  %q134.2 = or i32 %g134.2, %h134.2
  %h134.3 = call i32 @half134(i16 -16384)
  %g134.3 = shl i32 %q134.2, 1
  %q134.3 = or i32 %g134.3, %h134.3
  %h134.4 = call i32 @half134(i16 -32767)
  %g134.4 = shl i32 %q134.3, 1
  %q134.4 = or i32 %g134.4, %h134.4
  %h134.5 = call i32 @half134(i16 -32768)
  %g134.5 = shl i32 %q134.4, 1
  %q134.5 = or i32 %g134.5, %h134.5
  %h134.6 = call i32 @half134(i16 0)
  %g134.6 = shl i32 %q134.5, 1
  %q134.6 = or i32 %g134.6, %h134.6
  %h134.7 = call i32 @half134(i16 1)
  %g134.7 = shl i32 %q134.6, 1
  %q134.7 = or i32 %g134.7, %h134.7
  %h134.8 = call i32 @half134(i16 15360)
  %g134.8 = shl i32 %q134.7, 1
  %q134.8 = or i32 %g134.8, %h134.8
  %h134.9 = call i32 @half134(i16 31744)
  %g134.9 = shl i32 %q134.8, 1
  %q134.9 = or i32 %g134.9, %h134.9
  %h134.10 = call i32 @half134(i16 -512)
  %g134.10 = shl i32 %q134.9, 1
  %q134.10 = or i32 %g134.10, %h134.10
  %h134.11 = call i32 @half134(i16 -768)
  %g134.11 = shl i32 %q134.10, 1
  %q134.11 = or i32 %g134.11, %h134.11
  %c241 = icmp ne i32 %q134.11, 8
  br i1 %c241, label %bad241, label %ok241
bad241:
  ret i32 241
ok241:
  %h135.0 = call i32 @half135(i16 32000)
  %g135.0 = shl i32 0, 1
  %q135.0 = or i32 %g135.0, %h135.0
  %h135.1 = call i32 @half135(i16 32256)
  %g135.1 = shl i32 %q135.0, 1
  %q135.1 = or i32 %g135.1, %h135.1
  %h135.2 = call i32 @half135(i16 -1024)
  %g135.2 = shl i32 %q135.1, 1
  %q135.2 = or i32 %g135.2, %h135.2
  %h135.3 = call i32 @half135(i16 -16384)
  %g135.3 = shl i32 %q135.2, 1
  %q135.3 = or i32 %g135.3, %h135.3
  %h135.4 = call i32 @half135(i16 -32767)
  %g135.4 = shl i32 %q135.3, 1
  %q135.4 = or i32 %g135.4, %h135.4
  %h135.5 = call i32 @half135(i16 -32768)
  %g135.5 = shl i32 %q135.4, 1
  %q135.5 = or i32 %g135.5, %h135.5
  %h135.6 = call i32 @half135(i16 0)
  %g135.6 = shl i32 %q135.5, 1
  %q135.6 = or i32 %g135.6, %h135.6
  %h135.7 = call i32 @half135(i16 1)
  %g135.7 = shl i32 %q135.6, 1
  %q135.7 = or i32 %g135.7, %h135.7
  %h135.8 = call i32 @half135(i16 15360)
  %g135.8 = shl i32 %q135.7, 1
  %q135.8 = or i32 %g135.8, %h135.8
  %h135.9 = call i32 @half135(i16 31744)
  %g135.9 = shl i32 %q135.8, 1
  %q135.9 = or i32 %g135.9, %h135.9
  %h135.10 = call i32 @half135(i16 -512)
  %g135.10 = shl i32 %q135.9, 1
  %q135.10 = or i32 %g135.10, %h135.10
  %h135.11 = call i32 @half135(i16 -768)
  %g135.11 = shl i32 %q135.10, 1
  %q135.11 = or i32 %g135.11, %h135.11
  %c242 = icmp ne i32 %q135.11, 264
  br i1 %c242, label %bad242, label %ok242
bad242:
  ret i32 242
ok242:
  %h136.0 = call i32 @half136(i16 32000)
  %g136.0 = shl i32 0, 1
  %q136.0 = or i32 %g136.0, %h136.0
  %h136.1 = call i32 @half136(i16 32256)
  %g136.1 = shl i32 %q136.0, 1
  %q136.1 = or i32 %g136.1, %h136.1
  %h136.2 = call i32 @half136(i16 -1024)
  %g136.2 = shl i32 %q136.1, 1
  %q136.2 = or i32 %g136.2, %h136.2
  %h136.3 = call i32 @half136(i16 -16384)
  %g136.3 = shl i32 %q136.2, 1
  %q136.3 = or i32 %g136.3, %h136.3
  %h136.4 = call i32 @half136(i16 -32767)
  %g136.4 = shl i32 %q136.3, 1
  %q136.4 = or i32 %g136.4, %h136.4
  %h136.5 = call i32 @half136(i16 -32768)
  %g136.5 = shl i32 %q136.4, 1
  %q136.5 = or i32 %g136.5, %h136.5
  %h136.6 = call i32 @half136(i16 0)
  %g136.6 = shl i32 %q136.5, 1
  %q136.6 = or i32 %g136.6, %h136.6
  %h136.7 = call i32 @half136(i16 1)
  %g136.7 = shl i32 %q136.6, 1
  %q136.7 = or i32 %g136.7, %h136.7
  %h136.8 = call i32 @half136(i16 15360)
  %g136.8 = shl i32 %q136.7, 1
  %q136.8 = or i32 %g136.8, %h136.8
  %h136.9 = call i32 @half136(i16 31744)
  %g136.9 = shl i32 %q136.8, 1
  %q136.9 = or i32 %g136.9, %h136.9
  %h136.10 = call i32 @half136(i16 -512)
  %g136.10 = shl i32 %q136.9, 1
  %q136.10 = or i32 %g136.10, %h136.10
  %h136.11 = call i32 @half136(i16 -768)
  %g136.11 = shl i32 %q136.10, 1
  %q136.11 = or i32 %g136.11, %h136.11
  %c243 = icmp ne i32 %q136.11, 4
  br i1 %c243, label %bad243, label %ok243
bad243:
  ret i32 243
ok243:
  %h137.0 = call i32 @half137(i16 32000)
  %g137.0 = shl i32 0, 1
  %q137.0 = or i32 %g137.0, %h137.0
  %h137.1 = call i32 @half137(i16 32256)
  %g137.1 = shl i32 %q137.0, 1
  %q137.1 = or i32 %g137.1, %h137.1
  %h137.2 = call i32 @half137(i16 -1024)
  %g137.2 = shl i32 %q137.1, 1
  %q137.2 = or i32 %g137.2, %h137.2
  %h137.3 = call i32 @half137(i16 -16384)
  %g137.3 = shl i32 %q137.2, 1
  %q137.3 = or i32 %g137.3, %h137.3
  %h137.4 = call i32 @half137(i16 -32767)
  %g137.4 = shl i32 %q137.3, 1
  %q137.4 = or i32 %g137.4, %h137.4
  %h137.5 = call i32 @half137(i16 -32768)
  %g137.5 = shl i32 %q137.4, 1
  %q137.5 = or i32 %g137.5, %h137.5
  %h137.6 = call i32 @half137(i16 0)
  %g137.6 = shl i32 %q137.5, 1
  %q137.6 = or i32 %g137.6, %h137.6
  %h137.7 = call i32 @half137(i16 1)
  %g137.7 = shl i32 %q137.6, 1
  %q137.7 = or i32 %g137.7, %h137.7
  %h137.8 = call i32 @half137(i16 15360)
  %g137.8 = shl i32 %q137.7, 1
  %q137.8 = or i32 %g137.8, %h137.8
  %h137.9 = call i32 @half137(i16 31744)
  %g137.9 = shl i32 %q137.8, 1
  %q137.9 = or i32 %g137.9, %h137.9
  %h137.10 = call i32 @half137(i16 -512)
  %g137.10 = shl i32 %q137.9, 1
  %q137.10 = or i32 %g137.10, %h137.10
  %h137.11 = call i32 @half137(i16 -768)
  %g137.11 = shl i32 %q137.10, 1
  %q137.11 = or i32 %g137.11, %h137.11
  %c244 = icmp ne i32 %q137.11, 516
  br i1 %c244, label %bad244, label %ok244
bad244:
  ret i32 244
ok244:
  %h138.0 = call i32 @half138(i16 32000)
  %g138.0 = shl i32 0, 1
  %q138.0 = or i32 %g138.0, %h138.0
  %h138.1 = call i32 @half138(i16 32256)
  %g138.1 = shl i32 %q138.0, 1
  %q138.1 = or i32 %g138.1, %h138.1
  %h138.2 = call i32 @half138(i16 -1024)
  %g138.2 = shl i32 %q138.1, 1
  %q138.2 = or i32 %g138.2, %h138.2
  %h138.3 = call i32 @half138(i16 -16384)
  %g138.3 = shl i32 %q138.2, 1
  %q138.3 = or i32 %g138.3, %h138.3
  %h138.4 = call i32 @half138(i16 -32767)
  %g138.4 = shl i32 %q138.3, 1
  %q138.4 = or i32 %g138.4, %h138.4
  %h138.5 = call i32 @half138(i16 -32768)
  %g138.5 = shl i32 %q138.4, 1
  %q138.5 = or i32 %g138.5, %h138.5
  %h138.6 = call i32 @half138(i16 0)
  %g138.6 = shl i32 %q138.5, 1
  %q138.6 = or i32 %g138.6, %h138.6
  %h138.7 = call i32 @half138(i16 1)
  %g138.7 = shl i32 %q138.6, 1
  %q138.7 = or i32 %g138.7, %h138.7
  %h138.8 = call i32 @half138(i16 15360)
  %g138.8 = shl i32 %q138.7, 1
  %q138.8 = or i32 %g138.8, %h138.8
  %h138.9 = call i32 @half138(i16 31744)
  %g138.9 = shl i32 %q138.8, 1
  %q138.9 = or i32 %g138.9, %h138.9
  %h138.10 = call i32 @half138(i16 -512)
  %g138.10 = shl i32 %q138.9, 1
  %q138.10 = or i32 %g138.10, %h138.10
  %h138.11 = call i32 @half138(i16 -768)
  %g138.11 = shl i32 %q138.10, 1
  %q138.11 = or i32 %g138.11, %h138.11
  %c245 = icmp ne i32 %q138.11, 4095
  br i1 %c245, label %bad245, label %ok245
bad245:
  ret i32 245
ok245:
  store volatile <4 x float> <float 0x7FF8000000000000, float 0x7FF0000000000000, float 1.0, float 0xFFF0000000000000>, ptr %w
  %cv = load volatile <4 x float>, ptr %w
  %cl = call <4 x i1> @llvm.is.fpclass.v4f32(<4 x float> %cv, i32 516)
  %cb = bitcast <4 x i1> %cl to i4
  %c246 = icmp ne i4 %cb, -6
  br i1 %c246, label %bad246, label %ok246
bad246:
  ret i32 246
ok246:
  store volatile float 0x3FF0000000000000, ptr %s
  %x139 = load volatile float, ptr %s
  store volatile float 0x4000000000000000, ptr %s
  %y139 = load volatile float, ptr %s
  %r139 = call float @llvm.maximum.f32(float %x139, float %y139)
  %b247 = bitcast float %r139 to i32
  %c247 = icmp ne i32 %b247, 1073741824
  br i1 %c247, label %bad247, label %ok247
bad247:
  ret i32 247
ok247:
  store volatile float 0x4000000000000000, ptr %s
  %x140 = load volatile float, ptr %s
  store volatile float 0xBFF0000000000000, ptr %s
  %y140 = load volatile float, ptr %s
  %r140 = call float @llvm.maximum.f32(float %x140, float %y140)
  %b248 = bitcast float %r140 to i32
  %c248 = icmp ne i32 %b248, 1073741824
  br i1 %c248, label %bad248, label %ok248
bad248:
  ret i32 248
ok248:
  store volatile float 0x0000000000000000, ptr %s
  %x141 = load volatile float, ptr %s
  store volatile float 0x8000000000000000, ptr %s
  %y141 = load volatile float, ptr %s
  %r141 = call float @llvm.maximum.f32(float %x141, float %y141)
  %b249 = bitcast float %r141 to i32
  %c249 = icmp ne i32 %b249, 0
  br i1 %c249, label %bad249, label %ok249
bad249:
  ret i32 249
ok249:
  store volatile float 0x8000000000000000, ptr %s
  %x142 = load volatile float, ptr %s
  store volatile float 0x0000000000000000, ptr %s
  %y142 = load volatile float, ptr %s
  %r142 = call float @llvm.maximum.f32(float %x142, float %y142)
  %b250 = bitcast float %r142 to i32
  %c250 = icmp ne i32 %b250, 0
  br i1 %c250, label %bad250, label %ok250
bad250:
  ret i32 250
ok250:
  store volatile float 0x7FF8000000000000, ptr %s
  %x143 = load volatile float, ptr %s
  store volatile float 0x3FF0000000000000, ptr %s
  %y143 = load volatile float, ptr %s
  %r143 = call float @llvm.maximum.f32(float %x143, float %y143)
  %n143 = fcmp uno float %r143, %r143
  %c251 = icmp ne i1 %n143, true
  br i1 %c251, label %bad251, label %ok251
bad251:
  ret i32 251
ok251:
  store volatile float 0x3FF0000000000000, ptr %s
  %x144 = load volatile float, ptr %s
  store volatile float 0x7FF8000000000000, ptr %s
  %y144 = load volatile float, ptr %s
  %r144 = call float @llvm.maximum.f32(float %x144, float %y144)
  %n144 = fcmp uno float %r144, %r144
  %c252 = icmp ne i1 %n144, true
  br i1 %c252, label %bad252, label %ok252
bad252:
  ret i32 252
ok252:
  store volatile float 0x3FF0000000000000, ptr %s
  %x145 = load volatile float, ptr %s
  store volatile float 0x4000000000000000, ptr %s
  %y145 = load volatile float, ptr %s
  %r145 = call float @llvm.minimum.f32(float %x145, float %y145)
  %b253 = bitcast float %r145 to i32
  %c253 = icmp ne i32 %b253, 1065353216
  br i1 %c253, label %bad253, label %ok253
bad253:
  ret i32 253
ok253:
  store volatile float 0x4000000000000000, ptr %s
  %x146 = load volatile float, ptr %s
  store volatile float 0xBFF0000000000000, ptr %s
  %y146 = load volatile float, ptr %s
  %r146 = call float @llvm.minimum.f32(float %x146, float %y146)
  %b254 = bitcast float %r146 to i32
  %c254 = icmp ne i32 %b254, -1082130432
  br i1 %c254, label %bad254, label %ok254
bad254:
  ret i32 254
ok254:
  store volatile float 0x0000000000000000, ptr %s
  %x147 = load volatile float, ptr %s
  store volatile float 0x8000000000000000, ptr %s
  %y147 = load volatile float, ptr %s
  %r147 = call float @llvm.minimum.f32(float %x147, float %y147)
  %b255 = bitcast float %r147 to i32
  %c255 = icmp ne i32 %b255, -2147483648
  br i1 %c255, label %bad255, label %ok255
bad255:
  ret i32 255
ok255:
  store volatile float 0x8000000000000000, ptr %s
  %x148 = load volatile float, ptr %s
  store volatile float 0x0000000000000000, ptr %s
  %y148 = load volatile float, ptr %s
  %r148 = call float @llvm.minimum.f32(float %x148, float %y148)
  %b256 = bitcast float %r148 to i32
  %c256 = icmp ne i32 %b256, -2147483648
  br i1 %c256, label %bad256, label %ok256
bad256:
  ret i32 255
ok256:
  store volatile float 0x7FF8000000000000, ptr %s
  %x149 = load volatile float, ptr %s
  store volatile float 0x3FF0000000000000, ptr %s
  %y149 = load volatile float, ptr %s
  %r149 = call float @llvm.minimum.f32(float %x149, float %y149)
  %n149 = fcmp uno float %r149, %r149
  %c257 = icmp ne i1 %n149, true
  br i1 %c257, label %bad257, label %ok257
bad257:
  ret i32 255
ok257:
  store volatile float 0x3FF0000000000000, ptr %s
  %x150 = load volatile float, ptr %s
  store volatile float 0x7FF8000000000000, ptr %s
  %y150 = load volatile float, ptr %s
  %r150 = call float @llvm.minimum.f32(float %x150, float %y150)
  %n150 = fcmp uno float %r150, %r150
  %c258 = icmp ne i1 %n150, true
  br i1 %c258, label %bad258, label %ok258
bad258:
  ret i32 255
ok258:
  store volatile double 0x3FF0000000000000, ptr %s
  %x151 = load volatile double, ptr %s
  store volatile double 0x4000000000000000, ptr %s
  %y151 = load volatile double, ptr %s
  %r151 = call double @llvm.maximum.f64(double %x151, double %y151)
  %b259 = bitcast double %r151 to i64
  %c259 = icmp ne i64 %b259, 4611686018427387904
  br i1 %c259, label %bad259, label %ok259
bad259:
  ret i32 255
ok259:
  store volatile double 0x4000000000000000, ptr %s
  %x152 = load volatile double, ptr %s
  store volatile double 0xBFF0000000000000, ptr %s
  %y152 = load volatile double, ptr %s
  %r152 = call double @llvm.maximum.f64(double %x152, double %y152)
  %b260 = bitcast double %r152 to i64
  %c260 = icmp ne i64 %b260, 4611686018427387904
  br i1 %c260, label %bad260, label %ok260
bad260:
  ret i32 255
ok260:
  store volatile double 0x0000000000000000, ptr %s
  %x153 = load volatile double, ptr %s
  store volatile double 0x8000000000000000, ptr %s
  %y153 = load volatile double, ptr %s
  %r153 = call double @llvm.maximum.f64(double %x153, double %y153)
  %b261 = bitcast double %r153 to i64
  %c261 = icmp ne i64 %b261, 0
  br i1 %c261, label %bad261, label %ok261
bad261:
  ret i32 255
ok261:
  store volatile double 0x8000000000000000, ptr %s
  %x154 = load volatile double, ptr %s
  store volatile double 0x0000000000000000, ptr %s
  %y154 = load volatile double, ptr %s
  %r154 = call double @llvm.maximum.f64(double %x154, double %y154)
  %b262 = bitcast double %r154 to i64
  %c262 = icmp ne i64 %b262, 0
  br i1 %c262, label %bad262, label %ok262
bad262:
  ret i32 255
ok262:
  store volatile double 0x7FF8000000000000, ptr %s
  %x155 = load volatile double, ptr %s
  store volatile double 0x3FF0000000000000, ptr %s
  %y155 = load volatile double, ptr %s
  %r155 = call double @llvm.maximum.f64(double %x155, double %y155)
  %n155 = fcmp uno double %r155, %r155
  %c263 = icmp ne i1 %n155, true
  br i1 %c263, label %bad263, label %ok263
bad263:
  ret i32 255
ok263:
  store volatile double 0x3FF0000000000000, ptr %s
  %x156 = load volatile double, ptr %s
  store volatile double 0x7FF8000000000000, ptr %s
  %y156 = load volatile double, ptr %s
  %r156 = call double @llvm.maximum.f64(double %x156, double %y156)
  %n156 = fcmp uno double %r156, %r156
  %c264 = icmp ne i1 %n156, true
  br i1 %c264, label %bad264, label %ok264
bad264:
  ret i32 255
ok264:
  store volatile double 0x3FF0000000000000, ptr %s
  %x157 = load volatile double, ptr %s
  store volatile double 0x4000000000000000, ptr %s
  %y157 = load volatile double, ptr %s
  %r157 = call double @llvm.minimum.f64(double %x157, double %y157)
  %b265 = bitcast double %r157 to i64
  %c265 = icmp ne i64 %b265, 4607182418800017408
  br i1 %c265, label %bad265, label %ok265
bad265:
  ret i32 255
ok265:
  store volatile double 0x4000000000000000, ptr %s
  %x158 = load volatile double, ptr %s
  store volatile double 0xBFF0000000000000, ptr %s
  %y158 = load volatile double, ptr %s
  %r158 = call double @llvm.minimum.f64(double %x158, double %y158)
  %b266 = bitcast double %r158 to i64
  %c266 = icmp ne i64 %b266, -4616189618054758400
  br i1 %c266, label %bad266, label %ok266
bad266:
  ret i32 255
ok266:
  store volatile double 0x0000000000000000, ptr %s
  %x159 = load volatile double, ptr %s
  store volatile double 0x8000000000000000, ptr %s
  %y159 = load volatile double, ptr %s
  %r159 = call double @llvm.minimum.f64(double %x159, double %y159)
  %b267 = bitcast double %r159 to i64
  %c267 = icmp ne i64 %b267, -9223372036854775808
  br i1 %c267, label %bad267, label %ok267
bad267:
  ret i32 255
ok267:
  store volatile double 0x8000000000000000, ptr %s
  %x160 = load volatile double, ptr %s
  store volatile double 0x0000000000000000, ptr %s
  %y160 = load volatile double, ptr %s
  %r160 = call double @llvm.minimum.f64(double %x160, double %y160)
  %b268 = bitcast double %r160 to i64
  %c268 = icmp ne i64 %b268, -9223372036854775808
  br i1 %c268, label %bad268, label %ok268
bad268:
  ret i32 255
ok268:
  store volatile double 0x7FF8000000000000, ptr %s
  %x161 = load volatile double, ptr %s
  store volatile double 0x3FF0000000000000, ptr %s
  %y161 = load volatile double, ptr %s
  %r161 = call double @llvm.minimum.f64(double %x161, double %y161)
  %n161 = fcmp uno double %r161, %r161
  %c269 = icmp ne i1 %n161, true
  br i1 %c269, label %bad269, label %ok269
bad269:
  ret i32 255
ok269:
  store volatile double 0x3FF0000000000000, ptr %s
  %x162 = load volatile double, ptr %s
  store volatile double 0x7FF8000000000000, ptr %s
  %y162 = load volatile double, ptr %s
  %r162 = call double @llvm.minimum.f64(double %x162, double %y162)
  %n162 = fcmp uno double %r162, %r162
  %c270 = icmp ne i1 %n162, true
  br i1 %c270, label %bad270, label %ok270
bad270:
  ret i32 255
ok270:
  store volatile <4 x float> <float 1.5, float -2.0, float 8.0, float 4.0>, ptr %w
  %rv = load volatile <4 x float>, ptr %w
  %rd.fmax = call float @llvm.vector.reduce.fmax.v4f32(<4 x float> %rv)
  %b271 = bitcast float %rd.fmax to i32
  %c271 = icmp ne i32 %b271, 1090519040
  br i1 %c271, label %bad271, label %ok271
bad271:
  ret i32 255
ok271:
  %rd.fmin = call float @llvm.vector.reduce.fmin.v4f32(<4 x float> %rv)
  %b272 = bitcast float %rd.fmin to i32
  %c272 = icmp ne i32 %b272, -1073741824
  br i1 %c272, label %bad272, label %ok272
bad272:
  ret i32 255
ok272:
  %rd.fmaximum = call float @llvm.vector.reduce.fmaximum.v4f32(<4 x float> %rv)
  %b273 = bitcast float %rd.fmaximum to i32
  %c273 = icmp ne i32 %b273, 1090519040
  br i1 %c273, label %bad273, label %ok273
bad273:
  ret i32 255
ok273:
  %rd.fadd = call float @llvm.vector.reduce.fadd.v4f32(float 1.0, <4 x float> %rv)
  %b274 = bitcast float %rd.fadd to i32
  %c274 = icmp ne i32 %b274, 1095237632
  br i1 %c274, label %bad274, label %ok274
bad274:
  ret i32 255
ok274:
  %rd.fmul = call float @llvm.vector.reduce.fmul.v4f32(float 1.0, <4 x float> %rv)
  %b275 = bitcast float %rd.fmul to i32
  %c275 = icmp ne i32 %b275, -1027604480
  br i1 %c275, label %bad275, label %ok275
bad275:
  ret i32 255
ok275:
  call void @llvm.set.rounding(i32 0)
  %rm0 = call i32 @llvm.get.rounding()
  store volatile double 2.5, ptr %s
  %rx0 = load volatile double, ptr %s
  %ri0 = call i64 @llvm.x86.sse2.cvtsd2si64(<2 x double> <double -2.75, double 0.0>)
  %c276 = icmp ne i32 %rm0, 0
  br i1 %c276, label %bad276, label %ok276
bad276:
  ret i32 255
ok276:
  %c277 = icmp ne i64 %ri0, -2
  br i1 %c277, label %bad277, label %ok277
bad277:
  ret i32 255
ok277:
  call void @llvm.set.rounding(i32 2)
  %rm2 = call i32 @llvm.get.rounding()
  store volatile double 2.5, ptr %s
  %rx2 = load volatile double, ptr %s
  %ri2 = call i64 @llvm.x86.sse2.cvtsd2si64(<2 x double> <double -2.75, double 0.0>)
  %c278 = icmp ne i32 %rm2, 2
  br i1 %c278, label %bad278, label %ok278
bad278:
  ret i32 255
ok278:
  %c279 = icmp ne i64 %ri2, -2
  br i1 %c279, label %bad279, label %ok279
bad279:
  ret i32 255
ok279:
  call void @llvm.set.rounding(i32 3)
  %rm3 = call i32 @llvm.get.rounding()
  store volatile double 2.5, ptr %s
  %rx3 = load volatile double, ptr %s
  %ri3 = call i64 @llvm.x86.sse2.cvtsd2si64(<2 x double> <double -2.75, double 0.0>)
  %c280 = icmp ne i32 %rm3, 3
  br i1 %c280, label %bad280, label %ok280
bad280:
  ret i32 255
ok280:
  %c281 = icmp ne i64 %ri3, -3
  br i1 %c281, label %bad281, label %ok281
bad281:
  ret i32 255
ok281:
  call void @llvm.set.rounding(i32 1)
  %rm1 = call i32 @llvm.get.rounding()
  store volatile double 2.5, ptr %s
  %rx1 = load volatile double, ptr %s
  %ri1 = call i64 @llvm.x86.sse2.cvtsd2si64(<2 x double> <double -2.75, double 0.0>)
  %c282 = icmp ne i32 %rm1, 1
  br i1 %c282, label %bad282, label %ok282
bad282:
  ret i32 255
ok282:
  %c283 = icmp ne i64 %ri1, -3
  br i1 %c283, label %bad283, label %ok283
bad283:
  ret i32 255
ok283:
  %p32 = inttoptr i64 -8 to ptr
  %n32 = addrspacecast ptr %p32 to ptr addrspace(270)
  %slot32 = alloca ptr addrspace(270), align 4
  store ptr addrspace(270) %n32, ptr %slot32, align 4
  %l32 = load ptr addrspace(270), ptr %slot32, align 4
  %s64 = addrspacecast ptr addrspace(270) %l32 to ptr
  %si = ptrtoint ptr %s64 to i64
  %u32 = addrspacecast ptr addrspace(270) %l32 to ptr addrspace(271)
  %u64 = addrspacecast ptr addrspace(271) %u32 to ptr
  %ui = ptrtoint ptr %u64 to i64
  %k64 = addrspacecast ptr %w to ptr addrspace(272)
  store i32 1234, ptr addrspace(272) %k64
  %back = load i32, ptr %w
  %c284 = icmp ne i64 %si, -8
  br i1 %c284, label %bad284, label %ok284
bad284:
  ret i32 255
ok284:
  %c285 = icmp ne i64 %ui, 4294967288
  br i1 %c285, label %bad285, label %ok285
bad285:
  ret i32 255
ok285:
  %c286 = icmp ne i32 %back, 1234
  br i1 %c286, label %bad286, label %ok286
bad286:
  ret i32 255
ok286:
  store volatile double 1.25, ptr %s
  %cz = load volatile double, ptr %s
  %cy = call double @llvm.canonicalize.f64(double %cz)
  %ar = call i1 @llvm.allow.runtime.check(metadata !"any")
  call void @llvm.eh.unwind.init()
  store i128 ptrtoint (ptr @one to i128), ptr %w
  %wide = load i128, ptr %w
  %one = ptrtoint ptr @one to i128
  %same = icmp eq i128 %wide, %one
  %b287 = bitcast double %cy to i64
  %c287 = icmp ne i64 %b287, 4608308318706860032
  br i1 %c287, label %bad287, label %ok287
bad287:
  ret i32 255
ok287:
  %c288 = icmp ne i1 %ar, true
  br i1 %c288, label %bad288, label %ok288
bad288:
  ret i32 255
ok288:
  %c289 = icmp ne i1 %same, true
  br i1 %c289, label %bad289, label %ok289
bad289:
  ret i32 255
ok289:
  store <4 x half> <half 0xH3E00, half 0xHC000, half 0xH0200, half 0xH7BFF>, ptr %w
  %fw = call <4 x float> @f16c_wide(ptr %w)
  %fw0 = extractelement <4 x float> %fw, i32 0
  %b290 = bitcast float %fw0 to i32
  %c290 = icmp ne i32 %b290, 1069547520
  br i1 %c290, label %bad290, label %ok290
bad290:
  ret i32 255
ok290:
  %fw1 = extractelement <4 x float> %fw, i32 1
  %b291 = bitcast float %fw1 to i32
  %c291 = icmp ne i32 %b291, -1073741824
  br i1 %c291, label %bad291, label %ok291
bad291:
  ret i32 255
ok291:
  %fw2 = extractelement <4 x float> %fw, i32 2
  %b292 = bitcast float %fw2 to i32
  %c292 = icmp ne i32 %b292, 939524096
  br i1 %c292, label %bad292, label %ok292
bad292:
  ret i32 255
ok292:
  %fw3 = extractelement <4 x float> %fw, i32 3
  %b293 = bitcast float %fw3 to i32
  %c293 = icmp ne i32 %b293, 1199562752
  br i1 %c293, label %bad293, label %ok293
bad293:
  ret i32 255
ok293:
  %fs = call i32 @f16c_scalar(i16 15616, i16 16640)
  %c294 = icmp ne i32 %fs, 15
  br i1 %c294, label %bad294, label %ok294
bad294:
  ret i32 255
ok294:
  %sa = call double @llvm.experimental.constrained.fadd.f64(double 6.0, double 3.0, metadata !"round.dynamic", metadata !"fpexcept.strict") #0
  %sq = call double @llvm.experimental.constrained.sqrt.f64(double %sa, metadata !"round.dynamic", metadata !"fpexcept.strict") #0
  %st = call i32 @llvm.experimental.constrained.fptosi.i32.f64(double %sq, metadata !"fpexcept.strict") #0
  %sl = call i1 @llvm.experimental.constrained.fcmp.f64(double %sq, double 3.5, metadata !"olt", metadata !"fpexcept.strict") #0
  %c295 = icmp ne i32 %st, 3
  br i1 %c295, label %bad295, label %ok295
bad295:
  ret i32 255
ok295:
  %c296 = icmp ne i1 %sl, true
  br i1 %c296, label %bad296, label %ok296
bad296:
  ret i32 255
ok296:
  ret i32 0
}

attributes #0 = { strictfp }
attributes #1 = { "target-features"="+cx16,+f16c" }
