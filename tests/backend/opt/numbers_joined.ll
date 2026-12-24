; Numbers next to each other in memory are stored as one: eight bytes by way of a register, sixteen from memory.
; count 1: store i64 38654705667
; count 1: freeze <2 x i64> <i64 0, i64 549755813888>
; count 1: freeze <2 x i64> <i64 18446744065119617031, i64 42>
target triple = "x86_64-pc-windows-msvc"
define void @fill(ptr %p) noinline {
  store i32 3, ptr %p
  %p4 = getelementptr i8, ptr %p, i64 4
  store i32 9, ptr %p4
  %p8 = getelementptr i8, ptr %p, i64 16
  store i64 0, ptr %p8
  %p16 = getelementptr i8, ptr %p, i64 24
  store i32 0, ptr %p16
  %p20 = getelementptr i8, ptr %p, i64 28
  store i32 128, ptr %p20
  %p36 = getelementptr i8, ptr %p, i64 36
  store i32 -2, ptr %p36
  %p32 = getelementptr i8, ptr %p, i64 32
  store i32 7, ptr %p32
  %p40 = getelementptr i8, ptr %p, i64 40
  store i64 42, ptr %p40
  ret void
}
define i32 @main() {
  %a = alloca [12 x i32], align 16
  call void @fill(ptr %a)
  br label %loop
loop:
  %i = phi i64 [ 0, %0 ], [ %i1, %next ]
  %s = phi i32 [ 0, %0 ], [ %s1, %next ]
  %skip = icmp eq i64 %i, 2
  %skip3 = icmp eq i64 %i, 3
  %either = or i1 %skip, %skip3
  br i1 %either, label %next, label %read
read:
  %at = getelementptr i32, ptr %a, i64 %i
  %v = load volatile i32, ptr %at
  br label %next
next:
  %w = phi i32 [ 0, %loop ], [ %v, %read ]
  %s3 = mul i32 %s, 3
  %s1 = add i32 %s3, %w
  %i1 = add i64 %i, 1
  %done = icmp eq i64 %i1, 12
  br i1 %done, label %end, label %loop
end:
  %r = sub i32 %s1, 1073547
  ret i32 %r
}
