; An address with one index more than an instruction takes is worked out once for all that load through it: one `lea` in the loop.
; bytes 1: 4c8d1401
target triple = "x86_64-pc-windows-msvc"
@table = global [16 x float] [float 0.0, float 1.0, float 2.0, float 3.0, float 4.0, float 5.0, float 6.0, float 7.0, float 8.0, float 9.0, float 10.0, float 11.0, float 12.0, float 13.0, float 14.0, float 15.0]
@made = global [4 x float] zeroinitializer
define void @four(ptr %a, i32 %by, i64 %k, i32 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %far = mul i32 %i, %by
  %far64 = sext i32 %far to i64
  %p = getelementptr i8, ptr %a, i64 %far64
  %q = getelementptr i8, ptr %p, i64 %k
  %x = load float, ptr %q
  %q1 = getelementptr i8, ptr %q, i64 4
  %y = load float, ptr %q1
  %q2 = getelementptr i8, ptr %q, i64 8
  %z = load float, ptr %q2
  %q3 = getelementptr i8, ptr %q, i64 12
  %w = load float, ptr %q3
  store float %x, ptr @made
  store float %y, ptr getelementptr (i8, ptr @made, i64 4)
  store float %z, ptr getelementptr (i8, ptr @made, i64 8)
  store float %w, ptr getelementptr (i8, ptr @made, i64 12)
  %next = add i32 %i, 1
  %c = icmp slt i32 %next, %n
  br i1 %c, label %loop, label %out
out:
  ret void
}
define i32 @main() {
  call void @four(ptr @table, i32 8, i64 12, i32 3)
  %x = load float, ptr @made
  %w = load float, ptr getelementptr (i8, ptr @made, i64 12)
  %s = fmul float %x, %w
  %c = fcmp oeq float %s, 70.0
  %e = select i1 %c, i32 0, i32 1
  ret i32 %e
}
