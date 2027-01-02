target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sub3@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  store i32 %a1, ptr %v24, align 4
  store i32 %a2, ptr %v25, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v24, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v25, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %v31 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 8, i1 false)
  store ptr @"?sub3@@YAHHHH@Z", ptr %v31, align 8
  %t0 = call i32 @"??$?RHHH@?$cu@P6AHHHH@Z$02@@QEBA?A_PHHH@Z"(ptr %v31, i32 1, i32 2, i32 3)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v84 = alloca i32, align 4
  store i32 0, ptr %v84, align 4
  %t0 = load i32, ptr %v84, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v84, align 4
  %t4 = load i32, ptr %v84, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v84, align 4
  %t8 = load i32, ptr %v84, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v84, align 4
  %t12 = load i32, ptr %v84, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v84, align 4
  %t16 = load i32, ptr %v84, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v84, align 4
  %t20 = load i32, ptr %v84, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v84, align 4
  %t24 = load i32, ptr %v84, align 4
  %t25 = and i32 %t24, 2147483647
  ret i32 %t25
}

define linkonce_odr dso_local i32 @"??$?RHHH@?$cu@P6AHHHH@Z$02@@QEBA?A_PHHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %v88 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  store i32 %a2, ptr %v88, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v88, align 4
  %t3 = load i32, ptr %v87, align 4
  %t4 = load i32, ptr %v86, align 4
  %t5 = call i32 %t1(i32 %t4, i32 %t3, i32 %t2)
  ret i32 %t5
}

$"??$?RHHH@?$cu@P6AHHHH@Z$02@@QEBA?A_PHHH@Z" = comdat any

define linkonce_odr dso_local void @"??$?RHH@?$cu@P6AHHHH@Z$02@@QEBA?A_PHH@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %v21 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load i32, ptr %v86, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 12
  %t4 = load i32, ptr %v87, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v21, ptr align 8 %m0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v21, i64 16, i1 false)
  ret void
}

$"??$?RHH@?$cu@P6AHHHH@Z$02@@QEBA?A_PHH@Z" = comdat any

define linkonce_odr dso_local void @"??$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  %v21 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load i32, ptr %v86, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v21, ptr align 8 %m0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v21, i64 16, i1 false)
  ret void
}

$"??$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z" = comdat any

define linkonce_odr dso_local void @"??$?RH@?$cv@P6AHHHH@Z$02@@QEBA?A_PH@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  %v57 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load i32, ptr %v86, align 4
  store i32 %t3, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v57, ptr align 8 %m0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v57, i64 16, i1 false)
  ret void
}

$"??$?RH@?$cv@P6AHHHH@Z$02@@QEBA?A_PH@Z" = comdat any

define linkonce_odr dso_local void @"??$?RH@?$cw@P6AHHHH@Z$02@@QEBA?A_PH@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  %v75 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load i32, ptr %v86, align 4
  store i32 %t3, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v75, ptr align 8 %m0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v75, i64 16, i1 false)
  ret void
}

