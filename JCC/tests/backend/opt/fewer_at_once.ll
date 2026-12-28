; More vectors at once than there are registers: twenty products are made first and added up afterwards. Each is made right before it is
; added instead. Not in front of what writes the memory they are read from.
; want: = fmul .*\n.* = fadd .*\n.* = fmul .*\n.* = fadd .*\n.* = fmul .*\n.* = fadd .*\n.* = fmul
; bytes 0: 0f110424
target triple = "x86_64-pc-windows-msvc"

@a = internal global [4 x float] [float 1.0, float 2.0, float 3.0, float 4.0], align 16
@b = internal global [80 x float] zeroinitializer, align 16

define <4 x float> @products(<4 x float> %v) noinline {
  %p0 = fmul <4 x float> %v, <float 1.0, float 2.0, float 1.0, float 40.0>
  %p1 = fmul <4 x float> %v, <float 2.0, float 3.0, float 3.0, float 39.0>
  %p2 = fmul <4 x float> %v, <float 3.0, float 4.0, float 5.0, float 38.0>
  %p3 = fmul <4 x float> %v, <float 4.0, float 5.0, float 7.0, float 37.0>
  %p4 = fmul <4 x float> %v, <float 5.0, float 6.0, float 9.0, float 36.0>
  %p5 = fmul <4 x float> %v, <float 6.0, float 7.0, float 11.0, float 35.0>
  %p6 = fmul <4 x float> %v, <float 7.0, float 8.0, float 13.0, float 34.0>
  %p7 = fmul <4 x float> %v, <float 8.0, float 9.0, float 15.0, float 33.0>
  %p8 = fmul <4 x float> %v, <float 9.0, float 10.0, float 17.0, float 32.0>
  %p9 = fmul <4 x float> %v, <float 10.0, float 11.0, float 19.0, float 31.0>
  %p10 = fmul <4 x float> %v, <float 11.0, float 12.0, float 21.0, float 30.0>
  %p11 = fmul <4 x float> %v, <float 12.0, float 13.0, float 23.0, float 29.0>
  %p12 = fmul <4 x float> %v, <float 13.0, float 14.0, float 25.0, float 28.0>
  %p13 = fmul <4 x float> %v, <float 14.0, float 15.0, float 27.0, float 27.0>
  %p14 = fmul <4 x float> %v, <float 15.0, float 16.0, float 29.0, float 26.0>
  %p15 = fmul <4 x float> %v, <float 16.0, float 17.0, float 31.0, float 25.0>
  %p16 = fmul <4 x float> %v, <float 17.0, float 18.0, float 33.0, float 24.0>
  %p17 = fmul <4 x float> %v, <float 18.0, float 19.0, float 35.0, float 23.0>
  %p18 = fmul <4 x float> %v, <float 19.0, float 20.0, float 37.0, float 22.0>
  %p19 = fmul <4 x float> %v, <float 20.0, float 21.0, float 39.0, float 21.0>
  %s0 = fadd <4 x float> %p0, %p1
  %s1 = fadd <4 x float> %s0, %p2
  %s2 = fadd <4 x float> %s1, %p3
  %s3 = fadd <4 x float> %s2, %p4
  %s4 = fadd <4 x float> %s3, %p5
  %s5 = fadd <4 x float> %s4, %p6
  %s6 = fadd <4 x float> %s5, %p7
  %s7 = fadd <4 x float> %s6, %p8
  %s8 = fadd <4 x float> %s7, %p9
  %s9 = fadd <4 x float> %s8, %p10
  %s10 = fadd <4 x float> %s9, %p11
  %s11 = fadd <4 x float> %s10, %p12
  %s12 = fadd <4 x float> %s11, %p13
  %s13 = fadd <4 x float> %s12, %p14
  %s14 = fadd <4 x float> %s13, %p15
  %s15 = fadd <4 x float> %s14, %p16
  %s16 = fadd <4 x float> %s15, %p17
  %s17 = fadd <4 x float> %s16, %p18
  %s18 = fadd <4 x float> %s17, %p19
  ret <4 x float> %s18
}

