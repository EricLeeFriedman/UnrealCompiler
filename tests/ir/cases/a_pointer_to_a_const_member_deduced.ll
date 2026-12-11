target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v33 = alloca [2 x [12 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v33, align 4
  %t1 = getelementptr inbounds i8, ptr %v33, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v33, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v33, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  %t5 = sitofp i32 4 to float
  store float %t5, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 4
  %t7 = sitofp i32 5 to float
  store float %t7, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 6, ptr %t8, align 4
  %t9 = call i32 @"??$stride@$$BY01UVertex@@UV@@U1@@@YAHAEAY01UVertex@@PER0@UV@@@Z"(ptr %v33, i32 0)
  %t10 = mul nsw i32 %t9, 100
  %t11 = call i32 @"??$stride@$$BY01UVertex@@HU1@@@YAHAEAY01UVertex@@PER0@H@Z"(ptr %v33, i32 8)
  %t12 = add nsw i32 %t10, %t11
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 12
  %t15 = getelementptr inbounds i8, ptr %v33, i64 %t14
  %t16 = call i64 @"??$read@UV@@UVertex@@@@YA?AUV@@AEBUVertex@@PER1@U0@@Z"(ptr %t15, i32 0)
  store i64 %t16, ptr %m0, align 4
  %t17 = getelementptr inbounds i8, ptr %m0, i64 4
  %t18 = load float, ptr %t17, align 4
  %t19 = fptosi float %t18 to i32
  %t20 = add nsw i32 %t12, %t19
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 12
  %t23 = getelementptr inbounds i8, ptr %v33, i64 %t22
  %t24 = call i32 @"??$read@HUVertex@@@@YAHAEBUVertex@@PER0@H@Z"(ptr %t23, i32 8)
  %t25 = add nsw i32 %t20, %t24
  ret i32 %t25
}

define linkonce_odr dso_local i32 @"??$stride@$$BY01UVertex@@UV@@U1@@@YAHAEAY01UVertex@@PER0@UV@@@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  %t0 = trunc i64 12 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = trunc i64 8 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$stride@$$BY01UVertex@@UV@@U1@@@YAHAEAY01UVertex@@PER0@UV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$stride@$$BY01UVertex@@HU1@@@YAHAEAY01UVertex@@PER0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  %t0 = trunc i64 12 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = trunc i64 4 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$stride@$$BY01UVertex@@HU1@@@YAHAEAY01UVertex@@PER0@H@Z" = comdat any

define linkonce_odr dso_local i64 @"??$read@UV@@UVertex@@@@YA?AUV@@AEBUVertex@@PER1@U0@@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %v29, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t3, i64 8, i1 false)
  %t4 = load i64, ptr %m0, align 4
  ret i64 %t4
}

$"??$read@UV@@UVertex@@@@YA?AUV@@AEBUVertex@@PER1@U0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$read@HUVertex@@@@YAHAEBUVertex@@PER0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %v29, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$read@HUVertex@@@@YAHAEBUVertex@@PER0@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

