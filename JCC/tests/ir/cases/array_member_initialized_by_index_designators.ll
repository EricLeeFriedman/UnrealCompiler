target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 5, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 6, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca [24 x i8], align 4
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr %v20)
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %v20, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %v20, i64 %t6
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t4, %t10
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %v20, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t11, %t16
  %t18 = sext i32 2 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %v20, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t17, %t22
  %t24 = sext i32 2 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %v20, i64 %t25
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t23, %t28
  ret i32 %t29
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

