target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHAEAY01$$CBUTwo@@@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load ptr, ptr %v27, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t5, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [16 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  %v35 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = call i32 @"?m@M@@QEBAHAEAY01$$CBUS@@@Z"(ptr %v34, ptr %m0)
  store i32 %t1, ptr %v35, align 4
  %t2 = load i32, ptr %v35, align 4
  %t3 = mul nsw i32 %t2, 7
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 3, ptr %m1, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 4, i1 false)
  store i32 4, ptr %t4, align 4
  %t5 = call i32 @"?s@M@@SAHAEAY01$$CBUS@@@Z"(ptr %m1)
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v35, align 4
  %t7 = load i32, ptr %v35, align 4
  %t8 = mul nsw i32 %t7, 7
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t9 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %m2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 8, i1 false)
  store i32 3, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store i32 4, ptr %t11, align 4
  %t12 = call i32 @"?n@M@@QEAAH$$QEAY01UTwo@@H@Z"(ptr %v34, ptr %m2, i32 3)
  %t13 = add nsw i32 %t8, %t12
  store i32 %t13, ptr %v35, align 4
  %t14 = load i32, ptr %v35, align 4
  %t15 = mul nsw i32 %t14, 7
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 5, ptr %m3, align 4
  %t16 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 6, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %m3, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t17, i8 0, i64 8, i1 false)
  store i32 7, ptr %t17, align 4
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store i32 8, ptr %t18, align 4
  %t19 = call i32 @"?f@@YAHAEAY01$$CBUTwo@@@Z"(ptr %m3)
  %t20 = add nsw i32 %t15, %t19
  store i32 %t20, ptr %v35, align 4
  %t21 = load i32, ptr %v35, align 4
  %t22 = mul nsw i32 %t21, 7
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 1, ptr %m4, align 4
  %t23 = getelementptr inbounds i8, ptr %m4, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t23, i8 0, i64 4, i1 false)
  store i32 9, ptr %t23, align 4
  %t24 = call i32 @"?m@M@@QEBAHAEAY01$$CBUS@@@Z"(ptr %v34, ptr %m4)
  %t25 = add nsw i32 %t22, %t24
  store i32 %t25, ptr %v35, align 4
  %t26 = load i32, ptr %v35, align 4
  %t27 = mul nsw i32 %t26, 7
  %t28 = load i8, ptr %m5, align 1
  %t29 = call i32 @"??$of@UM@@@@YAHUM@@@Z"(i8 %t28)
  %t30 = add nsw i32 %t27, %t29
  store i32 %t30, ptr %v35, align 4
  %t31 = load i32, ptr %v35, align 4
  ret i32 %t31
}

define linkonce_odr dso_local i32 @"?m@M@@QEBAHAEAY01$$CBUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?m@M@@QEBAHAEAY01$$CBUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@M@@SAHAEAY01$$CBUS@@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?s@M@@SAHAEAY01$$CBUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?n@M@@QEAAH$$QEAY01UTwo@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %v24, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load ptr, ptr %v24, align 8
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t6, %t11
  %t13 = load i32, ptr %v25, align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

$"?n@M@@QEAAH$$QEAY01UTwo@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of@UM@@@@YAHUM@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 8, ptr %t0, align 4
  %t1 = call i32 @"?m@M@@QEBAHAEAY01$$CBUS@@@Z"(ptr %v30, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 4, ptr %t4, align 4
  %t5 = call i32 @"?n@M@@QEAAH$$QEAY01UTwo@@H@Z"(ptr %v30, ptr %m1, i32 5)
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"??$of@UM@@@@YAHUM@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

