target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?where@@3PAU<unnamed-type-where>@?A0x74C3D617@@A" = internal global [512 x i8] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?attempt@@YAHH@Z"(i32 3)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?attempt@@YAHH@Z"(i32 7)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?attempt@@YAHH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  store i32 0, ptr %v24, align 4
  %t0 = call ptr @llvm.frameaddress.p0(i32 0)
  %t1 = call i32 (ptr, ptr, ...) @"_setjmp"(ptr @"?where@@3PAU<unnamed-type-where>@?A0x74C3D617@@A", ptr %t0) returns_twice
  store i32 %t1, ptr %v25, align 4
  %t2 = load atomic volatile i32, ptr %v24 acquire, align 4
  %t3 = add nsw i32 %t2, 1
  store atomic volatile i32 %t3, ptr %v24 release, align 4
  %t4 = load i32, ptr %v25, align 4
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load i32, ptr %v22, align 4
  call void @"?fail_with@@YAXH@Z"(i32 %t6)
  br label %L2
L2:
  %t7 = load i32, ptr %v25, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load atomic volatile i32, ptr %v24 acquire, align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define internal void @"?fail_with@@YAXH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  call void @"longjmp"(ptr @"?where@@3PAU<unnamed-type-where>@?A0x74C3D617@@A", i32 %t0)
  ret void
}

declare ptr @llvm.frameaddress.p0(i32)

declare i32 @"_setjmp"(ptr, ptr, ...) returns_twice

declare dso_local void @"longjmp"(ptr, i32)

