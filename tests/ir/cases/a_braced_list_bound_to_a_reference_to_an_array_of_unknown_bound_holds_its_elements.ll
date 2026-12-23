target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?destroyed@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?sum3@@YAHAEAY0A@$$CBH@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v22, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  %t11 = load ptr, ptr %v22, align 8
  %t12 = sext i32 2 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t10, %t15
  ret i32 %t16
}

define dso_local i32 @"?sum4@@YAH$$QEAY0A@_J@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i64, ptr %t3, align 8
  %t5 = load ptr, ptr %v24, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i64, ptr %t8, align 8
  %t10 = add nsw i64 %t4, %t9
  %t11 = load ptr, ptr %v24, align 8
  %t12 = sext i32 2 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i64, ptr %t14, align 8
  %t16 = add nsw i64 %t10, %t15
  %t17 = load ptr, ptr %v24, align 8
  %t18 = sext i32 3 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load i64, ptr %t20, align 8
  %t22 = add nsw i64 %t16, %t21
  %t23 = trunc i64 %t22 to i32
  ret i32 %t23
}

define dso_local i32 @"?of_objects@@YAHAEAY0A@$$CBUD@@@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load ptr, ptr %v26, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t5, %t11
  %t13 = load ptr, ptr %v26, align 8
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define dso_local i32 @"?of_pairs@@YAHAEAY0A@$$CBUS@@@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v28, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t4, %t11
  %t13 = load ptr, ptr %v28, align 8
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 8
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t12, %t18
  %t20 = load ptr, ptr %v28, align 8
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 1000
  %t27 = add nsw i32 %t19, %t26
  ret i32 %t27
}

define dso_local i32 @"?of_rows@@YAHAEAY1A@1$$CBH@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v30, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t7, %t16
  %t18 = load ptr, ptr %v30, align 8
  %t19 = sext i32 2 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = sext i32 0 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t17, %t26
  ret i32 %t27
}

define dso_local i32 @"?with_default@@YAHAEAY0A@$$CBH@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v38, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [32 x i8], align 8
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [24 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [12 x i8], align 4
  %m6 = alloca [12 x i8], align 4
  %m7 = alloca [12 x i8], align 4
  %v41 = alloca i32, align 4
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  store i32 111, ptr %v41, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?sum3@@YAHAEAY0A@$$CBH@Z"(ptr %m0)
  store i32 %t2, ptr %v43, align 4
  store i32 222, ptr %v44, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 32, i1 false)
  %t3 = sext i32 5 to i64
  store i64 %t3, ptr %m1, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  %t5 = sext i32 6 to i64
  store i64 %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 16
  %t7 = sext i32 7 to i64
  store i64 %t7, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %m1, i64 24
  %t9 = sext i32 8 to i64
  store i64 %t9, ptr %t8, align 8
  %t10 = call i32 @"?sum4@@YAH$$QEAY0A@_J@Z"(ptr %m1)
  %t11 = load i32, ptr %v43, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t13 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %m2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t14, i8 0, i64 8, i1 false)
  store i32 3, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  store i32 4, ptr %t15, align 4
  %t16 = call i32 @"?of_pairs@@YAHAEAY0A@$$CBUS@@@Z"(ptr %m2)
  %t17 = load i32, ptr %v43, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 1, ptr %m3, align 4
  %t19 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr %m3, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t20, i8 0, i64 8, i1 false)
  store i32 3, ptr %t20, align 4
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  store i32 4, ptr %t21, align 4
  %t22 = getelementptr inbounds i8, ptr %m3, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t22, i8 0, i64 8, i1 false)
  store i32 5, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  store i32 6, ptr %t23, align 4
  %t24 = call i32 @"?of_rows@@YAHAEAY1A@1$$CBH@Z"(ptr %m3)
  %t25 = load i32, ptr %v43, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 9, ptr %m4, align 4
  %t27 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 8, ptr %t27, align 4
  %t28 = call i32 @"?m@C@@QEBAHAEAY0A@$$CBH@Z"(ptr %v42, ptr %m4)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 12, i1 false)
  store i32 3, ptr %m5, align 4
  %t29 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t29, align 4
  %t30 = getelementptr inbounds i8, ptr %m5, i64 8
  store i32 1, ptr %t30, align 4
  %t31 = call i32 @"??RC@@QEBAH$$QEAY0A@H@Z"(ptr %v42, ptr %m5)
  %t32 = add nsw i32 %t28, %t31
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 12, i1 false)
  store i32 4, ptr %m6, align 4
  %t33 = getelementptr inbounds i8, ptr %m6, i64 4
  store i32 5, ptr %t33, align 4
  %t34 = getelementptr inbounds i8, ptr %m6, i64 8
  store i32 6, ptr %t34, align 4
  %t35 = call i32 @"?with_default@@YAHAEAY0A@$$CBH@Z"(ptr %m6)
  %t36 = add nsw i32 %t32, %t35
  %t37 = load i32, ptr %v43, align 4
  %t38 = add nsw i32 %t37, %t36
  store i32 %t38, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 12, i1 false)
  %t39 = call ptr @"??0D@@QEAA@H@Z"(ptr %m7, i32 1)
  %t40 = getelementptr inbounds i8, ptr %m7, i64 4
  %t41 = call ptr @"??0D@@QEAA@H@Z"(ptr %t40, i32 2)
  %t42 = getelementptr inbounds i8, ptr %m7, i64 8
  %t43 = call ptr @"??0D@@QEAA@H@Z"(ptr %t42, i32 3)
  %t44 = call i32 @"?of_objects@@YAHAEAY0A@$$CBUD@@@Z"(ptr %m7)
  %t45 = load i32, ptr %v43, align 4
  %t46 = add nsw i32 %t45, %t44
  store i32 %t46, ptr %v43, align 4
  %t47 = getelementptr inbounds i8, ptr %m7, i64 8
  call void @"??1D@@QEAA@XZ"(ptr %t47)
  %t48 = getelementptr inbounds i8, ptr %m7, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t48)
  call void @"??1D@@QEAA@XZ"(ptr %m7)
  %t49 = load i32, ptr @"?destroyed@@3HA", align 4
  %t50 = mul nsw i32 %t49, 100000
  %t51 = load i32, ptr %v43, align 4
  %t52 = add nsw i32 %t51, %t50
  store i32 %t52, ptr %v43, align 4
  %t53 = load i32, ptr %v43, align 4
  %t54 = load i32, ptr %v41, align 4
  %t55 = mul nsw i32 %t54, 7
  %t56 = add nsw i32 %t53, %t55
  %t57 = load i32, ptr %v44, align 4
  %t58 = mul nsw i32 %t57, 13
  %t59 = add nsw i32 %t56, %t58
  ret i32 %t59
}

define linkonce_odr dso_local i32 @"?m@C@@QEBAHAEAY0A@$$CBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v34, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
}

$"?m@C@@QEBAHAEAY0A@$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RC@@QEBAH$$QEAY0A@H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??RC@@QEBAH$$QEAY0A@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?destroyed@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?destroyed@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

