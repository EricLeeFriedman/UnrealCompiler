; expect: 0
; optimized bytes 1: 488b4c24204c8b442428
; What a loop hands on from round to round, more of it than there are registers, where one way through the loop has calls and loops of
; its own and wants them all. On the other ways each value is in a register, which is written to the frame too, and only read
; there where the calls are. A value that goes around as it is from there is loaded again (the bytes above: rcx and r8).
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@words = global [16 x i64] [i64 3, i64 1, i64 4, i64 1, i64 5, i64 9, i64 2, i64 6, i64 5, i64 3, i64 5, i64 8, i64 9, i64 7, i64 9, i64 3], align 16
@seen = global i64 0, align 8

define i64 @look(i64 %0, i64 %1, i64 %2, i64 %3) noinline {
  %5 = mul i64 %1, 3
  %6 = xor i64 %0, %5
  %7 = mul i64 %2, 5
  %8 = xor i64 %6, %7
  %9 = mul i64 %3, 7
  %10 = xor i64 %8, %9
  %11 = load atomic volatile i64, ptr @seen acquire, align 8
  %12 = add i64 %11, %10
  store atomic volatile i64 %12, ptr @seen release, align 8
  %13 = mul i64 %1, %2
  %14 = add i64 %0, %13
  %15 = xor i64 %14, %3
  ret i64 %15
}

define double @lookf(double %0) noinline {
  %2 = fptoui double %0 to i64
  %3 = load atomic volatile i64, ptr @seen acquire, align 8
  %4 = add i64 %3, %2
  store atomic volatile i64 %4, ptr @seen release, align 8
  %5 = fmul double %0, 5.000000e-01
  ret double %5
}

define i64 @kinds(ptr %0, i64 %1, i64 %2) noinline {
  %4 = mul i64 %2, 7
  br label %5

5:                                                ; preds = %50, %3
  %.089 = phi i64 [ %4, %3 ], [ %.190, %50 ]
  %.085 = phi i64 [ 5, %3 ], [ %.186, %50 ]
  %.081 = phi i64 [ 0, %3 ], [ %.182, %50 ]
  %.077 = phi i64 [ 2, %3 ], [ %.178, %50 ]
  %.073 = phi i64 [ 1, %3 ], [ %.174, %50 ]
  %.0 = phi i64 [ %2, %3 ], [ %.1, %50 ]
  %6 = icmp ult i64 %.081, %1
  br i1 %6, label %7, label %51

7:                                                ; preds = %5
  %8 = and i64 %.081, 15
  %9 = getelementptr inbounds nuw i64, ptr %0, i64 %8
  %10 = load i64, ptr %9, align 8
  %11 = urem i64 %10, 5
  switch i64 %11, label %43 [
    i64 0, label %12
    i64 1, label %16
    i64 2, label %41
  ]

12:                                               ; preds = %7
  %13 = add i64 %.073, %10
  %14 = add i64 %.081, 1
  %15 = xor i64 %.0, %13
  br label %50

16:                                               ; preds = %7
  %17 = add i64 %.081, %10
  %18 = mul i64 %10, 9
  %19 = xor i64 %10, 5
  %20 = add i64 %10, 77
  %21 = mul i64 %10, 13
  %22 = mul i64 %.081, 3
  br label %23

23:                                               ; preds = %23, %16
  %.072 = phi i64 [ %10, %16 ], [ %24, %23 ]
  %.071 = phi i64 [ %17, %16 ], [ %26, %23 ]
  %.070 = phi i64 [ %18, %16 ], [ %28, %23 ]
  %.069 = phi i64 [ %19, %16 ], [ %29, %23 ]
  %.068 = phi i64 [ %20, %16 ], [ %30, %23 ]
  %.067 = phi i64 [ %21, %16 ], [ %32, %23 ]
  %.066 = phi i64 [ %22, %16 ], [ %33, %23 ]
  %24 = call i64 @look(i64 %.072, i64 %.071, i64 %.070, i64 %.069)
  %25 = xor i64 %24, %.068
  %26 = add i64 %.071, %25
  %27 = add i64 %26, %.067
  %28 = xor i64 %.070, %27
  %29 = add i64 %.069, %28
  %30 = xor i64 %.068, %29
  %31 = xor i64 %30, %.066
  %32 = add i64 %.067, %31
  %33 = add i64 %.066, %32
  %34 = urem i64 %24, 7
  %35 = icmp ne i64 %34, 0
  br i1 %35, label %23, label %36

36:                                               ; preds = %23
  %37 = xor i64 %.0, %24
  %38 = mul i64 %37, 1000003
  %39 = add i64 %.077, %26
  %40 = add i64 %.081, 1
  br label %50

41:                                               ; preds = %7
  %42 = add i64 %.081, 1
  br label %50

43:                                               ; preds = %7
  %44 = xor i64 %.0, %10
  %45 = mul i64 %44, 31
  %46 = add i64 %.085, %45
  %47 = xor i64 %.089, %46
  %48 = add i64 %.081, 1
  %49 = add i64 %.077, 1
  br label %50

50:                                               ; preds = %36, %43, %41, %12
  %.190 = phi i64 [ %.089, %12 ], [ %.089, %36 ], [ %.0, %41 ], [ %47, %43 ]
  %.186 = phi i64 [ %.085, %12 ], [ %.085, %36 ], [ %.089, %41 ], [ %46, %43 ]
  %.182 = phi i64 [ %14, %12 ], [ %40, %36 ], [ %42, %41 ], [ %48, %43 ]
  %.178 = phi i64 [ %.077, %12 ], [ %39, %36 ], [ %.073, %41 ], [ %49, %43 ]
  %.174 = phi i64 [ %13, %12 ], [ %.073, %36 ], [ %.077, %41 ], [ %.073, %43 ]
  %.1 = phi i64 [ %15, %12 ], [ %38, %36 ], [ %.0, %41 ], [ %45, %43 ]
  br label %5

51:                                               ; preds = %5
  %52 = mul i64 %.073, 3
  %53 = xor i64 %.0, %52
  %54 = mul i64 %.077, 5
  %55 = xor i64 %53, %54
  %56 = mul i64 %.089, 7
  %57 = xor i64 %55, %56
  %58 = mul i64 %.085, 11
  %59 = xor i64 %57, %58
  ret i64 %59
}

declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture)

declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture)

define double @sums(ptr %0, i64 %1) noinline {
  br label %3

3:                                                ; preds = %50, %2
  %.0102 = phi double [ 2.000000e+00, %2 ], [ %.1103, %50 ]
  %.0100 = phi double [ 3.000000e+00, %2 ], [ %.1101, %50 ]
  %.098 = phi double [ 4.000000e+00, %2 ], [ %.199, %50 ]
  %.096 = phi double [ 5.000000e+00, %2 ], [ %.197, %50 ]
  %.094 = phi double [ 6.000000e+00, %2 ], [ %.195, %50 ]
  %.092 = phi double [ 7.000000e+00, %2 ], [ %.193, %50 ]
  %.090 = phi double [ 8.000000e+00, %2 ], [ %.191, %50 ]
  %.088 = phi double [ 9.000000e+00, %2 ], [ %.189, %50 ]
  %.086 = phi double [ 1.000000e+01, %2 ], [ %.187, %50 ]
  %.084 = phi double [ 1.100000e+01, %2 ], [ %.185, %50 ]
  %.082 = phi double [ 1.200000e+01, %2 ], [ %.183, %50 ]
  %.080 = phi double [ 1.300000e+01, %2 ], [ %.181, %50 ]
  %.079 = phi i64 [ 0, %2 ], [ %51, %50 ]
  %.078 = phi double [ 1.000000e+00, %2 ], [ %.1, %50 ]
  %4 = icmp ult i64 %.079, %1
  br i1 %4, label %5, label %52

5:                                                ; preds = %3
  %6 = and i64 %.079, 15
  %7 = getelementptr inbounds nuw i64, ptr %0, i64 %6
  %8 = load i64, ptr %7, align 8
  %9 = uitofp i64 %8 to double
  %10 = and i64 %.079, 15
  %11 = getelementptr inbounds nuw i64, ptr %0, i64 %10
  %12 = load i64, ptr %11, align 8
  %13 = icmp eq i64 %12, 9
  br i1 %13, label %14, label %36

14:                                               ; preds = %5
  %15 = fadd double %9, 1.000000e+00
  %16 = fmul double %9, 2.000000e+00
  %17 = fsub double %9, 3.000000e+00
  %18 = fmul double %9, 2.500000e-01
  %19 = fadd double %9, 7.000000e+00
  %20 = fmul double %9, 3.000000e+00
  br label %21

21:                                               ; preds = %23, %14
  %.077 = phi double [ %9, %14 ], [ %25, %23 ]
  %.076 = phi double [ %15, %14 ], [ %26, %23 ]
  %.075 = phi double [ %16, %14 ], [ %27, %23 ]
  %.074 = phi double [ %17, %14 ], [ %28, %23 ]
  %.073 = phi double [ %18, %14 ], [ %29, %23 ]
  %.072 = phi double [ %19, %14 ], [ %30, %23 ]
  %.071 = phi double [ %20, %14 ], [ %31, %23 ]
  %.0 = phi i32 [ 0, %14 ], [ %32, %23 ]
  %22 = icmp slt i32 %.0, 3
  br i1 %22, label %23, label %33

23:                                               ; preds = %21
  %24 = call double @lookf(double %.077)
  %25 = fadd double %24, %.076
  %26 = call double @llvm.fmuladd.f64(double %.076, double 5.000000e-01, double %.075)
  %27 = call double @llvm.fmuladd.f64(double %.075, double 5.000000e-01, double %.074)
  %28 = call double @llvm.fmuladd.f64(double %.074, double 5.000000e-01, double %.073)
  %29 = call double @llvm.fmuladd.f64(double %.073, double 2.500000e-01, double %.072)
  %30 = call double @llvm.fmuladd.f64(double %.072, double 5.000000e-01, double %.071)
  %31 = call double @llvm.fmuladd.f64(double %.071, double 5.000000e-01, double %25)
  %32 = add nsw i32 %.0, 1
  br label %21

33:                                               ; preds = %21
  %34 = fadd double %.077, %.071
  %35 = fadd double %.078, %34
  br label %50

36:                                               ; preds = %5
  %37 = call double @llvm.fmuladd.f64(double %.078, double 5.000000e-01, double %9)
  %38 = call double @llvm.fmuladd.f64(double %.0102, double 5.000000e-01, double %37)
  %39 = call double @llvm.fmuladd.f64(double %.0100, double 5.000000e-01, double %38)
  %40 = call double @llvm.fmuladd.f64(double %.098, double 5.000000e-01, double %39)
  %41 = call double @llvm.fmuladd.f64(double %.096, double 5.000000e-01, double %40)
  %42 = call double @llvm.fmuladd.f64(double %.094, double 5.000000e-01, double %41)
  %43 = call double @llvm.fmuladd.f64(double %.092, double 5.000000e-01, double %42)
  %44 = call double @llvm.fmuladd.f64(double %.090, double 5.000000e-01, double %43)
  %45 = call double @llvm.fmuladd.f64(double %.088, double 5.000000e-01, double %44)
  %46 = call double @llvm.fmuladd.f64(double %.086, double 5.000000e-01, double %45)
  %47 = call double @llvm.fmuladd.f64(double %.084, double 5.000000e-01, double %46)
  %48 = call double @llvm.fmuladd.f64(double %.082, double 5.000000e-01, double %47)
  %49 = call double @llvm.fmuladd.f64(double %.080, double 5.000000e-01, double %48)
  br label %50

50:                                               ; preds = %33, %36
  %.1103 = phi double [ %.0102, %33 ], [ %38, %36 ]
  %.1101 = phi double [ %.0100, %33 ], [ %39, %36 ]
  %.199 = phi double [ %.098, %33 ], [ %40, %36 ]
  %.197 = phi double [ %.096, %33 ], [ %41, %36 ]
  %.195 = phi double [ %.094, %33 ], [ %42, %36 ]
  %.193 = phi double [ %.092, %33 ], [ %43, %36 ]
  %.191 = phi double [ %.090, %33 ], [ %44, %36 ]
  %.189 = phi double [ %.088, %33 ], [ %45, %36 ]
  %.187 = phi double [ %.086, %33 ], [ %46, %36 ]
  %.185 = phi double [ %.084, %33 ], [ %47, %36 ]
  %.183 = phi double [ %.082, %33 ], [ %48, %36 ]
  %.181 = phi double [ %.080, %33 ], [ %49, %36 ]
  %.1 = phi double [ %35, %33 ], [ %37, %36 ]
  %51 = add i64 %.079, 1
  br label %3

52:                                               ; preds = %3
  %53 = fadd double %.078, %.0102
  %54 = fadd double %53, %.0100
  %55 = fadd double %54, %.098
  %56 = fadd double %55, %.096
  %57 = fadd double %56, %.094
  %58 = fadd double %57, %.092
  %59 = fadd double %58, %.090
  %60 = fadd double %59, %.088
  %61 = fadd double %60, %.086
  %62 = fadd double %61, %.084
  %63 = fadd double %62, %.082
  %64 = fadd double %63, %.080
  ret double %64
}

