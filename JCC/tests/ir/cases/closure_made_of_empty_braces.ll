target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"?f2@@YAHV<lambda_2>@?A0x74C3D617@@@Z"(i8 %a0) {
L0:
  %v19 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v19, align 1
  %t0 = call i32 @"lambda.0"(ptr %v19, i32 4)
  ret i32 %t0
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$f@V<lambda_1>@?A0x74C3D617@@@@YAHV<lambda_1>@?A0x74C3D617@@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?f2@@YAHV<lambda_2>@?A0x74C3D617@@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f3@V<lambda_1>@?A0x74C3D617@@@@YAHAEBV<lambda_1>@?A0x74C3D617@@@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca [2 x i8], align 1
  %v42 = alloca [2 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v41, i8 0, i64 2, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v41, i64 1
  call void @llvm.memset.p0.i64(ptr align 1 %v42, i8 0, i64 2, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v42, i64 1
  %t2 = call i32 @"lambda.2"(ptr %v40, i32 4)
  %t3 = call i32 @"lambda.2"(ptr %v41, i32 1)
  %t4 = add nsw i32 %t2, %t3
  %t5 = getelementptr inbounds i8, ptr %v42, i64 1
  %t6 = call i32 @"lambda.0"(ptr %t5, i32 2)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$f@V<lambda_2>@?A0x74C3D617@@@@YAHV<lambda_2>@?A0x74C3D617@@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v45 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0?$Z@V<lambda_1>@?A0x74C3D617@@@@QEAA@V<lambda_1>@?A0x74C3D617@@@Z"(ptr %v45, i8 %t0)
  %t2 = call i32 @"lambda.2"(ptr %v45, i32 4)
  ret i32 %t2
}

define dso_local i8 @"?g@@YA?AV<lambda_1>@?A0x74C3D617@@XZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %t0 = call i8 @"?g@@YA?AV<lambda_1>@?A0x74C3D617@@XZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call i32 @"lambda.2"(ptr %m0, i32 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call i32 @"?f2@@YAHV<lambda_2>@?A0x74C3D617@@@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %m4, i64 1, i1 false)
  %t5 = load i8, ptr %m3, align 1
  %t6 = call i32 @"??$f@V<lambda_1>@?A0x74C3D617@@@@YAHV<lambda_1>@?A0x74C3D617@@@Z"(i8 %t5)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f3@V<lambda_2>@?A0x74C3D617@@@@YAHAEBV<lambda_2>@?A0x74C3D617@@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?k@@YAHV<lambda_2>@?A0x74C3D617@@@Z"(i8 %a0) {
L0:
  %v49 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v49, align 1
  ret i32 1
}

define dso_local i32 @"?k@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  ret i32 2
}

define dso_local i32 @"?k@@YAHAEAY02$$CBD@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  ret i32 3
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?f2@@YAHV<lambda_2>@?A0x74C3D617@@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v57 = alloca i32, align 4
  store i32 0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v57, align 4
  %t4 = load i32, ptr %v57, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v57, align 4
  %t8 = load i32, ptr %v57, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v57, align 4
  %t12 = load i32, ptr %v57, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v57, align 4
  %t16 = load i32, ptr %v57, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v57, align 4
  %t20 = load i32, ptr %v57, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v57, align 4
  %t24 = load i32, ptr %v57, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v57, align 4
  %t28 = load i32, ptr %v57, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v57, align 4
  %t32 = load i32, ptr %v57, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v57, align 4
  %t36 = load i32, ptr %v57, align 4
  %t37 = and i32 %t36, 2147483647
  ret i32 %t37
}

define linkonce_odr dso_local i32 @"??$f@V<lambda_1>@?A0x74C3D617@@@@YAHV<lambda_1>@?A0x74C3D617@@@Z"(i8 %a0) comdat {
L0:
  %v16 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v16, align 1
  %t0 = call i32 @"lambda.2"(ptr %v16, i32 3)
  ret i32 %t0
}

$"??$f@V<lambda_1>@?A0x74C3D617@@@@YAHV<lambda_1>@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f3@V<lambda_1>@?A0x74C3D617@@@@YAHAEBV<lambda_1>@?A0x74C3D617@@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0, i32 3)
  ret i32 %t1
}

$"??$f3@V<lambda_1>@?A0x74C3D617@@@@YAHAEBV<lambda_1>@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@V<lambda_2>@?A0x74C3D617@@@@YAHV<lambda_2>@?A0x74C3D617@@@Z"(i8 %a0) comdat {
L0:
  %v16 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v16, align 1
  %t0 = call i32 @"lambda.0"(ptr %v16, i32 3)
  ret i32 %t0
}

$"??$f@V<lambda_2>@?A0x74C3D617@@@@YAHV<lambda_2>@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Z@V<lambda_1>@?A0x74C3D617@@@@QEAA@V<lambda_1>@?A0x74C3D617@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v34, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v34, i64 1, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Z@V<lambda_1>@?A0x74C3D617@@@@QEAA@V<lambda_1>@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f3@V<lambda_2>@?A0x74C3D617@@@@YAHAEBV<lambda_2>@?A0x74C3D617@@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0, i32 3)
  ret i32 %t1
}

$"??$f3@V<lambda_2>@?A0x74C3D617@@@@YAHAEBV<lambda_2>@?A0x74C3D617@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