; Twenty that are loaded, and gone from memory when they are added.
define <4 x float> @loaded(ptr %p) noinline {
  %a0 = getelementptr i8, ptr %p, i64 0
  %v0 = load <4 x float>, ptr %a0, align 16
  %a1 = getelementptr i8, ptr %p, i64 16
  %v1 = load <4 x float>, ptr %a1, align 16
  %a2 = getelementptr i8, ptr %p, i64 32
  %v2 = load <4 x float>, ptr %a2, align 16
  %a3 = getelementptr i8, ptr %p, i64 48
  %v3 = load <4 x float>, ptr %a3, align 16
  %a4 = getelementptr i8, ptr %p, i64 64
  %v4 = load <4 x float>, ptr %a4, align 16
  %a5 = getelementptr i8, ptr %p, i64 80
  %v5 = load <4 x float>, ptr %a5, align 16
  %a6 = getelementptr i8, ptr %p, i64 96
  %v6 = load <4 x float>, ptr %a6, align 16
  %a7 = getelementptr i8, ptr %p, i64 112
  %v7 = load <4 x float>, ptr %a7, align 16
  %a8 = getelementptr i8, ptr %p, i64 128
  %v8 = load <4 x float>, ptr %a8, align 16
  %a9 = getelementptr i8, ptr %p, i64 144
  %v9 = load <4 x float>, ptr %a9, align 16
  %a10 = getelementptr i8, ptr %p, i64 160
  %v10 = load <4 x float>, ptr %a10, align 16
  %a11 = getelementptr i8, ptr %p, i64 176
  %v11 = load <4 x float>, ptr %a11, align 16
  %a12 = getelementptr i8, ptr %p, i64 192
  %v12 = load <4 x float>, ptr %a12, align 16
  %a13 = getelementptr i8, ptr %p, i64 208
  %v13 = load <4 x float>, ptr %a13, align 16
  %a14 = getelementptr i8, ptr %p, i64 224
  %v14 = load <4 x float>, ptr %a14, align 16
  %a15 = getelementptr i8, ptr %p, i64 240
  %v15 = load <4 x float>, ptr %a15, align 16
  %a16 = getelementptr i8, ptr %p, i64 256
  %v16 = load <4 x float>, ptr %a16, align 16
  %a17 = getelementptr i8, ptr %p, i64 272
  %v17 = load <4 x float>, ptr %a17, align 16
  %a18 = getelementptr i8, ptr %p, i64 288
  %v18 = load <4 x float>, ptr %a18, align 16
  %a19 = getelementptr i8, ptr %p, i64 304
  %v19 = load <4 x float>, ptr %a19, align 16
  store <4 x float> zeroinitializer, ptr %a0, align 16
  store <4 x float> zeroinitializer, ptr %a1, align 16
  store <4 x float> zeroinitializer, ptr %a2, align 16
  store <4 x float> zeroinitializer, ptr %a3, align 16
  store <4 x float> zeroinitializer, ptr %a4, align 16
  store <4 x float> zeroinitializer, ptr %a5, align 16
  store <4 x float> zeroinitializer, ptr %a6, align 16
  store <4 x float> zeroinitializer, ptr %a7, align 16
  store <4 x float> zeroinitializer, ptr %a8, align 16
  store <4 x float> zeroinitializer, ptr %a9, align 16
  store <4 x float> zeroinitializer, ptr %a10, align 16
  store <4 x float> zeroinitializer, ptr %a11, align 16
  store <4 x float> zeroinitializer, ptr %a12, align 16
  store <4 x float> zeroinitializer, ptr %a13, align 16
  store <4 x float> zeroinitializer, ptr %a14, align 16
  store <4 x float> zeroinitializer, ptr %a15, align 16
  store <4 x float> zeroinitializer, ptr %a16, align 16
  store <4 x float> zeroinitializer, ptr %a17, align 16
  store <4 x float> zeroinitializer, ptr %a18, align 16
  store <4 x float> zeroinitializer, ptr %a19, align 16
  %s0 = fadd <4 x float> %v0, %v1
  %s1 = fadd <4 x float> %s0, %v2
  %s2 = fadd <4 x float> %s1, %v3
  %s3 = fadd <4 x float> %s2, %v4
  %s4 = fadd <4 x float> %s3, %v5
  %s5 = fadd <4 x float> %s4, %v6
  %s6 = fadd <4 x float> %s5, %v7
  %s7 = fadd <4 x float> %s6, %v8
  %s8 = fadd <4 x float> %s7, %v9
  %s9 = fadd <4 x float> %s8, %v10
  %s10 = fadd <4 x float> %s9, %v11
  %s11 = fadd <4 x float> %s10, %v12
  %s12 = fadd <4 x float> %s11, %v13
  %s13 = fadd <4 x float> %s12, %v14
  %s14 = fadd <4 x float> %s13, %v15
  %s15 = fadd <4 x float> %s14, %v16
  %s16 = fadd <4 x float> %s15, %v17
  %s17 = fadd <4 x float> %s16, %v18
  %s18 = fadd <4 x float> %s17, %v19
  ret <4 x float> %s18
}

