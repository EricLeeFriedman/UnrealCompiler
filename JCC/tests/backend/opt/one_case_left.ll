; A switch whose other numbers all go where the rest does is a compare, and one number out of two is no branch at all. A number that a
; branch showed not to be negative is divided by a power of two with a shift.
; gone: switch
; gone: sdiv
; gone: srem
; gone: fpext
target triple = "x86_64-pc-windows-msvc"
@in = global [4 x i32] [i32 2, i32 1, i32 -70, i32 70]
@seen = global i32 0
@part = global float -2.5
declare double @llvm.fabs.f64(double)
define i64 @which(i8 %x) noinline {
  %w = zext i8 %x to i32
  switch i32 %w, label %others [ i32 1, label %others i32 2, label %two ]
others:
  br label %join
two:
  br label %join
join:
  %r = phi i64 [ 0, %others ], [ 1, %two ]
  ret i64 %r
}
define i32 @bit(i32 %i) noinline {
  %ok = icmp sge i32 %i, 0
  br i1 %ok, label %in, label %out
in:
  %word = sdiv i32 %i, 32
  %rest = srem i32 %i, 32
  %a = mul i32 %word, 100
  %b = add i32 %a, %rest
  ret i32 %b
out:
  ret i32 -1
}
define float @size(float %x) noinline {
  %d = fpext float %x to double
  %a = call double @llvm.fabs.f64(double %d)
  %f = fptrunc double %a to float
  ret float %f
}
define i32 @main() {
  %v0 = load volatile i32, ptr @in
  %c0 = trunc i32 %v0 to i8
  %r0 = call i64 @which(i8 %c0)
  %p1 = getelementptr i8, ptr @in, i64 4
  %v1 = load volatile i32, ptr %p1
  %c1 = trunc i32 %v1 to i8
  %r1 = call i64 @which(i8 %c1)
  %p2 = getelementptr i8, ptr @in, i64 8
  %v2 = load volatile i32, ptr %p2
  %r2 = call i32 @bit(i32 %v2)
  %p3 = getelementptr i8, ptr @in, i64 12
  %v3 = load volatile i32, ptr %p3
  %r3 = call i32 @bit(i32 %v3)
  %x = load volatile float, ptr @part
  %y = call float @size(float %x)
  %z = fmul float %y, 2.0
  %n = fptosi float %z to i32
  %t0 = trunc i64 %r0 to i32
  %t1 = trunc i64 %r1 to i32
  %u1 = mul i32 %t1, 1000
  %s0 = add i32 %t0, %u1
  %s1 = add i32 %s0, %r2
  %s2 = add i32 %s1, %r3
  %s3 = add i32 %s2, %n
  %e = sub i32 %s3, 211
  ret i32 %e
}
