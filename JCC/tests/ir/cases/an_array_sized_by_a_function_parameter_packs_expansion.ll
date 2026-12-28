target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?r0@@YAHXZ"() {
L0:
  %v24 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 12, i1 false)
  store i32 1, ptr %v24, align 4
  %t0 = getelementptr inbounds i8, ptr %v24, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v24, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v24, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$sum@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t1 = call i32 @"?r0@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$sum@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  %v20 = alloca [3 x [4 x i8]], align 4
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  store i32 %a1, ptr %v28, align 4
  store i32 %a2, ptr %v29, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v27, align 4
  %t1 = call ptr @"??0V@@QEAA@H@Z"(ptr %v20, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %v20, i64 4
  %t3 = load i32, ptr %v28, align 4
  %t4 = call ptr @"??0V@@QEAA@H@Z"(ptr %t2, i32 %t3)
  %t5 = getelementptr inbounds i8, ptr %v20, i64 8
  %t6 = load i32, ptr %v29, align 4
  %t7 = call ptr @"??0V@@QEAA@H@Z"(ptr %t5, i32 %t6)
  store i32 0, ptr %v21, align 4
  store i32 0, ptr %v22, align 4
  br label %L1
L1:
  %t8 = load i32, ptr %v22, align 4
  %t9 = udiv i64 12, 4
  %t10 = trunc i64 %t9 to i32
  %t11 = icmp slt i32 %t8, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load i32, ptr %v22, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v20, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = load i32, ptr %v21, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v21, align 4
  br label %L3
L3:
  %t19 = load i32, ptr %v22, align 4
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %v22, align 4
  br label %L1
L4:
  %t21 = load i32, ptr %v21, align 4
  ret i32 %t21
}

$"??$sum@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0V@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

