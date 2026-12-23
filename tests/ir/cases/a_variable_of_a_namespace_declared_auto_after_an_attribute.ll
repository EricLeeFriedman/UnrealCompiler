target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?pick@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?count@@3HA" = internal global i32 5, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [1 x i8], align 1
  %v28 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v27, i8 0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 @"?pick@@3V<lambda_1>@0?A0x74C3D617@@B", i64 1, i1 false)
  %t0 = load i32, ptr @"?count@@3HA", align 4
  store i32 %t0, ptr %v28, align 4
  %t1 = call i32 @"?call@?$Wrap@V<lambda_1>@pick@?A0x74C3D617@@@@QEAAHH@Z"(ptr %v27, i32 42)
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i32 @"?call@?$Wrap@V<lambda_1>@pick@?A0x74C3D617@@@@QEAAHH@Z"(ptr %v27, i32 1)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v28, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = icmp eq i32 %t0, 42
  ret i1 %t1
}

define linkonce_odr dso_local i32 @"?call@?$Wrap@V<lambda_1>@pick@?A0x74C3D617@@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v16, align 4
  %t2 = call zeroext i1 @"lambda.0"(ptr %t0, i32 %t1)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 7, %L1 ], [ 3, %L2 ]
  ret i32 %t3
}

$"?call@?$Wrap@V<lambda_1>@pick@?A0x74C3D617@@@@QEAAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