; Two blocks like that one after the other: the second also adds up what the first made.
define <4 x float> @two_blocks(<4 x float> %v, i1 %more) noinline {
  br label %one
one:
  %p0 = fmul <4 x float> %v, <float 1.0, float 1.0, float 1.0, float 1.0>
  %p1 = fmul <4 x float> %v, <float 2.0, float 2.0, float 2.0, float 2.0>
  %p2 = fmul <4 x float> %v, <float 3.0, float 3.0, float 3.0, float 3.0>
  %p3 = fmul <4 x float> %v, <float 4.0, float 4.0, float 4.0, float 4.0>
  %p4 = fmul <4 x float> %v, <float 5.0, float 5.0, float 5.0, float 5.0>
  %p5 = fmul <4 x float> %v, <float 6.0, float 6.0, float 6.0, float 6.0>
  %p6 = fmul <4 x float> %v, <float 7.0, float 7.0, float 7.0, float 7.0>
  %p7 = fmul <4 x float> %v, <float 8.0, float 8.0, float 8.0, float 8.0>
  %p8 = fmul <4 x float> %v, <float 9.0, float 9.0, float 9.0, float 9.0>
  %p9 = fmul <4 x float> %v, <float 10.0, float 10.0, float 10.0, float 10.0>
  %p10 = fmul <4 x float> %v, <float 11.0, float 11.0, float 11.0, float 11.0>
  %p11 = fmul <4 x float> %v, <float 12.0, float 12.0, float 12.0, float 12.0>
  %p12 = fmul <4 x float> %v, <float 13.0, float 13.0, float 13.0, float 13.0>
  %p13 = fmul <4 x float> %v, <float 14.0, float 14.0, float 14.0, float 14.0>
  %p14 = fmul <4 x float> %v, <float 15.0, float 15.0, float 15.0, float 15.0>
  %p15 = fmul <4 x float> %v, <float 16.0, float 16.0, float 16.0, float 16.0>
  %p16 = fmul <4 x float> %v, <float 17.0, float 17.0, float 17.0, float 17.0>
  %p17 = fmul <4 x float> %v, <float 18.0, float 18.0, float 18.0, float 18.0>
  %p18 = fmul <4 x float> %v, <float 19.0, float 19.0, float 19.0, float 19.0>
  %p19 = fmul <4 x float> %v, <float 20.0, float 20.0, float 20.0, float 20.0>
  %s0 = fadd <4 x float> %p0, %p1
  %s1 = fadd <4 x float> %s0, %p2
  %s2 = fadd <4 x float> %s1, %p3
  %s3 = fadd <4 x float> %s2, %p4
  %s4 = fadd <4 x float> %s3, %p5
  %s5 = fadd <4 x float> %s4, %p6
  %s6 = fadd <4 x float> %s5, %p7
  %s7 = fadd <4 x float> %s6, %p8
  %s8 = fadd <4 x float> %s7, %p9
  %s9 = fadd <4 x float> %s8, %p10
  %s10 = fadd <4 x float> %s9, %p11
  %s11 = fadd <4 x float> %s10, %p12
  %s12 = fadd <4 x float> %s11, %p13
  %s13 = fadd <4 x float> %s12, %p14
  %s14 = fadd <4 x float> %s13, %p15
  %s15 = fadd <4 x float> %s14, %p16
  %s16 = fadd <4 x float> %s15, %p17
  %s17 = fadd <4 x float> %s16, %p18
  %s18 = fadd <4 x float> %s17, %p19
  br i1 %more, label %two, label %end
two:
  %q0 = fmul <4 x float> %p0, <float 2.0, float 1.0, float 3.0, float 4.0>
  %q1 = fmul <4 x float> %p1, <float 2.0, float 2.0, float 3.0, float 4.0>
  %q2 = fmul <4 x float> %p2, <float 2.0, float 3.0, float 3.0, float 4.0>
  %q3 = fmul <4 x float> %p3, <float 2.0, float 4.0, float 3.0, float 4.0>
  %q4 = fmul <4 x float> %p4, <float 2.0, float 5.0, float 3.0, float 4.0>
  %q5 = fmul <4 x float> %p5, <float 2.0, float 6.0, float 3.0, float 4.0>
  %q6 = fmul <4 x float> %p0, <float 2.0, float 7.0, float 3.0, float 4.0>
  %q7 = fmul <4 x float> %p1, <float 2.0, float 8.0, float 3.0, float 4.0>
  %q8 = fmul <4 x float> %p2, <float 2.0, float 9.0, float 3.0, float 4.0>
  %q9 = fmul <4 x float> %p3, <float 2.0, float 10.0, float 3.0, float 4.0>
  %q10 = fmul <4 x float> %p4, <float 2.0, float 11.0, float 3.0, float 4.0>
  %q11 = fmul <4 x float> %p5, <float 2.0, float 12.0, float 3.0, float 4.0>
  %q12 = fmul <4 x float> %p0, <float 2.0, float 13.0, float 3.0, float 4.0>
  %q13 = fmul <4 x float> %p1, <float 2.0, float 14.0, float 3.0, float 4.0>
  %q14 = fmul <4 x float> %p2, <float 2.0, float 15.0, float 3.0, float 4.0>
  %q15 = fmul <4 x float> %p3, <float 2.0, float 16.0, float 3.0, float 4.0>
  %q16 = fmul <4 x float> %p4, <float 2.0, float 17.0, float 3.0, float 4.0>
  %q17 = fmul <4 x float> %p5, <float 2.0, float 18.0, float 3.0, float 4.0>
  %q18 = fmul <4 x float> %p0, <float 2.0, float 19.0, float 3.0, float 4.0>
  %q19 = fmul <4 x float> %p1, <float 2.0, float 20.0, float 3.0, float 4.0>
  %t0 = fadd <4 x float> %s18, %q0
  %t1 = fadd <4 x float> %t0, %q1
  %t2 = fadd <4 x float> %t1, %q2
  %t3 = fadd <4 x float> %t2, %q3
  %t4 = fadd <4 x float> %t3, %q4
  %t5 = fadd <4 x float> %t4, %q5
  %t6 = fadd <4 x float> %t5, %q6
  %t7 = fadd <4 x float> %t6, %q7
  %t8 = fadd <4 x float> %t7, %q8
  %t9 = fadd <4 x float> %t8, %q9
  %t10 = fadd <4 x float> %t9, %q10
  %t11 = fadd <4 x float> %t10, %q11
  %t12 = fadd <4 x float> %t11, %q12
  %t13 = fadd <4 x float> %t12, %q13
  %t14 = fadd <4 x float> %t13, %q14
  %t15 = fadd <4 x float> %t14, %q15
  %t16 = fadd <4 x float> %t15, %q16
  %t17 = fadd <4 x float> %t16, %q17
  %t18 = fadd <4 x float> %t17, %q18
  %t19 = fadd <4 x float> %t18, %q19
  br label %end
end:
  %r = phi <4 x float> [ %s18, %one ], [ %t19, %two ]
  ret <4 x float> %r
}