$"??$?RH@?$cw@P6AHHHH@Z$02@@QEBA?A_PH@Z" = comdat any

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v36 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 8, i1 false)
  store ptr @"?sub3@@YAHHHH@Z", ptr %v36, align 8
  call void @"??$?RHH@?$cu@P6AHHHH@Z$02@@QEBA?A_PHH@Z"(ptr %v36, ptr sret([16 x i8]) align 8 %m0, i32 1, i32 2)
  %t0 = call i32 @"??$?RH@?$cu@V<lambda_1>@?4???$?RHH@?$cu@P6AHHHH@Z$02@@QEBA?A_PHH@Z@$00@@QEBA?A_PH@Z"(ptr %m0, i32 3)
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v41 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v41, i8 0, i64 8, i1 false)
  store ptr @"?sub3@@YAHHHH@Z", ptr %v41, align 8
  call void @"??$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z"(ptr %v41, ptr sret([16 x i8]) align 8 %m0, i32 1)
  %t0 = call i32 @"??$?RHH@?$cu@V<lambda_1>@?4???$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PHH@Z"(ptr %m0, i32 2, i32 3)
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v342 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v86, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c1, ptr %v87, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v342, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v342, align 4
  %t3 = load ptr, ptr %v87, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v86, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = call i32 %t1(i32 %t6, i32 %t4, i32 %t2)
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$?RH@?$cu@V<lambda_1>@?4???$?RHH@?$cu@P6AHHHH@Z$02@@QEBA?A_PHH@Z@$00@@QEBA?A_PH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v86, align 4
  %t2 = call i32 @"lambda.4"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$?RH@?$cu@V<lambda_1>@?4???$?RHH@?$cu@P6AHHHH@Z$02@@QEBA?A_PHH@Z@$00@@QEBA?A_PH@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v342 = alloca i32, align 4
  %v343 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v86, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v342, align 4
  store i32 %a1, ptr %v343, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v343, align 4
  %t3 = load i32, ptr %v342, align 4
  %t4 = load ptr, ptr %v86, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 %t1(i32 %t5, i32 %t3, i32 %t2)
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$?RHH@?$cu@V<lambda_1>@?4???$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v87, align 4
  %t2 = load i32, ptr %v86, align 4
  %t3 = call i32 @"lambda.5"(ptr %t0, i32 %t2, i32 %t1)
  ret i32 %t3
}

$"??$?RHH@?$cu@V<lambda_1>@?4???$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PHH@Z" = comdat any

