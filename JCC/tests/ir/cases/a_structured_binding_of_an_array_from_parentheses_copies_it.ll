target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca [2 x [4 x i8]], align 4
  %v19 = alloca [2 x [4 x i8]], align 4
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca [2 x [4 x i8]], align 4
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca [2 x i32], align 4
  %v26 = alloca [2 x i32], align 4
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr %v18)
  %t1 = getelementptr inbounds i8, ptr %v18, i64 4
  %t2 = call ptr @"??0S@@QEAA@XZ"(ptr %t1)
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v18, i64 %t4
  store i32 10, ptr %t5, align 4
  %t6 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %v19, ptr %v18)
  %t7 = getelementptr inbounds i8, ptr %v19, i64 4
  %t8 = getelementptr inbounds i8, ptr %v18, i64 4
  %t9 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  store ptr %v19, ptr %v20, align 8
  %t10 = getelementptr inbounds i8, ptr %v19, i64 4
  store ptr %t10, ptr %v21, align 8
  %t11 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %v22, ptr %v18)
  %t12 = getelementptr inbounds i8, ptr %v22, i64 4
  %t13 = getelementptr inbounds i8, ptr %v18, i64 4
  %t14 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t12, ptr %t13)
  store ptr %v22, ptr %v23, align 8
  %t15 = getelementptr inbounds i8, ptr %v22, i64 4
  store ptr %t15, ptr %v24, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 8, i1 false)
  store i32 5, ptr %v25, align 4
  %t16 = getelementptr inbounds i8, ptr %v25, i64 4
  store i32 6, ptr %t16, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v26, ptr align 4 %v25, i64 8, i1 false)
  store ptr %v26, ptr %v27, align 8
  %t17 = getelementptr inbounds i8, ptr %v26, i64 4
  store ptr %t17, ptr %v28, align 8
  %t18 = load ptr, ptr %v20, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = load ptr, ptr %v21, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 100
  %t23 = add nsw i32 %t19, %t22
  %t24 = load ptr, ptr %v23, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 10000
  %t27 = add nsw i32 %t23, %t26
  %t28 = load ptr, ptr %v24, align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t27, %t29
  %t31 = load ptr, ptr %v27, align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 1000
  %t34 = add nsw i32 %t30, %t33
  %t35 = load ptr, ptr %v28, align 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t34, %t36
  ret i32 %t37
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0S@@QEAA@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

