target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 5, ptr %v36, align 4
  %t0 = call i32 @"?x_reset@@YA?AW4X_code@@PEAUX_state@@@Z"(ptr %v36)
  store i32 %t0, ptr %v37, align 4
  %t1 = load i32, ptr %v37, align 4
  %t2 = load i32, ptr %v36, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = sext i32 10 to i64
  %t5 = call i64 @"?x_hash@@YA_KPEBX_K@Z"(ptr %v36, i64 %t4)
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v36, i64 4, i1 false)
  %t8 = load i32, ptr %m0, align 4
  %t9 = call i32 @"?x_named@@YA?AW4X_named_e@@UX_state@@@Z"(i32 %t8)
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  %t12 = call i32 @"?y_get@@YA?AW4Y_code@@H@Z"(i32 1)
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define internal i32 @"?x_reset@@YA?AW4X_code@@PEAUX_state@@@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = load ptr, ptr %v22, align 8
  store i32 0, ptr %t2, align 4
  ret i32 0
}

define internal i64 @"?x_hash@@YA_KPEBX_K@Z"(ptr %a0, i64 %a1) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca i64, align 8
  store ptr %a0, ptr %v24, align 8
  store i64 %a1, ptr %v25, align 8
  %t0 = load i64, ptr %v25, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = icmp ne ptr %t1, null
  %t3 = zext i1 %t2 to i64
  %t4 = add i64 %t0, %t3
  ret i64 %t4
}

define internal i32 @"?x_named@@YA?AW4X_named_e@@UX_state@@@Z"(i32 %a0) {
L0:
  %v27 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

define internal i32 @"?y_get@@YA?AW4Y_code@@H@Z"(i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  ret i32 %t2
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

