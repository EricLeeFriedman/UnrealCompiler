target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"??$twice@UV@@@@YA?A_PUV@@@Z"(i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v29 = alloca [8 x i8], align 4
  %v31 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v29, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v29, align 4
  %t1 = mul nsw i32 %t0, 3
  store i32 %t1, ptr %v31, align 4
  %t2 = getelementptr inbounds i8, ptr %v31, i64 4
  %t3 = getelementptr inbounds i8, ptr %v29, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 3
  store i32 %t5, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v31, i64 8, i1 false)
  %t6 = load i64, ptr %m0, align 4
  ret i64 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v33 = alloca [8 x i8], align 4
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  store i32 1, ptr %v33, align 4
  %t0 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call i64 @"??$add@UV@@H@@YA?A_PAEBUV@@H@Z"(ptr %v33, i32 3)
  store i64 %t1, ptr %v34, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v33, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 4
  %t3 = call i64 @"??$twice@UV@@@@YA?A_PUV@@@Z"(i64 %t2)
  store i64 %t3, ptr %v35, align 4
  %t4 = load i32, ptr %v34, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = getelementptr inbounds i8, ptr %v34, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  store i32 4, ptr %m1, align 4
  %t9 = call i32 @"??$add@HH@@YA?A_PAEBHH@Z"(ptr %m1, i32 5)
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??$twice@H@@YA?A_PH@Z"(i32 7)
  %t13 = mul nsw i32 %t12, 10000
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v35, align 4
  %t16 = mul nsw i32 %t15, 1000000
  %t17 = add nsw i32 %t14, %t16
  %t18 = getelementptr inbounds i8, ptr %v35, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 10000000
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i64 @"??$add@UV@@H@@YA?A_PAEBUV@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v24 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v22, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v22, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v24, align 4
  %t4 = getelementptr inbounds i8, ptr %v24, i64 4
  %t5 = load ptr, ptr %v21, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v22, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v24, i64 8, i1 false)
  %t10 = load i64, ptr %m0, align 4
  ret i64 %t10
}

$"??$add@UV@@H@@YA?A_PAEBUV@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$add@HH@@YA?A_PAEBHH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v18, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$add@HH@@YA?A_PAEBHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$twice@H@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"??$twice@H@@YA?A_PH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

