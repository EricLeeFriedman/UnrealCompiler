target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?size_of@@3USize@@B" = internal constant [1 x i8] c"\00", align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca [3 x i32], align 4
  %v51 = alloca i64, align 8
  %v52 = alloca i64, align 8
  %v53 = alloca i8, align 1
  %v54 = alloca i64, align 8
  %v55 = alloca [3 x i32], align 4
  %v56 = alloca [5 x i32], align 4
  %v57 = alloca [5 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 12, i1 false)
  store i32 0, ptr %v50, align 4
  %t0 = getelementptr inbounds i8, ptr %v50, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v50, i64 8
  store i32 2, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 12, i1 false)
  store i32 1, ptr %v55, align 4
  %t2 = getelementptr inbounds i8, ptr %v55, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v55, i64 8
  store i32 3, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 20, i1 false)
  store i32 4, ptr %v56, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 20, i1 false)
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v55, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v56, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 %t12 to i64
  %t14 = add i64 %t13, 12
  %t15 = add i64 %t14, 20
  %t16 = sext i32 100 to i64
  %t17 = mul i64 20, %t16
  %t18 = add i64 %t15, %t17
  %t19 = call i64 @"??$?RH$04@Size@@QEBA_JAEAY04H@Z"(ptr @"?size_of@@3USize@@B", ptr %v56)
  %t20 = trunc i64 %t19 to i32
  %t21 = mul nsw i32 %t20, 10000
  %t22 = sext i32 %t21 to i64
  %t23 = add i64 %t18, %t22
  %t24 = trunc i64 %t23 to i32
  ret i32 %t24
}

define linkonce_odr dso_local i64 @"??$?RH$04@Size@@QEBA_JAEAY04H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call ptr @"??$last@H$04@@YAPEAHAEAY04H@Z"(ptr %t0)
  %t2 = load ptr, ptr %v20, align 8
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = ptrtoint ptr %t2 to i64
  %t5 = sub i64 %t3, %t4
  %t6 = sdiv exact i64 %t5, 4
  ret i64 %t6
}

$"??$?RH$04@Size@@QEBA_JAEAY04H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$last@H$04@@YAPEAHAEAY04H@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = sext i32 5 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$last@H$04@@YAPEAHAEAY04H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

