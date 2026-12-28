; expect: 0
; Half a vector in memory: loaded alone, beside zeroes and beside half of another, and stored from either half or other lanes.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@in = internal global [6 x i32] [i32 11, i32 12, i32 13, i32 14, i32 15, i32 16], align 16
@out = internal global [6 x i32] zeroinitializer, align 16

; What the frame had above must not be seen.
define internal <4 x i32> @low(ptr %p) noinline {
  %v = load <2 x i32>, ptr %p, align 1
  %w = shufflevector <2 x i32> %v, <2 x i32> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %r = shufflevector <4 x i32> %w, <4 x i32> <i32 poison, i32 poison, i32 0, i32 0>, <4 x i32> <i32 0, i32 1, i32 6, i32 7>
  ret <4 x i32> %r
}

define internal <4 x i32> @low_into(ptr %p, <4 x i32> %o) noinline {
  %v = load <2 x i32>, ptr %p, align 1
  %w = shufflevector <2 x i32> %v, <2 x i32> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %r = shufflevector <4 x i32> %w, <4 x i32> %o, <4 x i32> <i32 0, i32 1, i32 6, i32 7>
  ret <4 x i32> %r
}

define internal <4 x i32> @high_into(ptr %p, <4 x i32> %o) noinline {
  %v = load <2 x i32>, ptr %p, align 1
  %w = shufflevector <2 x i32> %v, <2 x i32> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %r = shufflevector <4 x i32> %o, <4 x i32> %w, <4 x i32> <i32 0, i32 1, i32 4, i32 5>
  ret <4 x i32> %r
}

; The store between the load and its use writes what was loaded.
define internal <4 x i32> @written(ptr %p) noinline {
  %v = load <2 x i32>, ptr %p, align 1
  store i32 99, ptr %p, align 4
  %w = shufflevector <2 x i32> %v, <2 x i32> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %r = shufflevector <4 x i32> %w, <4 x i32> zeroinitializer, <4 x i32> <i32 0, i32 1, i32 6, i32 7>
  store i32 11, ptr %p, align 4
  ret <4 x i32> %r
}

define internal void @stores(ptr %p, <4 x i32> %v) noinline {
  %l = shufflevector <4 x i32> %v, <4 x i32> poison, <2 x i32> <i32 0, i32 1>
  store <2 x i32> %l, ptr %p, align 1
  %h = shufflevector <4 x i32> %v, <4 x i32> poison, <2 x i32> <i32 2, i32 3>
  %q = getelementptr i8, ptr %p, i64 8
  store <2 x i32> %h, ptr %q, align 1
  %o = shufflevector <4 x i32> %v, <4 x i32> poison, <2 x i32> <i32 3, i32 1>
  %s = getelementptr i8, ptr %p, i64 16
  store <2 x i32> %o, ptr %s, align 1
  ret void
}

define internal i32 @differs(<4 x i32> %v, <4 x i32> %from) noinline {
  %d = xor <4 x i32> %v, %from
  %n = call i32 @llvm.vector.reduce.or.v4i32(<4 x i32> %d)
  ret i32 %n
}

define i32 @main() {
  %a = call <4 x i32> @low(ptr @in)
  %a1 = call i32 @differs(<4 x i32> %a, <4 x i32> <i32 11, i32 12, i32 0, i32 0>)
  %a2 = icmp eq i32 %a1, 0
  br i1 %a2, label %b, label %bad
b:
  %bv = call <4 x i32> @low_into(ptr @in, <4 x i32> <i32 1, i32 2, i32 3, i32 4>)
  %b1 = call i32 @differs(<4 x i32> %bv, <4 x i32> <i32 11, i32 12, i32 3, i32 4>)
  %b2 = icmp eq i32 %b1, 0
  br i1 %b2, label %c, label %bad
c:
  %cv = call <4 x i32> @high_into(ptr getelementptr (i8, ptr @in, i64 4), <4 x i32> <i32 1, i32 2, i32 3, i32 4>)
  %c1 = call i32 @differs(<4 x i32> %cv, <4 x i32> <i32 1, i32 2, i32 12, i32 13>)
  %c2 = icmp eq i32 %c1, 0
  br i1 %c2, label %d, label %bad
d:
  %dv = call <4 x i32> @written(ptr @in)
  %d1 = call i32 @differs(<4 x i32> %dv, <4 x i32> <i32 11, i32 12, i32 0, i32 0>)
  %d2 = icmp eq i32 %d1, 0
  br i1 %d2, label %e, label %bad
e:
  call void @stores(ptr @out, <4 x i32> <i32 21, i32 22, i32 23, i32 24>)
  %e0 = load <4 x i32>, ptr @out, align 16
  %e1 = call i32 @differs(<4 x i32> %e0, <4 x i32> <i32 21, i32 22, i32 23, i32 24>)
  %e2 = load i64, ptr getelementptr (i8, ptr @out, i64 16), align 8
  %e3 = xor i64 %e2, 94489280536 ; 22 << 32 | 24
  %e4 = zext i32 %e1 to i64
  %e5 = or i64 %e3, %e4
  %e6 = icmp eq i64 %e5, 0
  br i1 %e6, label %good, label %bad
good:
  ret i32 0
bad:
  ret i32 1
}

declare i32 @llvm.vector.reduce.or.v4i32(<4 x i32>)
