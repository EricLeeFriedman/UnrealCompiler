target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [1 x i8], align 1
  %t0 = call i32 @"?m@?$W@H@N@@QEAAHXZ"(ptr %v27)
  %t1 = call i32 @"??$f@H@N@@YAHH@Z"(i32 1)
  %t2 = mul nsw i32 %t1, 16
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?m@?$W@H@N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v17, ptr align 8 @.const.0, i64 8, i1 false)
  store ptr @.str.1, ptr %v18, align 8
  store ptr @.str.2, ptr %v19, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  %t6 = load ptr, ptr %v18, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 2
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i16, ptr %t9, align 2
  %t11 = zext i16 %t10 to i32
  %t12 = icmp ne i32 %t11, 0
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 2
  %t15 = zext i1 %t5 to i32
  %t16 = add nsw i32 %t15, %t14
  %t17 = load ptr, ptr %v19, align 8
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 2
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load i16, ptr %t20, align 2
  %t22 = zext i16 %t21 to i32
  %t23 = icmp ne i32 %t22, 0
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 %t24, 4
  %t26 = add nsw i32 %t16, %t25
  ret i32 %t26
}

$"?m@?$W@H@N@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@N@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store i32 %a0, ptr %v21, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v24, ptr align 8 @.const.1, i64 8, i1 false)
  store ptr @.str.4, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  %t6 = load ptr, ptr %v25, align 8
  %t7 = sext i32 1 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = icmp ne i32 %t10, 0
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 %t5 to i32
  %t15 = add nsw i32 %t14, %t13
  ret i32 %t15
}

$"??$f@H@N@@YAHH@Z" = comdat any

@.str.0 = private unnamed_addr constant [13 x i8] c"N::W<int>::m\00", align 1

@.str.1 = private unnamed_addr constant [13 x i16] [i16 78, i16 58, i16 58, i16 87, i16 60, i16 105, i16 110, i16 116, i16 62, i16 58, i16 58, i16 109, i16 0], align 2

@.str.2 = private unnamed_addr constant [15 x i16] [i16 60, i16 78, i16 58, i16 58, i16 87, i16 60, i16 105, i16 110, i16 116, i16 62, i16 58, i16 58, i16 109, i16 62, i16 0], align 2

@.str.3 = private unnamed_addr constant [5 x i8] c"N::f\00", align 1

@.str.4 = private unnamed_addr constant [7 x i8] c"[N::f]\00", align 1

@.const.0 = private unnamed_addr constant <{ ptr }> <{ ptr @.str.0 }>, align 8

@.const.1 = private unnamed_addr constant <{ ptr }> <{ ptr @.str.3 }>, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