declare double @llvm.fmuladd.f64(double, double, double)

; The values of the rounds before go around as they are where the calls are, straight from there to the loop's start.
define i64 @handed_on(i64 %n, i64 %x) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i.1, %plain ], [ %i.2, %called ]
  %h = phi i64 [ %x, %entry ], [ %h.1, %plain ], [ %h, %called ]
  %g = phi i64 [ 7, %entry ], [ %g.1, %plain ], [ %g, %called ]
  %f = phi i64 [ 9, %entry ], [ %f.1, %plain ], [ %f.2, %called ]
  %e = phi i64 [ 5, %entry ], [ %e.1, %plain ], [ %e, %called ]
  %u = phi i64 [ 11, %entry ], [ %u.1, %plain ], [ %u, %called ]
  %v = phi i64 [ 12, %entry ], [ %v.1, %plain ], [ %v, %called ]
  %w = phi i64 [ 13, %entry ], [ %w.1, %plain ], [ %w, %called ]
  %i.1 = add i64 %i, 1
  %three = and i64 %i, 3
  %asks = icmp eq i64 %three, 3
  br i1 %asks, label %calls, label %plain
plain:
  %p.1 = xor i64 %e, %u
  %p.2 = mul i64 %p.1, %v
  %p.3 = xor i64 %p.2, %w
  %p.4 = sub i64 %p.3, %u
  %p.5 = xor i64 %p.4, %e
  %p.6 = sub i64 %p.5, %v
  %h.0 = xor i64 %h, %p.6
  %h.1 = mul i64 %h.0, 31
  %g.1 = add i64 %g, %h.1
  %f.1 = xor i64 %f, %g.1
  %e.1 = add i64 %e, %f.1
  %u.1 = xor i64 %u, %e.1
  %v.1 = add i64 %v, %u.1
  %w.1 = xor i64 %w, %v.1
  %more = icmp ult i64 %i.1, %n
  br i1 %more, label %loop, label %out
