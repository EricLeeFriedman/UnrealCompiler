target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_copies@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v30 = alloca [16 x i8], align 4
  %v31 = alloca [16 x i8], align 4
  %v32 = alloca [8 x i8], align 4
  %v33 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v30, i32 0)
  %t1 = getelementptr inbounds i8, ptr %v30, i64 4
  %t2 = call ptr @"??0C@@QEAA@H@Z"(ptr %t1, i32 0)
  %t3 = getelementptr inbounds i8, ptr %v30, i64 8
  %t4 = call ptr @"??0C@@QEAA@H@Z"(ptr %t3, i32 0)
  %t5 = call ptr @"??0C@@QEAA@H@Z"(ptr %m0, i32 1)
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v30, i64 %t7
  %t9 = load i32, ptr %m0, align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = call ptr @"??0C@@QEAA@H@Z"(ptr %m1, i32 2)
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v30, i64 %t12
  %t14 = load i32, ptr %m1, align 4
  store i32 %t14, ptr %t13, align 4
  %t15 = call ptr @"??0C@@QEAA@H@Z"(ptr %m2, i32 3)
  %t16 = sext i32 2 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v30, i64 %t17
  %t19 = load i32, ptr %m2, align 4
  store i32 %t19, ptr %t18, align 4
  %t20 = getelementptr inbounds i8, ptr %v30, i64 12
  store i32 9, ptr %t20, align 4
  %t21 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v31, ptr %v30)
  %t22 = getelementptr inbounds i8, ptr %v31, i64 4
  %t23 = getelementptr inbounds i8, ptr %v30, i64 4
  %t24 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t22, ptr %t23)
  %t25 = getelementptr inbounds i8, ptr %v31, i64 8
  %t26 = getelementptr inbounds i8, ptr %v30, i64 8
  %t27 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t25, ptr %t26)
  %t28 = getelementptr inbounds i8, ptr %v31, i64 12
  %t29 = getelementptr inbounds i8, ptr %v30, i64 12
  %t30 = load i32, ptr %t29, align 4
  store i32 %t30, ptr %t28, align 4
  store i32 1, ptr %v32, align 4
  %t31 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 42, ptr %t31, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v33, ptr align 4 %v32, i64 8, i1 false)
  %t32 = sext i32 0 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %v31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = sext i32 2 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %v31, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = mul nsw i32 %t39, 10
  %t41 = add nsw i32 %t35, %t40
  %t42 = load i32, ptr @"?g_copies@@3HA", align 4
  %t43 = mul nsw i32 %t42, 100
  %t44 = add nsw i32 %t41, %t43
  %t45 = getelementptr inbounds i8, ptr %v31, i64 12
  %t46 = load i32, ptr %t45, align 4
  %t47 = mul nsw i32 %t46, 1000
  %t48 = add nsw i32 %t44, %t47
  %t49 = getelementptr inbounds i8, ptr %v33, i64 4
  %t50 = load i32, ptr %t49, align 4
  %t51 = mul nsw i32 %t50, 10000
  %t52 = add nsw i32 %t48, %t51
  ret i32 %t52
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?g_copies@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?g_copies@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

