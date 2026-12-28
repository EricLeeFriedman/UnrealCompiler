target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Sorted@Observers@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [1 x i8] zeroinitializer, align 1

@"?Shared@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?Shared@@3V<lambda_1>@0@A" = comdat any

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v13 = alloca i32, align 4
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  store i32 %a1, ptr %v14, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = load i32, ptr %v14, align 4
  %t2 = icmp slt i32 %t0, %t1
  ret i1 %t2
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"lambda.0"(ptr @"?Sorted@Observers@@3V<lambda_1>@0?A0x74C3D617@1@A", i32 1, i32 2)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t2 = call i32 @"lambda.1"(ptr @"?Shared@@3V<lambda_1>@0@A", i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