define linkonce_odr dso_local void @"??$?RH@?$cu@V<lambda_1>@?4???$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z"(ptr %this, ptr sret([24 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  %v21 = alloca [24 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 16, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  %t2 = load i32, ptr %v86, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v21, ptr align 8 %m0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v21, i64 24, i1 false)
  ret void
}

$"??$?RH@?$cu@V<lambda_1>@?4???$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z" = comdat any

define linkonce_odr dso_local void @"??$?RH@?$cv@V<lambda_1>@?4???$?RH@?$cv@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z"(ptr %this, ptr sret([24 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  %v57 = alloca [24 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 16, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  %t2 = load i32, ptr %v86, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v57, ptr align 8 %m0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v57, i64 24, i1 false)
  ret void
}

$"??$?RH@?$cv@V<lambda_1>@?4???$?RH@?$cv@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z" = comdat any

define linkonce_odr dso_local void @"??$?RH@?$cw@V<lambda_1>@?4???$?RH@?$cw@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z"(ptr %this, ptr sret([24 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  %v75 = alloca [24 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 16, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  %t2 = load i32, ptr %v86, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v75, ptr align 8 %m0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v75, i64 24, i1 false)
  ret void
}

$"??$?RH@?$cw@V<lambda_1>@?4???$?RH@?$cw@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z" = comdat any

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v46 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v46, i8 0, i64 8, i1 false)
  store ptr @"?sub3@@YAHHHH@Z", ptr %v46, align 8
  call void @"??$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z"(ptr %v46, ptr sret([16 x i8]) align 8 %m0, i32 1)
  call void @"??$?RH@?$cu@V<lambda_1>@?4???$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z"(ptr %m0, ptr sret([24 x i8]) align 8 %m1, i32 2)
  %t0 = call i32 @"??$?RH@?$cu@V<lambda_1>@?4???$?RH@?$cu@V<lambda_1>@?4???$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z@$00@@QEBA?A_PH@Z"(ptr %m1, i32 3)
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v64 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v64, i8 0, i64 8, i1 false)
  store ptr @"?sub3@@YAHHHH@Z", ptr %v64, align 8
  call void @"??$?RH@?$cv@P6AHHHH@Z$02@@QEBA?A_PH@Z"(ptr %v64, ptr sret([16 x i8]) align 8 %m0, i32 1)
  call void @"??$?RH@?$cv@V<lambda_1>@?4???$?RH@?$cv@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z"(ptr %m0, ptr sret([24 x i8]) align 8 %m1, i32 2)
  %t0 = call i32 @"??$?RH@?$cv@V<lambda_1>@?4???$?RH@?$cv@V<lambda_1>@?4???$?RH@?$cv@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z@$00@@QEBA?A_PH@Z"(ptr %m1, i32 3)
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v82 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v82, i8 0, i64 8, i1 false)
  store ptr @"?sub3@@YAHHHH@Z", ptr %v82, align 8
  call void @"??$?RH@?$cw@P6AHHHH@Z$02@@QEBA?A_PH@Z"(ptr %v82, ptr sret([16 x i8]) align 8 %m0, i32 1)
  call void @"??$?RH@?$cw@V<lambda_1>@?4???$?RH@?$cw@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z"(ptr %m0, ptr sret([24 x i8]) align 8 %m1, i32 2)
  %t0 = call i32 @"??$?RH@?$cw@V<lambda_1>@?4???$?RH@?$cw@V<lambda_1>@?4???$?RH@?$cw@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z@$00@@QEBA?A_PH@Z"(ptr %m1, i32 3)
  ret i32 %t0
}

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v342 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c0, ptr %v86, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v342, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v342, align 4
  %t2 = load ptr, ptr %v86, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"lambda.5"(ptr %t0, i32 %t3, i32 %t1)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$?RH@?$cu@V<lambda_1>@?4???$?RH@?$cu@V<lambda_1>@?4???$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z@$00@@QEBA?A_PH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v86, align 4
  %t2 = call i32 @"lambda.9"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$?RH@?$cu@V<lambda_1>@?4???$?RH@?$cu@V<lambda_1>@?4???$?RH@?$cu@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z@$00@@QEBA?A_PH@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v58 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v342 = alloca i32, align 4
  %v343 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v58, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v86, align 8
  store i32 %a0, ptr %v342, align 4
  store i32 %a1, ptr %v343, align 4
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v343, align 4
  %t3 = load i32, ptr %v342, align 4
  %t4 = load ptr, ptr %v86, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 %t1(i32 %t5, i32 %t3, i32 %t2)
  ret i32 %t6
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v58 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v342 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v58, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v86, align 8
  store i32 %a0, ptr %v342, align 4
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i32, ptr %v342, align 4
  %t2 = load ptr, ptr %v86, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"lambda.11"(ptr %t0, i32 %t3, i32 %t1)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$?RH@?$cv@V<lambda_1>@?4???$?RH@?$cv@V<lambda_1>@?4???$?RH@?$cv@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z@$00@@QEBA?A_PH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v86, align 4
  %t2 = call i32 @"lambda.10"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$?RH@?$cv@V<lambda_1>@?4???$?RH@?$cv@V<lambda_1>@?4???$?RH@?$cv@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z@$00@@QEBA?A_PH@Z" = comdat any

define internal i32 @"lambda.13"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v76 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v342 = alloca i32, align 4
  %v343 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v86, align 8
  store i32 %a0, ptr %v342, align 4
  store i32 %a1, ptr %v343, align 4
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v343, align 4
  %t3 = load i32, ptr %v342, align 4
  %t4 = load ptr, ptr %v86, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 %t1(i32 %t5, i32 %t3, i32 %t2)
  ret i32 %t6
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v76 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v342 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v86, align 8
  store i32 %a0, ptr %v342, align 4
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i32, ptr %v342, align 4
  %t2 = load ptr, ptr %v86, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"lambda.13"(ptr %t0, i32 %t3, i32 %t1)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$?RH@?$cw@V<lambda_1>@?4???$?RH@?$cw@V<lambda_1>@?4???$?RH@?$cw@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z@$00@@QEBA?A_PH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v86, align 4
  %t2 = call i32 @"lambda.12"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$?RH@?$cw@V<lambda_1>@?4???$?RH@?$cw@V<lambda_1>@?4???$?RH@?$cw@P6AHHHH@Z$02@@QEBA?A_PH@Z@$01@@QEBA?A_PH@Z@$00@@QEBA?A_PH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

