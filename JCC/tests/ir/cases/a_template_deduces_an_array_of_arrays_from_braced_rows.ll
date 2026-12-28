target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 4
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [32 x i8], align 8
  %m3 = alloca [16 x i8], align 4
  %m4 = alloca [16 x i8], align 4
  %v33 = alloca i32, align 4
  store i32 4, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 6, ptr %t4, align 4
  %t5 = call i32 @"??$h@$01$02@@YAHAEAY112$$CBH@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store double 0x3FF8000000000000, ptr %m1, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  store double 0x4004000000000000, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %m1, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t7, i8 0, i64 16, i1 false)
  store double 0x400C000000000000, ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store double 0x3FF0000000000000, ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %m1, i64 32
  call void @llvm.memset.p0.i64(ptr align 8 %t9, i8 0, i64 16, i1 false)
  store double 0x3FF0000000000000, ptr %t9, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store double 0x3FF0000000000000, ptr %t10, align 8
  %t11 = call i32 @"??$j@N$02@@YAHAEAY121$$CBN@Z"(ptr %m1)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t5, %t12
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 16, i1 false)
  store i64 1, ptr %m2, align 8
  %t14 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr %m2, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t15, i8 0, i64 16, i1 false)
  store i64 3, ptr %t15, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  store i64 4, ptr %t16, align 8
  %t17 = call i32 @"??$moved@_J$01$01@@YAH$$QEAY111_J@Z"(ptr %m2)
  %t18 = mul nsw i32 %t17, 10000
  %t19 = add nsw i32 %t13, %t18
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  %t20 = load i32, ptr %v33, align 4
  store i32 %t20, ptr %m3, align 4
  %t21 = getelementptr inbounds i8, ptr %m3, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t21, i8 0, i64 8, i1 false)
  %t22 = load i32, ptr %v33, align 4
  store i32 %t22, ptr %t21, align 4
  %t23 = call i32 @"??$j@H$01@@YAHAEAY111$$CBH@Z"(ptr %m3)
  %t24 = mul nsw i32 %t23, 7
  %t25 = add nsw i32 %t19, %t24
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 1, ptr %m4, align 4
  %t26 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t26, align 4
  %t27 = getelementptr inbounds i8, ptr %m4, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t27, i8 0, i64 8, i1 false)
  store i32 3, ptr %t27, align 4
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  %t29 = load i32, ptr %v33, align 4
  store i32 %t29, ptr %t28, align 4
  %t30 = call i32 @"??$fixed@H$01@@YAHAEAY111$$CBH@Z"(ptr %m4)
  %t31 = mul nsw i32 %t30, 13
  %t32 = add nsw i32 %t25, %t31
  ret i32 %t32
}

define linkonce_odr dso_local i32 @"??$h@$01$02@@YAHAEAY112$$CBH@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 %t0, 3
  %t2 = load ptr, ptr %v13, align 8
  %t3 = sub nsw i32 2, 1
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 12
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = sub nsw i32 3, 1
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t1, %t11
  ret i32 %t12
}

$"??$h@$01$02@@YAHAEAY112$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$j@N$02@@YAHAEAY121$$CBN@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = trunc i64 8 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v18, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 16
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load double, ptr %t9, align 8
  %t11 = fptosi double %t10 to i32
  %t12 = add nsw i32 %t2, %t11
  ret i32 %t12
}

$"??$j@N$02@@YAHAEAY121$$CBN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$moved@_J$01$01@@YAH$$QEAY111_J@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 %t1, 2
  %t3 = add i64 %t2, 8
  %t4 = load ptr, ptr %v24, align 8
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 16
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i64, ptr %t10, align 8
  %t12 = add i64 %t3, %t11
  %t13 = trunc i64 %t12 to i32
  ret i32 %t13
}

$"??$moved@_J$01$01@@YAH$$QEAY111_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$j@H$01@@YAHAEAY111$$CBH@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = trunc i64 4 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v18, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t2, %t10
  ret i32 %t11
}

$"??$j@H$01@@YAHAEAY111$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fixed@H$01@@YAHAEAY111$$CBH@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = load ptr, ptr %v29, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = sub nsw i32 2, 1
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t0, %t9
  ret i32 %t10
}

$"??$fixed@H$01@@YAHAEAY111$$CBH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

