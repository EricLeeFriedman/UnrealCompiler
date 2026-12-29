target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?takes@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v132 = alloca [12 x i32], align 4
  %v133 = alloca [7 x i32], align 4
  %v134 = alloca i32, align 4
  %v135 = alloca i32, align 4
  %v136 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v132, i8 0, i64 48, i1 false)
  store i32 1, ptr %v132, align 4
  %t0 = getelementptr inbounds i8, ptr %v132, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v132, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v132, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v132, i64 16
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v132, i64 20
  store i32 6, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v132, i64 24
  store i32 5, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v132, i64 28
  store i32 0, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v132, i64 32
  store i32 2, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v132, i64 36
  store i32 3, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v132, i64 40
  store i32 4, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v132, i64 44
  store i32 1, ptr %t10, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v133, i8 0, i64 28, i1 false)
  store i32 4, ptr %v133, align 4
  %t11 = getelementptr inbounds i8, ptr %v133, i64 4
  store i32 4, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v133, i64 8
  store i32 15, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v133, i64 12
  store i32 15, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v133, i64 16
  store i32 9, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v133, i64 20
  store i32 0, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %v133, i64 24
  store i32 16, ptr %t16, align 4
  store i32 0, ptr %v134, align 4
  store ptr %v132, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %v132, i64 48
  store ptr %t17, ptr %m1, align 8
  br label %L1
L1:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = load ptr, ptr %m1, align 8
  %t20 = icmp ne ptr %t18, %t19
  br i1 %t20, label %L2, label %L4
L2:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %v135, align 4
  %t23 = load i32, ptr %v134, align 4
  %t24 = mul i32 %t23, 7
  %t25 = load i32, ptr %v135, align 4
  %t26 = add i32 %t24, %t25
  store i32 %t26, ptr %v134, align 4
  br label %L3
L3:
  %t27 = load ptr, ptr %m0, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  store ptr %t28, ptr %m0, align 8
  br label %L1
L4:
  store ptr %v133, ptr %m2, align 8
  %t29 = getelementptr inbounds i8, ptr %v133, i64 28
  store ptr %t29, ptr %m3, align 8
  br label %L5
L5:
  %t30 = load ptr, ptr %m2, align 8
  %t31 = load ptr, ptr %m3, align 8
  %t32 = icmp ne ptr %t30, %t31
  br i1 %t32, label %L6, label %L8
L6:
  %t33 = load ptr, ptr %m2, align 8
  %t34 = load i32, ptr %t33, align 4
  store i32 %t34, ptr %v136, align 4
  %t35 = load i32, ptr %v134, align 4
  %t36 = mul i32 %t35, 31
  %t37 = load i32, ptr %v136, align 4
  %t38 = add i32 %t36, %t37
  store i32 %t38, ptr %v134, align 4
  br label %L7
L7:
  %t39 = load ptr, ptr %m2, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 4
  store ptr %t40, ptr %m2, align 8
  br label %L5
L8:
  %t41 = load i32, ptr %v134, align 4
  %t42 = mul i32 %t41, 9
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 %m4, i64 1, i1 false)
  %t43 = load i8, ptr %m5, align 1
  %t44 = call i32 (...) @"?takes@@YAHZZ"(i8 %t43)
  %t45 = mul nsw i32 %t44, 3
  %t46 = add i32 %t42, %t45
  %t47 = load i8, ptr %m6, align 1
  %t48 = call i32 @"??$takes@UAr@@@@YAHU?$Ar@H$02@@@Z"(i8 %t47)
  %t49 = add i32 %t46, %t48
  %t50 = and i32 %t49, 2147483647
  ret i32 %t50
}

define linkonce_odr dso_local i32 @"??$takes@UAr@@@@YAHU?$Ar@H$02@@@Z"(i8 %a0) comdat {
L0:
  %v127 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v127, align 1
  ret i32 1
}

$"??$takes@UAr@@@@YAHU?$Ar@H$02@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