define i32 @main() {
entry:
  br label %fill
fill:
  %i = phi i64 [ 0, %entry ], [ %n, %fill ]
  %at = getelementptr float, ptr @b, i64 %i
  %t = trunc i64 %i to i32
  %f = sitofp i32 %t to float
  store float %f, ptr %at, align 4
  %n = add i64 %i, 1
  %more = icmp ult i64 %n, 80
  br i1 %more, label %fill, label %ask
ask:
  %v = load <4 x float>, ptr @a, align 16
  %x = call <4 x float> @products(<4 x float> %v)
  %y = call <4 x float> @loaded(ptr @b)
  %z = call <4 x float> @loaded(ptr @b)
  %xs = fcmp oeq <4 x float> %x, <float 210.0, float 460.0, float 1200.0, float 2440.0>
  %ys = fcmp oeq <4 x float> %y, <float 760.0, float 780.0, float 800.0, float 820.0>
  %zs = fcmp oeq <4 x float> %z, zeroinitializer
  %w = call <4 x float> @two_blocks(<4 x float> %v, i1 true)
  %ws = fcmp oeq <4 x float> %w, <float 342.0, float 1840.0, float 1224.0, float 1896.0>
  %xw = and <4 x i1> %xs, %ws
  %xy = and <4 x i1> %xw, %ys
  %xyz = and <4 x i1> %xy, %zs
  %bits = bitcast <4 x i1> %xyz to i4
  %all = icmp eq i4 %bits, -1
  %e = select i1 %all, i32 0, i32 1
  ret i32 %e
}
