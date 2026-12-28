target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?tab@@3UTab@@B" = internal constant [16 x i8] c"\03\00\00\00 \00\01abcd\00\00\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [16 x i8], align 4
  %v30 = alloca [8 x i8], align 4
  %v31 = alloca [3 x i8], align 1
  %v32 = alloca [5 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 16, i1 false)
  store i32 1, ptr %v29, align 4
  %t0 = getelementptr inbounds i8, ptr %v29, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 @.str.1, i64 3, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v30, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 @.str.2, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v30, i64 4
  store i32 5, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v31, i8 0, i64 3, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v31, i8 0, i64 3, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v31, ptr align 1 @.str.3, i64 3, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v32, i8 0, i64 5, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 @.str.4, i64 2, i1 false)
  %t2 = getelementptr inbounds i8, ptr @"?tab@@3UTab@@B", i64 4
  %t3 = call ptr @"??A?$arr@D$0M@@@QEBAAEBDI@Z"(ptr %t2, i32 0)
  %t4 = load i8, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr @"?tab@@3UTab@@B", i64 4
  %t6 = call ptr @"??A?$arr@D$0M@@@QEBAAEBDI@Z"(ptr %t5, i32 2)
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = sext i8 %t4 to i32
  %t11 = add nsw i32 %t10, %t9
  %t12 = getelementptr inbounds i8, ptr @"?tab@@3UTab@@B", i64 4
  %t13 = call ptr @"??A?$arr@D$0M@@@QEBAAEBDI@Z"(ptr %t12, i32 4)
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = mul nsw i32 %t15, 3
  %t17 = add nsw i32 %t11, %t16
  %t18 = getelementptr inbounds i8, ptr %v29, i64 4
  %t19 = call ptr @"??A?$arr@D$0M@@@QEBAAEBDI@Z"(ptr %t18, i32 1)
  %t20 = load i8, ptr %t19, align 1
  %t21 = sext i8 %t20 to i32
  %t22 = add nsw i32 %t17, %t21
  %t23 = sext i32 2 to i64
  %t24 = getelementptr inbounds i8, ptr %v30, i64 %t23
  %t25 = load i8, ptr %t24, align 1
  %t26 = sext i8 %t25 to i32
  %t27 = add nsw i32 %t22, %t26
  %t28 = getelementptr inbounds i8, ptr %v30, i64 4
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t27, %t29
  %t31 = call ptr @"??A?$arr@D$02@@QEBAAEBDI@Z"(ptr %v31, i32 1)
  %t32 = load i8, ptr %t31, align 1
  %t33 = sext i8 %t32 to i32
  %t34 = add nsw i32 %t30, %t33
  %t35 = sext i32 0 to i64
  %t36 = getelementptr inbounds i8, ptr %v32, i64 %t35
  %t37 = load i8, ptr %t36, align 1
  %t38 = sext i8 %t37 to i32
  %t39 = add nsw i32 %t34, %t38
  %t40 = sext i32 3 to i64
  %t41 = getelementptr inbounds i8, ptr %v32, i64 %t40
  %t42 = load i8, ptr %t41, align 1
  %t43 = sext i8 %t42 to i32
  %t44 = add nsw i32 %t39, %t43
  ret i32 %t44
}

define linkonce_odr dso_local ptr @"??A?$arr@D$0M@@@QEBAAEBDI@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = zext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??A?$arr@D$0M@@@QEBAAEBDI@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$arr@D$02@@QEBAAEBDI@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = zext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??A?$arr@D$02@@QEBAAEBDI@Z" = comdat any

@.str.0 = private unnamed_addr constant [8 x i8] c" \00\01abcd\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"hi\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"q\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

