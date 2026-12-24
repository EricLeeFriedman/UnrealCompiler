; What a function was given the address of is not one of its own variables: a write to the variable, or to what the address
; is of, leaves what was read of the other as it is. (Sorting by counting: the key is read once.)
; count 14: = load i32,
target triple = "x86_64-pc-windows-msvc"
@keys = internal global [4 x i32] [i32 3, i32 1, i32 2, i32 1], align 16
declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)
define internal void @let_out(ptr %p) noinline {
  store volatile i32 0, ptr %p
  ret void
}
define internal i32 @sort(ptr %keys, ptr %out) noinline {
  %counts = alloca [4 x i32], align 16
  call void @llvm.memset.p0.i64(ptr %counts, i8 0, i64 16, i1 false)
  call void @let_out(ptr %counts)
  br label %loop
loop:
  %i = phi i64 [ 0, %0 ], [ %next, %loop ]
  %from = getelementptr i32, ptr %keys, i64 %i
  %key = load i32, ptr %from
  %digit = and i32 %key, 3
  %wide = zext i32 %digit to i64
  %count = getelementptr i32, ptr %counts, i64 %wide
  %at = load i32, ptr %count
  %more = add i32 %at, 1
  store i32 %more, ptr %count
  %again = load i32, ptr %from
  %to0 = getelementptr i32, ptr %out, i64 %wide
  %sum = load i32, ptr %to0
  %sum1 = add i32 %sum, %again
  store i32 %sum1, ptr %to0
  %next = add i64 %i, 1
  %go = icmp ult i64 %next, 4
  br i1 %go, label %loop, label %done
done:
  %one = getelementptr i32, ptr %counts, i64 1
  %r = load i32, ptr %one
  ret i32 %r
}
define i32 @main() {
  %out = alloca [4 x i32], align 16
  call void @llvm.memset.p0.i64(ptr %out, i8 0, i64 16, i1 false)
  %ones = call i32 @sort(ptr @keys, ptr %out)
  %p1 = getelementptr i32, ptr %out, i64 1
  %sum = load i32, ptr %p1
  %x = sub i32 %ones, 2
  %y = sub i32 %sum, 2
  %r = or i32 %x, %y
  ret i32 %r
}
