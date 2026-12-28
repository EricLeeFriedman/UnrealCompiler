; A loop whose number of rounds is only known when a function was copied in and its count is a value is written out too: the array on the
; stack it goes over is then values, and so is what is copied between places whose content is known. One that is left early,
; and one whose value is used after it, are right.
; gone: alloca
; gone: phi double
; gone: call void @llvm.memcpy
; count 0: icmp slt i32 %v[0-9]*, 2
target triple = "x86_64-pc-windows-msvc"
@from = global [6 x double] [double 1.0, double -2.0, double 3.0, double -4.0, double 5.0, double 0.5]
@box = global [6 x double] zeroinitializer
@numbers = global [5 x i32] [i32 7, i32 5, i32 3, i32 5, i32 9]
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

define internal void @around(ptr %box, ptr %points, i32 %count) alwaysinline {
entry:
  %any = icmp sgt i32 %count, 0
  br i1 %any, label %loop, label %out
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %more ]
  %w = sext i32 %i to i64
  %p = getelementptr [24 x i8], ptr %points, i64 %w
  %first = icmp eq i32 %i, 0
  br i1 %first, label %set, label %grow
set:
  call void @llvm.memcpy.p0.p0.i64(ptr %box, ptr %p, i64 24, i1 false)
  %high = getelementptr i8, ptr %box, i64 24
  call void @llvm.memcpy.p0.p0.i64(ptr %high, ptr %box, i64 24, i1 false)
  br label %more
grow:
  %x = load double, ptr %p
  %low = load double, ptr %box
  %c = fcmp olt double %x, %low
  %l = select i1 %c, double %x, double %low
  store double %l, ptr %box
  %h = getelementptr i8, ptr %box, i64 24
  %v = load double, ptr %h
  %d = fcmp ogt double %x, %v
  %g = select i1 %d, double %x, double %v
  store double %g, ptr %h
  br label %more
more:
  %next = add nsw i32 %i, 1
  %again = icmp slt i32 %next, %count
  br i1 %again, label %loop, label %out
out:
  ret void
}
define void @convert(ptr %box, ptr %from) noinline {
  %a = alloca [48 x i8]
  %x = load double, ptr %from
  store double %x, ptr %a
  %q1 = getelementptr i8, ptr %from, i64 8
  %y = load double, ptr %q1
  %a1 = getelementptr i8, ptr %a, i64 8
  store double %y, ptr %a1
  %a2 = getelementptr i8, ptr %a, i64 16
  store double 2.0, ptr %a2
  %q3 = getelementptr i8, ptr %from, i64 24
  %z = load double, ptr %q3
  %a3 = getelementptr i8, ptr %a, i64 24
  store double %z, ptr %a3
  %a4 = getelementptr i8, ptr %a, i64 32
  store double 7.0, ptr %a4
  %a5 = getelementptr i8, ptr %a, i64 40
  store double 9.0, ptr %a5
  call void @around(ptr %box, ptr %a, i32 2)
  ret void
}
define internal i32 @where(ptr %p, i32 %count, i32 %what) alwaysinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %more ]
  %s = phi i32 [ 0, %entry ], [ %t, %more ]
  %w = sext i32 %i to i64
  %q = getelementptr i32, ptr %p, i64 %w
  %x = load i32, ptr %q
  %is = icmp eq i32 %x, %what
  br i1 %is, label %found, label %more
more:
  %t = add i32 %s, %x
  %next = add nsw i32 %i, 1
  %again = icmp ne i32 %next, %count
  br i1 %again, label %loop, label %out
found:
  %f = phi i32 [ %s, %loop ]
  %k = mul i32 %f, 100
  ret i32 %k
out:
  %n = phi i32 [ %t, %more ]
  ret i32 %n
}
define i32 @find(i32 %what) noinline {
  %r = call i32 @where(ptr @numbers, i32 5, i32 %what)
  ret i32 %r
}
define internal i32 @powers(i32 %x, i32 %count) alwaysinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 1, %entry ], [ %next, %loop ]
  %s = phi i32 [ 1, %entry ], [ %t, %loop ]
  %before = phi i32 [ 0, %entry ], [ %s, %loop ]
  %m = mul i32 %s, %x
  %t = add i32 %m, %i
  %next = add i32 %i, 1
  %done = icmp eq i32 %i, %count
  br i1 %done, label %out, label %loop
out:
  %r = sub i32 %t, %before
  ret i32 %r
}
define i32 @three(i32 %x) noinline {
  %r = call i32 @powers(i32 %x, i32 3)
  ret i32 %r
}
define i32 @main() {
  call void @convert(ptr @box, ptr @from)
  %lx = load double, ptr @box
  %h = getelementptr i8, ptr @box, i64 24
  %hx = load double, ptr %h
  %hz = getelementptr i8, ptr @box, i64 40
  %z = load double, ptr %hz
  %a = fmul double %lx, 10.0
  %b = fadd double %a, %hx
  %c = fmul double %z, 100.0
  %d = fadd double %b, %c
  %i = fptosi double %d to i32
  %f0 = call i32 @find(i32 3)
  %f1 = call i32 @find(i32 4)
  %p = call i32 @three(i32 2)
  %s0 = add i32 %i, %f0
  %s1 = add i32 %s0, %f1
  %s2 = add i32 %s1, %p
  %e = sub i32 %s2, 1406
  ret i32 %e
}
