; expect: 0
; Three numbers and a zero are two instructions, each with the zeroes that are still missing: insertps xmm, xmm, 0x1c, and
; then 0x20. Eight bytes from memory in both halves are one: movddup, also of a half of a vector that is wanted whole too.
; And lanes of floating-point numbers are moved by instructions for those: movshdup.
; bytes 1: 660f3a21c11c
; bytes 1: 660f3a21c220
; bytes 1: f20f1201
; bytes 1: f30f16c0
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@four = internal global [4 x float] [float 1.0, float 2.0, float 3.0, float 4.0], align 16

define internal <4 x float> @three(<4 x float> %v, float %b, float %c) noinline {
  %first = extractelement <4 x float> %v, i32 0
  %a = fadd float %first, %first
  %x = insertelement <4 x float> zeroinitializer, float %a, i32 0
  %y = insertelement <4 x float> %x, float %b, i32 1
  %z = insertelement <4 x float> %y, float %c, i32 2
  %w = insertelement <4 x float> %z, float 0.0, i32 3
  ret <4 x float> %w
}

; The number above the first is not zero here, so nothing may take it for that.
define internal <4 x float> @not_alone(<4 x float> %v, float %b) noinline {
  %a = extractelement <4 x float> %v, i32 0
  %x = insertelement <4 x float> zeroinitializer, float %a, i32 0
  %y = insertelement <4 x float> %x, float %b, i32 3
  %z = shufflevector <4 x float> %y, <4 x float> %v, <4 x i32> <i32 0, i32 1, i32 7, i32 3>
  ret <4 x float> %z
}

define internal <4 x float> @both_halves(ptr %p) noinline {
  %h = load <2 x float>, ptr %p, align 1
  %v = shufflevector <2 x float> %h, <2 x float> undef, <4 x i32> <i32 0, i32 1, i32 0, i32 1>
  ret <4 x float> %v
}

define internal <4 x float> @odd(float %unused, <4 x float> %v) noinline {
  %o = shufflevector <4 x float> %v, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 3, i32 3>
  ret <4 x float> %o
}

define internal <4 x float> @last(<4 x float> %v) noinline {
  %o = shufflevector <4 x float> %v, <4 x float> undef, <4 x i32> <i32 3, i32 0, i32 2, i32 1>
  %l = extractelement <4 x float> %v, i32 3
  %f = insertelement <4 x float> %o, float %l, i32 1
  ret <4 x float> %f
}

define i32 @main() {
  %v = load <4 x float>, ptr @four, align 16
  %a = call <4 x float> @three(<4 x float> %v, float 2.0, float 3.0)
  %b = call <4 x float> @not_alone(<4 x float> %v, float 9.0)
  %c = call <4 x float> @both_halves(ptr @four)
  %d = call <4 x float> @odd(float 0.0, <4 x float> %v)
  %e = call <4 x float> @last(<4 x float> %v)
  %a.right = fcmp oeq <4 x float> %a, <float 2.0, float 2.0, float 3.0, float 0.0>
  %b.right = fcmp oeq <4 x float> %b, <float 1.0, float 0.0, float 4.0, float 9.0>
  %c.right = fcmp oeq <4 x float> %c, <float 1.0, float 2.0, float 1.0, float 2.0>
  %d.right = fcmp oeq <4 x float> %d, <float 2.0, float 2.0, float 4.0, float 4.0>
  %e.right = fcmp oeq <4 x float> %e, <float 4.0, float 4.0, float 3.0, float 2.0>
  %ab = and <4 x i1> %a.right, %b.right
  %cd = and <4 x i1> %c.right, %d.right
  %abcd = and <4 x i1> %ab, %cd
  %all = and <4 x i1> %abcd, %e.right
  %bits = bitcast <4 x i1> %all to i4
  %right = icmp eq i4 %bits, -1
  %r = select i1 %right, i32 0, i32 1
  ret i32 %r
}
