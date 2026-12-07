target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %v27 = alloca [24 x i8], align 8
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  call void @"?here@Where@@SA?AU1@IIPEBD0@Z"(ptr sret([24 x i8]) align 8 %v27, i32 5, i32 15, ptr @.str.0, ptr @.str.1)
  store i32 6, ptr %v28, align 4
  call void @"?here@Where@@SA?AU1@IIPEBD0@Z"(ptr sret([24 x i8]) align 8 %m0, i32 7, i32 13, ptr @.str.2, ptr @.str.3)
  %t0 = call i32 @"?note@@YAHHUWhere@@@Z"(i32 1, ptr %m0)
  store i32 %t0, ptr %v29, align 4
  %t1 = load i32, ptr %v27, align 4
  %t2 = getelementptr inbounds i8, ptr %v27, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i32, ptr %v28, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v29, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  %t12 = getelementptr inbounds i8, ptr %v27, i64 16
  %t13 = load ptr, ptr %t12, align 8
  %t14 = sext i32 0 to i64
  %t15 = getelementptr inbounds i8, ptr %t13, i64 %t14
  %t16 = load i8, ptr %t15, align 1
  %t17 = sext i8 %t16 to i32
  %t18 = sext i8 114 to i32
  %t19 = icmp eq i32 %t17, %t18
  br i1 %t19, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t20 = phi i32 [ 1000000, %L1 ], [ 0, %L2 ]
  %t21 = add nsw i32 %t11, %t20
  %t22 = getelementptr inbounds i8, ptr %v27, i64 8
  %t23 = load ptr, ptr %t22, align 8
  %t24 = sext i32 0 to i64
  %t25 = getelementptr inbounds i8, ptr %t23, i64 %t24
  %t26 = load i8, ptr %t25, align 1
  %t27 = sext i8 %t26 to i32
  %t28 = icmp ne i32 %t27, 0
  br i1 %t28, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t29 = phi i32 [ 2000000, %L4 ], [ 0, %L5 ]
  %t30 = add nsw i32 %t21, %t29
  ret i32 %t30
}

define linkonce_odr dso_local void @"?here@Where@@SA?AU1@IIPEBD0@Z"(ptr sret([24 x i8]) align 8 %ret, i32 %a0, i32 %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v22 = alloca [24 x i8], align 8
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  store ptr %a2, ptr %v19, align 8
  store ptr %a3, ptr %v20, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v22, i8 0, i64 24, i1 false)
  %t0 = load i32, ptr %v17, align 4
  store i32 %t0, ptr %v22, align 4
  %t1 = getelementptr inbounds i8, ptr %v22, i64 4
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v22, i64 8
  %t4 = load ptr, ptr %v19, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %v22, i64 16
  %t6 = load ptr, ptr %v20, align 8
  store ptr %t6, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v22, i64 24, i1 false)
  ret void
}

$"?here@Where@@SA?AU1@IIPEBD0@Z" = comdat any

define linkonce_odr dso_local i32 @"?note@@YAHHUWhere@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v23 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  store i32 %a0, ptr %v23, align 4
  store ptr %a1, ptr %v24, align 8
  %t0 = load i32, ptr %v23, align 4
  %t1 = load ptr, ptr %v24, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?note@@YAHHUWhere@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"run\00", align 1

@.str.2 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"run\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

