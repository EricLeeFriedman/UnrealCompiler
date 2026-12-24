; expect: 0
; The least and the greatest of what a loop sees, with the processor's own instructions: each is written over the one before,
; which is the first operand, or the second (of which a minimum gives the first's place when neither is less).
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@numbers = internal global [8 x double] [double 3.0, double -1.0, double 7.0, double 5.0, double -4.0, double 2.0, double 1.0, double 9.0], align 16
@out = internal global [8 x double] zeroinitializer, align 16

declare <2 x double> @llvm.x86.sse2.min.pd(<2 x double>, <2 x double>)
declare <2 x double> @llvm.x86.sse2.max.pd(<2 x double>, <2 x double>)

define internal void @bounds(ptr %p, i64 %n) noinline {
entry:
  %none = icmp eq i64 %n, 0
  br i1 %none, label %done, label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %next, %loop ]
  %low = phi <2 x double> [ <double 1.0e30, double 1.0e30>, %entry ], [ %low.next, %loop ]
  %high = phi <2 x double> [ <double -1.0e30, double -1.0e30>, %entry ], [ %high.next, %loop ]
  %other = phi <2 x double> [ <double 1.0e30, double 1.0e30>, %entry ], [ %other.next, %loop ]
  %before = phi <2 x double> [ zeroinitializer, %entry ], [ %low, %loop ]
  %q = getelementptr inbounds <2 x double>, ptr %p, i64 %i
  %v = load <2 x double>, ptr %q, align 1
  %low.next = call <2 x double> @llvm.x86.sse2.min.pd(<2 x double> %low, <2 x double> %v)
  %high.next = call <2 x double> @llvm.x86.sse2.max.pd(<2 x double> %high, <2 x double> %v)
  %other.next = call <2 x double> @llvm.x86.sse2.min.pd(<2 x double> %v, <2 x double> %other)
  %next = add i64 %i, 1
  %more = icmp ult i64 %next, %n
  br i1 %more, label %loop, label %done
done:
  %a = phi <2 x double> [ zeroinitializer, %entry ], [ %low.next, %loop ]
  %b = phi <2 x double> [ zeroinitializer, %entry ], [ %high.next, %loop ]
  %c = phi <2 x double> [ zeroinitializer, %entry ], [ %other.next, %loop ]
  %d = phi <2 x double> [ zeroinitializer, %entry ], [ %before, %loop ]
  store <2 x double> %a, ptr @out, align 16
  store <2 x double> %b, ptr getelementptr (i8, ptr @out, i64 16), align 16
  store <2 x double> %c, ptr getelementptr (i8, ptr @out, i64 32), align 16
  store <2 x double> %d, ptr getelementptr (i8, ptr @out, i64 48), align 16
  ret void
}

define internal i32 @is(i64 %at, double %want) noinline {
  %p = getelementptr inbounds double, ptr @out, i64 %at
  %v = load double, ptr %p, align 8
  %no = fcmp une double %v, %want
  %r = zext i1 %no to i32
  ret i32 %r
}

define i32 @main() {
  call void @bounds(ptr @numbers, i64 4)
  %a = call i32 @is(i64 0, double -4.0)
  %b = call i32 @is(i64 1, double -1.0)
  %c = call i32 @is(i64 2, double 7.0)
  %d = call i32 @is(i64 3, double 9.0)
  %e = call i32 @is(i64 4, double -4.0)
  %f = call i32 @is(i64 5, double -1.0)
  %g = call i32 @is(i64 6, double 3.0)
  %h = call i32 @is(i64 7, double -1.0)
  %1 = add i32 %a, %b
  %2 = add i32 %1, %c
  %3 = add i32 %2, %d
  %4 = add i32 %3, %e
  %5 = add i32 %4, %f
  %6 = add i32 %5, %g
  %7 = add i32 %6, %h
  ret i32 %7
}