calls:
  %a = phi i64 [ %i, %loop ], [ %a.1, %calls ]
  %b = phi i64 [ 3, %loop ], [ %b.1, %calls ]
  %c = phi i64 [ 4, %loop ], [ %c.1, %calls ]
  %d = phi i64 [ 5, %loop ], [ %d.1, %calls ]
  %k = phi i64 [ 6, %loop ], [ %k.1, %calls ]
  %l = phi i64 [ 8, %loop ], [ %l.1, %calls ]
  %a.0 = call i64 @look(i64 %a, i64 %b, i64 %c, i64 %d)
  %a.1 = add i64 %a.0, %l
  %b.1 = xor i64 %b, %a.1
  %c.1 = add i64 %c, %b.1
  %d.1 = xor i64 %d, %c.1
  %k.1 = add i64 %k, %d.1
  %l.1 = xor i64 %l, %k.1
  %low = and i64 %l.1, 7
  %again = icmp ne i64 %low, 0
  br i1 %again, label %calls, label %called
called:
  %f.2 = xor i64 %f, %k.1
  %i.2 = add i64 %i, 1
  %on = icmp ult i64 %i.2, %n
  br i1 %on, label %loop, label %out
out:
  %h.o = phi i64 [ %h.1, %plain ], [ %h, %called ]
  %g.o = phi i64 [ %g.1, %plain ], [ %g, %called ]
  %f.o = phi i64 [ %f.1, %plain ], [ %f.2, %called ]
  %e.o = phi i64 [ %e.1, %plain ], [ %e, %called ]
  %u.o = phi i64 [ %u.1, %plain ], [ %u, %called ]
  %v.o = phi i64 [ %v.1, %plain ], [ %v, %called ]
  %w.o = phi i64 [ %w.1, %plain ], [ %w, %called ]
  %r.0 = xor i64 %h.o, %g.o
  %r.1 = mul i64 %r.0, 3
  %r.2 = xor i64 %r.1, %f.o
  %r.3 = mul i64 %r.2, 5
  %r.4 = xor i64 %r.3, %e.o
  %r.5 = add i64 %r.4, %u.o
  %r.6 = xor i64 %r.5, %v.o
  %r.7 = add i64 %r.6, %w.o
  ret i64 %r.7
}

define i32 @main() {
  %a = call i64 @kinds(ptr @words, i64 40, i64 1)
  %a.bad = icmp ne i64 %a, 1126160923065982522
  %b = call i64 @kinds(ptr @words, i64 3, i64 9)
  %b.bad = icmp ne i64 %b, -9076253838462430852
  %c = call double @sums(ptr @words, i64 30)
  %c.bits = bitcast double %c to i64
  %c.bad = icmp ne i64 %c.bits, 4688079586406338560
  %d = call i64 @handed_on(i64 41, i64 77)
  %d.bad = icmp ne i64 %d, 17752986960478579034
  %x = or i1 %a.bad, %b.bad
  %y = or i1 %c.bad, %d.bad
  %z = or i1 %x, %y
  %r = zext i1 %z to i32
  ret i32 %r
}
